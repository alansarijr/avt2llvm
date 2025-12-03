# LLVM IR Pipeline

Automated pipeline for converting C code and binaries to preprocessed LLVM IR suitable for AI model consumption. Uses RetDec for binary decompilation and applies preprocessing transformations for better tokenization.

## Features

- 🚀 **Web Interface** - Modern, intuitive UI for file upload and processing
- 🔄 **Complete Pipeline** - C → Binary → LLVM IR → Preprocessed IR
- 🛠️ **RetDec Integration** - Extract LLVM IR from compiled binaries
- 🤖 **AI-Ready Preprocessing** - Generic naming, number tokenization, and special character spacing
- 📦 **Sample Programs** - Built-in hello world and buffer overflow examples
- ⬇️ **Download Results** - Get preprocessed IR, raw IR, and binaries

## Prerequisites

- Python 3.7+
- GCC compiler
- RetDec decompiler (accessible via `retdec-decompiler` command)

### Installing RetDec

If you don't have RetDec installed:

```bash
# Ubuntu/Debian
sudo apt-get install retdec

# Or build from source
git clone https://github.com/avast/retdec
cd retdec
mkdir build && cd build
cmake .. -DCMAKE_INSTALL_PREFIX=<path>
make -j$(nproc)
make install
```

## Installation

1. **Clone or navigate to the project directory**:
   ```bash
   cd /home/voldmort/Cyberpunk-research/Pipeliners
   ```

2. **Install Python dependencies**:
   ```bash
   pip3 install -r requirements.txt
   ```

3. **Verify RetDec is installed**:
   ```bash
   retdec-decompiler --help
   ```

## Usage

### Web Interface (Recommended)

1. **Start the web server**:
   ```bash
   python3 app.py
   ```

2. **Open your browser** and navigate to:
   ```
   http://localhost:5000
   ```

3. **Use the interface**:
   - Generate sample programs (Hello World or Buffer Overflow)
   - Or upload your own C source or binary file
   - Click "Run Pipeline" to process
   - View and download the preprocessed LLVM IR

### Command Line

#### Process a C file:
```bash
python3 pipeline.py test.c c
```

#### Process a binary:
```bash
python3 pipeline.py program.bin binary
```

#### Preprocess existing LLVM IR:
```bash
python3 preprocess.py input.ll output_preprocessed.ll
```

#### Generate sample programs:
```bash
python3 sample_programs.py ./samples
```

## Pipeline Steps

1. **Compilation** (if C source): Compile C code to binary using GCC
2. **Decompilation**: Extract LLVM IR from binary using RetDec
3. **Preprocessing**: Apply AI-friendly transformations:
   - Generic function naming (`@function_804841b` → `@func_0`)
   - Generic global variable naming (`@global_var_...` → `@globalvar_0`)
   - Number tokenization (split digits: `123` → `1 2 3`)
   - Special character spacing for better tokenization

## API Endpoints

- `GET /` - Web interface
- `POST /api/generate-sample` - Generate sample C programs
  ```json
  {"type": "hello_world" | "buffer_overflow"}
  ```
- `POST /api/upload` - Upload a file
- `POST /api/process` - Process file through pipeline
- `GET /api/download/<request_id>/<file_type>` - Download results

## Project Structure

```
Pipeliners/
├── app.py                 # Flask web application
├── pipeline.py            # Pipeline orchestration
├── preprocess.py          # LLVM IR preprocessing
├── sample_programs.py     # Sample C program generator
├── requirements.txt       # Python dependencies
├── templates/
│   └── index.html        # Web interface
└── static/
    └── style.css         # Styling
```

## Example Output

### Input C Code:
```c
#include <stdio.h>
int main() {
    printf("Hello, World!\n");
    return 0;
}
```

### Preprocessed LLVM IR (excerpt):
```llvm
define i 3 2 @func_ 0  (  )  {
  call i 3 2  (  i 8 *  ,  . . .  )  @printf  (  i 8 * getelementptr  (  [ 1 5 x i 8 ]  ,  [ 1 5 x i 8 ] * @globalvar_ 0  ,  i 3 2  0  ,  i 3 2  0  )  )
  ret i 3 2  0
 }
```

## Troubleshooting

### RetDec not found
- Ensure RetDec is installed and in your PATH
- Try specifying the full path in `pipeline.py`

### GCC compilation errors
- Ensure GCC is installed: `sudo apt-get install build-essential`
- Check your C code for syntax errors

### Permission errors
- Ensure the upload directory is writable
- Check file permissions on uploaded files

## Future Enhancements

- Automatic vulnerable function generation
- Support for more binary formats
- Batch processing
- Custom preprocessing rules
- Integration with ML training pipelines

## License

MIT License - feel free to use and modify as needed.
