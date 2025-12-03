"""
LLVM IR Preprocessing Module
Based on the preprocessing approach for AI model consumption.
Implements generic naming, number tokenization, and special character spacing.
"""

import re
import sys


def preprocess_llvm_ir(content):
    """
    Preprocess LLVM IR content for AI model consumption.
    
    Transformations applied:
    1. Generic function naming (@function_804841b -> @func_0)
    2. Generic global variable naming (@global_var_... -> @globalvar_0)
    3. Number tokenization (split digits: "123" -> "1 2 3")
    4. Special character spacing for better tokenization
    
    Args:
        content (str): Raw LLVM IR content
        
    Returns:
        str: Preprocessed LLVM IR content
    """
    
    # 1. Generic Function Naming (Table 4)
    # Find all function definitions like @function_804841b
    # The regex looks for patterns typical in RetDec output
    func_pattern = r'@function_[0-9a-f]+'
    functions = list(set(re.findall(func_pattern, content)))
    
    # Replace them with func_0, func_1, etc.
    for i, func_name in enumerate(sorted(functions)):
        content = content.replace(func_name, f'@func_{i}')

    # 2. Generic Global Variables
    # RetDec often names globals like @global_var_...
    global_pattern = r'@global_var_[0-9a-f]+'
    globals_vars = list(set(re.findall(global_pattern, content)))
    
    for i, g_name in enumerate(sorted(globals_vars)):
        content = content.replace(g_name, f'@globalvar_{i}')

    # 3. Handle Numbers (The paper splits digits: "123" -> "one two three")
    # For simplicity here, we will just space them out: "1 2 3"
    # This helps the AI see "1" and "0" as tokens rather than "10" vs "100"
    def split_digits(match):
        return " ".join(match.group(0))
    
    content = re.sub(r'\d+', split_digits, content)

    # 4. Clean up special characters (Simple tokenization)
    # Add spaces around brackets, commas, etc.
    for char in ['(', ')', ',', '*', '[', ']', '{', '}']:
        content = content.replace(char, f' {char} ')

    return content


def preprocess_llvm_file(input_filename, output_filename=None):
    """
    Preprocess an LLVM IR file.
    
    Args:
        input_filename (str): Path to input LLVM IR file
        output_filename (str, optional): Path to output file. If None, prints to stdout.
        
    Returns:
        str: Preprocessed content
    """
    with open(input_filename, 'r') as f:
        content = f.read()
    
    preprocessed = preprocess_llvm_ir(content)
    
    if output_filename:
        with open(output_filename, 'w') as f:
            f.write(preprocessed)
    else:
        print(preprocessed)
    
    return preprocessed


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python3 preprocess.py <input.ll> [output.ll]")
        sys.exit(1)
    
    input_file = sys.argv[1]
    output_file = sys.argv[2] if len(sys.argv) > 2 else None
    
    preprocess_llvm_file(input_file, output_file)
