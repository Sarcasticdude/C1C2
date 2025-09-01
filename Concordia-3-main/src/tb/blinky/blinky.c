#include "gpio.h"
// #include <stdint.h>
// #include <unistd.h> // for delay if running on simulation with syscalls

void delay(volatile uint32_t count)
{
    while (count--) {
        __asm__ volatile ("nop");
    }
}

static inline void set_a0(uint32_t val)
{
    /* "mv a0, %0" will copy whatever is in the GPR that holds 'val' into a0 */
    __asm__ volatile ("mv a0, %0" :: "r"(val));
}

int main(void)
{
    set_a0 (0xffffffff);
    int count = 1000000;
    while (count--) {

    }
    set_a0 (0x0f0f0f0f);
    count = 1000000;
    while (count--) {

    }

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
