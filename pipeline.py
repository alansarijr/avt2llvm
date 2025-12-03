"""
Pipeline Orchestration Module
Handles the complete workflow: C code -> Binary -> LLVM IR -> Preprocessed IR
"""

import os
import subprocess
import tempfile
from pathlib import Path
from preprocess import preprocess_llvm_ir


class PipelineError(Exception):
    """Custom exception for pipeline errors"""
    pass


def compile_c_to_binary(c_file_path, output_binary_path=None):
    """
    Compile C code to binary using gcc.
    
    Args:
        c_file_path (str): Path to C source file
        output_binary_path (str, optional): Path for output binary
        
    Returns:
        str: Path to compiled binary
        
    Raises:
        PipelineError: If compilation fails
    """
    if output_binary_path is None:
        output_binary_path = c_file_path.replace('.c', '.bin')
    
    try:
        # Compile as 32-bit since RetDec doesn't support x86-64
        result = subprocess.run(
            ['gcc', '-m32', '-o', output_binary_path, c_file_path],
            capture_output=True,
            text=True,
            timeout=30
        )
        
        if result.returncode != 0:
            raise PipelineError(f"GCC compilation failed: {result.stderr}")
        
        # Verify the binary was created
        if not os.path.exists(output_binary_path):
            raise PipelineError(f"GCC completed but binary not found at: {output_binary_path}")
        
        return output_binary_path
    
    except subprocess.TimeoutExpired:
        raise PipelineError("GCC compilation timed out")
    except FileNotFoundError:
        raise PipelineError("GCC not found. Please install gcc.")
    except Exception as e:
        raise PipelineError(f"Compilation error: {str(e)}")


def binary_to_llvm_ir(binary_path, output_ir_path=None):
    """
    Use RetDec to extract LLVM IR from binary.
    
    Args:
        binary_path (str): Path to binary file
        output_ir_path (str, optional): Path for output LLVM IR file
        
    Returns:
        str: Path to LLVM IR file
        
    Raises:
        PipelineError: If RetDec fails
    """
    if output_ir_path is None:
        output_ir_path = binary_path + '.ll'
    
    try:
        # RetDec command - using --stop-after bin2llvmir to get LLVM IR
        # The output will be in the same directory with .ll extension
        result = subprocess.run(
            ['retdec', '--stop-after', 'bin2llvmir', binary_path],
            capture_output=True,
            text=True,
            timeout=120
        )
        
        if result.returncode != 0:
            raise PipelineError(f"RetDec failed: {result.stderr}")
        
        # RetDec creates the .ll file with a specific naming convention
        # Usually it's binary_path.c.backend.ll or binary_path.c.backend.bc
        possible_paths = [
            binary_path + '.c.backend.ll',
            binary_path + '.c.backend.bc',
            binary_path + '.ll',
            binary_path + '.bc',
            os.path.splitext(binary_path)[0] + '.ll',
            os.path.splitext(binary_path)[0] + '.bc',
            os.path.splitext(binary_path)[0] + '.c.backend.ll',
            os.path.splitext(binary_path)[0] + '.c.backend.bc',
        ]
        
        found_ll = None
        for path in possible_paths:
            if os.path.exists(path):
                found_ll = path
                break
        
        if not found_ll:
            # List files in directory to debug
            dir_path = os.path.dirname(binary_path)
            files = os.listdir(dir_path) if dir_path else os.listdir('.')
            raise PipelineError(f"RetDec completed but LLVM IR file not found. Files in directory: {files}")
        
        # Rename to desired output path if different
        if found_ll != output_ir_path:
            os.rename(found_ll, output_ir_path)
        
        return output_ir_path
    
    except subprocess.TimeoutExpired:
        raise PipelineError("RetDec timed out")
    except FileNotFoundError:
        raise PipelineError("RetDec not found. Please install RetDec.")
    except Exception as e:
        raise PipelineError(f"RetDec error: {str(e)}")


