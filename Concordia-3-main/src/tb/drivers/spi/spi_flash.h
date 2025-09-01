#ifndef SPI_FLASH_H
#define SPI_FLASH_H

#include <stdint.h>
#include "spi.h"

void spi_flash_init(spi_id_t spi, spi_ss_t ss);
void spi_flash_power_up(void);
uint8_t spi_flash_read_status(void);
void spi_flash_wait_while_busy(void);
void spi_flash_write_enable(void);
void spi_flash_program_page(uint32_t addr, const uint8_t *data, int len);
void spi_flash_read_data(uint32_t addr, uint8_t *buf, int len);

#endif
