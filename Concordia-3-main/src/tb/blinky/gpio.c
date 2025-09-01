#include "gpio.h"


void gpioSetOutput(uint8_t pin)
{
    GPIO_OEN_REG &= ~(1 << pin);  // Set bit to 1 for output
}

void gpioSetInput(uint8_t pin)
{
    GPIO_OEN_REG |= (1 << pin);  // Clear bit to 0 for input
}

void gpioWritePin(uint8_t pin, uint8_t value)
{
    if (value)
        GPIO_OUTPUT_REG |= (1 << pin);
    else
        GPIO_OUTPUT_REG &= ~(1 << pin);
}

uint8_t gpioReadPin(uint8_t pin)
{
    return (GPIO_INPUT_REG >> pin) & 0x1;
}

void gpioEnableInterrupt(uint8_t pin)
{
    GPIO_INT_EN_REG |= (1 << pin);
}

uint8_t gpioIsInterruptSet(uint8_t pin)
{
    return (GPIO_INT_SET_REG >> pin) & 0x1;
}

void gpioSelectGPIO(uint8_t pin)
{
    // Only lower 15 GPIOs are shared
    if (pin < 15)
        GPIO_SEL_REG &= ~(1 << pin); // Set to 0 → GPIO controls the pin
}

void gpioSelectNON_GPIO(uint8_t pin)
{
    // Only lower 15 GPIOs are shared
    if (pin < 15)
        GPIO_SEL_REG |= (1 << pin); // Set to 1 → Other Perpiheral(not gpio) controls the pin
}
