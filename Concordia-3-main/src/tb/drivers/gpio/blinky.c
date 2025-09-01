#include "gpio.h"
// #include <stdint.h>
// #include <unistd.h> // for delay if running on simulation with syscalls

void delay(volatile uint32_t count)
{
    while (count--) {
        __asm__ volatile ("nop");
    }
}

int main(void)
{
    // Configure GPIO_0 to GPIO_3 for GPIO module and as outputs
    for (uint8_t i = 0; i <= 3; i++) {
        gpioSelectGPIO(i);    // Ensure GPIO owns the pin
        gpioSetOutput(i);     // Set pin as output
    }

    while (1) {
        // Turn LEDs ON (write 1)
        for (uint8_t i = 0; i <= 3; i++) {
            gpioWritePin(i, 1);
        }

        delay(500000);

        // Turn LEDs OFF (write 0)
        for (uint8_t i = 0; i <= 3; i++) {
            gpioWritePin(i, 0);
        }

        delay(500000);
    }

    return 0;
}
