"""
Flask Web Application for LLVM IR Pipeline
Provides a web interface for uploading files and processing them through the pipeline.
"""

from flask import Flask, render_template, request, jsonify, send_file
import os
import uuid
import tempfile
from pathlib import Path
from werkzeug.utils import secure_filename
from pipeline import run_full_pipeline, PipelineError
from sample_programs import generate_sample_programs

app = Flask(__name__)
app.config['MAX_CONTENT_LENGTH'] = 16 * 1024 * 1024  # 16MB max file size
# Use home directory instead of /tmp because RetDec (snap) cannot access /tmp
upload_base = os.path.join(os.path.expanduser('~'), '.llvm_pipeline_uploads')
app.config['UPLOAD_FOLDER'] = upload_base

# Allowed file extensions
ALLOWED_C_EXTENSIONS = {'c'}
ALLOWED_BINARY_EXTENSIONS = {'bin', 'out', 'exe', ''}  # Empty string for files without extension


def allowed_file(filename, file_type):
    """Check if file extension is allowed"""
    if file_type == 'c':
        return '.' in filename and filename.rsplit('.', 1)[1].lower() in ALLOWED_C_EXTENSIONS
    elif file_type == 'binary':
        # For binaries, be more lenient
        if '.' not in filename:
            return True
        return filename.rsplit('.', 1)[1].lower() in ALLOWED_BINARY_EXTENSIONS
    return False


@app.route('/')
def index():
    """Serve the main web interface"""
    return render_template('index.html')


@app.route('/api/generate-sample', methods=['POST'])
def generate_sample():
    """Generate a sample C program"""
    try:
        data = request.get_json()
        program_type = data.get('type', 'hello_world')
        
        # Create a unique directory for this request
        request_id = str(uuid.uuid4())
        request_dir = os.path.join(app.config['UPLOAD_FOLDER'], request_id)
        os.makedirs(request_dir, exist_ok=True)
        
        # Generate the sample program
        files = generate_sample_programs(request_dir)
        
        if program_type not in files:
            return jsonify({'error': f'Unknown program type: {program_type}'}), 400
        
        file_path = files[program_type]
        
        # Read the content to return to user
        with open(file_path, 'r') as f:
            content = f.read()
        
        return jsonify({
            'success': True,
            'filename': os.path.basename(file_path),
            'content': content,
            'path': file_path,
            'request_id': request_id
        })
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500


@app.route('/api/upload', methods=['POST'])
def upload_file():
    """Handle file upload"""
    try:
        if 'file' not in request.files:
            return jsonify({'error': 'No file provided'}), 400
        
        file = request.files['file']
        file_type = request.form.get('type', 'c')
        
        if file.filename == '':
            return jsonify({'error': 'No file selected'}), 400
        
        if not allowed_file(file.filename, file_type):
            return jsonify({'error': f'Invalid file type for {file_type}'}), 400
        
        # Create a unique directory for this upload
        request_id = str(uuid.uuid4())
        request_dir = os.path.join(app.config['UPLOAD_FOLDER'], request_id)
        os.makedirs(request_dir, exist_ok=True)
        
        # Save the uploaded file
        filename = secure_filename(file.filename)
        file_path = os.path.join(request_dir, filename)
        file.save(file_path)
        
        return jsonify({
            'success': True,
            'filename': filename,
            'path': file_path,
            'request_id': request_id,
            'type': file_type
        })
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500


@app.route('/api/process', methods=['POST'])
def process_file():
    """Process a file through the pipeline"""
    try:
        data = request.get_json()
        file_path = data.get('path')
        file_type = data.get('type', 'c')
        request_id = data.get('request_id')
        
        if not file_path or not os.path.exists(file_path):
            return jsonify({'error': 'File not found'}), 404
        
        # Run the pipeline
        request_dir = os.path.dirname(file_path)
        results = run_full_pipeline(file_path, file_type, request_dir)
        
        # Read the preprocessed IR to return
        with open(results['preprocessed_ir'], 'r') as f:
            preprocessed_content = f.read()
        
        # Also read the raw IR for comparison
        with open(results['llvm_ir'], 'r') as f:
            raw_ir_content = f.read()
        
        return jsonify({
            'success': True,
            'results': {
                'binary': results.get('binary'),
                'llvm_ir': results['llvm_ir'],
                'preprocessed_ir': results['preprocessed_ir']
            },
            'preprocessed_content': preprocessed_content,
            'raw_ir_content': raw_ir_content,
            'request_id': request_id
        })
    
    except PipelineError as e:
        return jsonify({'error': str(e)}), 500
    except Exception as e:
        return jsonify({'error': f'Unexpected error: {str(e)}'}), 500


@app.route('/api/download/<request_id>/<file_type>')
def download_file(request_id, file_type):
    """Download a processed file"""
    try:
        request_dir = os.path.join(app.config['UPLOAD_FOLDER'], request_id)
        
        if not os.path.exists(request_dir):
            return jsonify({'error': 'Request not found'}), 404
        
        # Find the appropriate file
        files = os.listdir(request_dir)
        
        if file_type == 'preprocessed':
            target_file = next((f for f in files if '_preprocessed.ll' in f), None)
        elif file_type == 'raw_ir':
            target_file = next((f for f in files if f.endswith('.ll') and '_preprocessed' not in f), None)
        elif file_type == 'binary':
            target_file = next((f for f in files if f.endswith('.bin')), None)
        else:
            return jsonify({'error': 'Invalid file type'}), 400
        
        if not target_file:
            return jsonify({'error': 'File not found'}), 404
        
        file_path = os.path.join(request_dir, target_file)
        return send_file(file_path, as_attachment=True, download_name=target_file)
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500


if __name__ == '__main__':
    # Ensure upload folder exists
    os.makedirs(app.config['UPLOAD_FOLDER'], exist_ok=True)
    
    print(f"Starting LLVM IR Pipeline Web Interface...")
    print(f"Upload folder: {app.config['UPLOAD_FOLDER']}")
    print(f"Server running at: http://localhost:5000")
    
    app.run(debug=True, host='0.0.0.0', port=5000)