def preprocess_ir_file(ir_path, output_path=None):
    """
    Preprocess LLVM IR file for AI model consumption.
    
    Args:
        ir_path (str): Path to LLVM IR file
        output_path (str, optional): Path for preprocessed output
        
    Returns:
        str: Path to preprocessed file
        
    Raises:
        PipelineError: If preprocessing fails
    """
    if output_path is None:
        output_path = ir_path.replace('.ll', '_preprocessed.ll')
    
    try:
        with open(ir_path, 'r') as f:
            content = f.read()
        
        preprocessed = preprocess_llvm_ir(content)
        
        with open(output_path, 'w') as f:
            f.write(preprocessed)
        
        return output_path
    
    except Exception as e:
        raise PipelineError(f"Preprocessing error: {str(e)}")


def run_full_pipeline(input_path, input_type='c', output_dir=None):
    """
    Execute the complete pipeline.
    
    Args:
        input_path (str): Path to input file (C source or binary)
        input_type (str): Type of input - 'c' or 'binary'
        output_dir (str, optional): Directory for output files
        
    Returns:
        dict: Paths to all generated files
        {
            'binary': path to binary (if compiled from C),
            'llvm_ir': path to raw LLVM IR,
            'preprocessed_ir': path to preprocessed LLVM IR
        }
        
    Raises:
        PipelineError: If any step fails
    """
    if output_dir is None:
        output_dir = os.path.dirname(input_path) or '.'
    
    os.makedirs(output_dir, exist_ok=True)
    
    results = {}
    
    try:
        # Step 1: Compile C to binary (if needed)
        if input_type == 'c':
            base_name = os.path.splitext(os.path.basename(input_path))[0]
            binary_path = os.path.join(output_dir, f"{base_name}.bin")
            print(f"[DEBUG] Compiling {input_path} to {binary_path}")
            binary_path = compile_c_to_binary(input_path, binary_path)
            print(f"[DEBUG] Compilation complete. Binary exists: {os.path.exists(binary_path)}")
            results['binary'] = binary_path
        else:
            binary_path = input_path
            results['binary'] = binary_path
        
        # Step 2: Extract LLVM IR using RetDec
        base_name = os.path.splitext(os.path.basename(binary_path))[0]
        ir_path = os.path.join(output_dir, f"{base_name}.ll")
        print(f"[DEBUG] Extracting LLVM IR from {binary_path} to {ir_path}")
        ir_path = binary_to_llvm_ir(binary_path, ir_path)
        results['llvm_ir'] = ir_path
        
        # Step 3: Preprocess LLVM IR
        preprocessed_path = os.path.join(output_dir, f"{base_name}_preprocessed.ll")
        print(f"[DEBUG] Preprocessing {ir_path} to {preprocessed_path}")
        preprocessed_path = preprocess_ir_file(ir_path, preprocessed_path)
        results['preprocessed_ir'] = preprocessed_path
        
        return results
    
    except Exception as e:
        raise PipelineError(f"Pipeline failed: {str(e)}")


if __name__ == "__main__":
    import sys
    
    if len(sys.argv) < 2:
        print("Usage: python3 pipeline.py <input_file> [c|binary]")
        print("Example: python3 pipeline.py test.c c")
        print("Example: python3 pipeline.py program.bin binary")
        sys.exit(1)
    
    input_file = sys.argv[1]
    file_type = sys.argv[2] if len(sys.argv) > 2 else 'c'
    
    try:
        results = run_full_pipeline(input_file, file_type)
        print("Pipeline completed successfully!")
        print(f"Binary: {results.get('binary', 'N/A')}")
        print(f"LLVM IR: {results['llvm_ir']}")
        print(f"Preprocessed IR: {results['preprocessed_ir']}")
    except PipelineError as e:
        print(f"Error: {e}", file=sys.stderr)
        sys.exit(1)
