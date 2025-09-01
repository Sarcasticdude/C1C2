#ifndef SPI_H
#define SPI_H

#include <stdint.h>

#define SOC_GPIO_BASE_ADDRESS 0x20000100
#define GPIO_SEL_REG (*(volatile uint32_t*)(SOC_GPIO_BASE_ADDRESS + 0x0C))

#define SOC_SPI1_BASE_ADDRESS 0x20000200
#define SOC_SPI2_BASE_ADDRESS 0x20000280

typedef enum {
    SPI_ID_1 = 1,
    SPI_ID_2 = 2
} spi_id_t;

typedef enum {
    SPI_SS_0 = 0,
    SPI_SS_1 = 1
} spi_ss_t;

#ifdef __cplusplus
extern "C" {
#endif

void spiInit(spi_id_t spi_id);
void spiCS(spi_id_t spi_id, spi_ss_t ss_id, uint8_t active);
void spiCSUp(spi_id_t spi_id, spi_ss_t ss_id);
void spiCSDown(spi_id_t spi_id, spi_ss_t ss_id);
uint8_t spiSendGetData(spi_id_t spi_id, uint8_t data);

#ifdef __cplusplus
}
#endif

#endif
