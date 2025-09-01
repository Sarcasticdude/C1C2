#ifndef GPIO_H
#define GPIO_H

#include <stdint.h>

#define SOC_GPIO_BASE_ADDRESS  0x20000100

// Register offsets
#define GPIO_INPUT_REG_OFFSET     0x00
#define GPIO_OUTPUT_REG_OFFSET    0x04
#define GPIO_OEN_REG_OFFSET       0x08
#define GPIO_SEL_REG_OFFSET       0x0C
#define GPIO_INT_EN_REG_OFFSET    0x10
#define GPIO_INT_SET_REG_OFFSET   0x14

#define GPIO_REG(offset) (*(volatile uint32_t*)(SOC_GPIO_BASE_ADDRESS + (offset)))

// GPIO Access Macros
#define GPIO_INPUT_REG     GPIO_REG(GPIO_INPUT_REG_OFFSET)
#define GPIO_OUTPUT_REG    GPIO_REG(GPIO_OUTPUT_REG_OFFSET)
#define GPIO_OEN_REG       GPIO_REG(GPIO_OEN_REG_OFFSET)
#define GPIO_SEL_REG       GPIO_REG(GPIO_SEL_REG_OFFSET)
#define GPIO_INT_EN_REG    GPIO_REG(GPIO_INT_EN_REG_OFFSET)
#define GPIO_INT_SET_REG   GPIO_REG(GPIO_INT_SET_REG_OFFSET)

#ifdef __cplusplus
extern "C" {
#endif

void gpioSetOutput(uint8_t pin);
void gpioSetInput(uint8_t pin);
void gpioWritePin(uint8_t pin, uint8_t value);
uint8_t gpioReadPin(uint8_t pin);
void gpioEnableInterrupt(uint8_t pin);
uint8_t gpioIsInterruptSet(uint8_t pin);
void gpioSelectGPIO(uint8_t pin);

#ifdef __cplusplus
}
#endif

#endif
