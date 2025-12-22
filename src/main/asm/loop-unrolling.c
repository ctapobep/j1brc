#include <stdio.h>
#include <string.h>

int countNewLines(char *bytes, int len) {
    char *end = bytes + len;
    int newLines = 0;
    while (bytes < end) {
        if (*bytes == '\n')
            newLines++;
        bytes++;
    }
    return newLines;
}

int countNewLinesUnrolled(char *bytes, int len) {
    char *end = bytes + len;
    char *endPremature = end - 3;
    int newLines = 0;
    while (bytes < endPremature) {
        if (*bytes++ == '\n')
            newLines++;
        if (*bytes++ == '\n')
            newLines++;
        if (*bytes++ == '\n')
            newLines++;
        if (*bytes++ == '\n')
            newLines++;
    }
    if (bytes < end && *bytes++ == '\n')
        newLines++;
    if (bytes < end && *bytes++ == '\n')
        newLines++;
    if (bytes < end && *bytes == '\n')
        newLines++;
    return newLines;
}


int main() {
    char *line = "hello\n world\n";
    printf("NewLines: %d\n", countNewLinesUnrolled(line, strlen(line)));
    return 0;
}