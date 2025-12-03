"""
Sample C Program Generator
Creates test programs including hello world and buffer overflow examples.
"""

import os


HELLO_WORLD = """#include <stdio.h>

int main() {
    printf("Hello, World!\\n");
    return 0;
}
"""


BUFFER_OVERFLOW = """#include <stdio.h>
#include <string.h>

void vulnerable_function(char *input) {
    char buffer[64];
    // Vulnerable: no bounds checking
    strcpy(buffer, input);
    printf("Buffer contains: %s\\n", buffer);
}

void secret_function() {
    printf("You've exploited the vulnerability!\\n");
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("Usage: %s <input>\\n", argv[0]);
        return 1;
    }
    
    printf("Calling vulnerable function...\\n");
    vulnerable_function(argv[1]);
    printf("Function returned normally.\\n");
    
    return 0;
}
"""


def generate_sample_programs(output_dir='.'):
    """
    Generate sample C programs for testing.
    
    Args:
        output_dir (str): Directory to create sample files in
        
    Returns:
        dict: Paths to generated files
    """
    os.makedirs(output_dir, exist_ok=True)
    
    programs = {
        'hello_world': HELLO_WORLD,
        'buffer_overflow': BUFFER_OVERFLOW
    }
    
    generated_files = {}
    
    for name, code in programs.items():
        file_path = os.path.join(output_dir, f"{name}.c")
        with open(file_path, 'w') as f:
            f.write(code)
        generated_files[name] = file_path
    
    return generated_files


if __name__ == "__main__":
    import sys
    
    output_dir = sys.argv[1] if len(sys.argv) > 1 else './samples'
    files = generate_sample_programs(output_dir)
    
    print("Generated sample programs:")
    for name, path in files.items():
        print(f"  {name}: {path}")
