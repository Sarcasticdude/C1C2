#include <string.h>

// Use volatile to prevent compile-time optimization
volatile const char *peripheral = PERIPHERAL;
volatile const char *test = TEST;

int main(void) {
    int result = 0;

    if (strcmp(peripheral, "UART") == 0) {
        result += 1;
    }

    if (strcmp(test, "TX") == 0) {
        result += 2;
    }

    return result;
}