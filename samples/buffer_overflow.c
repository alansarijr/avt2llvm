#include <stdio.h>
#include <string.h>

void vulnerable_function(char *input) {
    char buffer[64];
    // Vulnerable: no bounds checking
    strcpy(buffer, input);
    printf("Buffer contains: %s\n", buffer);
}

void secret_function() {
    printf("You've exploited the vulnerability!\n");
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("Usage: %s <input>\n", argv[0]);
        return 1;
    }
    
    printf("Calling vulnerable function...\n");
    vulnerable_function(argv[1]);
    printf("Function returned normally.\n");
    
    return 0;
}
