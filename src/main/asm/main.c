#include <stdio.h>

// abcd efgh ijkl
int countNewLines(char line[], int length) {
    int newLines = 0;
    // char *end = line + length;
    // while (line < end)
    //     if (*line++ < '\n')
    //         newLines++;
    for (int i = 0; i < length; i++)
        if (line[i] == '\n')
            newLines++;
    return newLines;
}

int main(void) {
    printf("Hello, World!\n");
    return 0;
}
