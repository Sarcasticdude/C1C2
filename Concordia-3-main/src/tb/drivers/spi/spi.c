#include "spi.h"

#define SPI_REG(base, offset) (*(volatile uint8_t*)((base) + (offset)))
#define SPCR_OFFSET  0x00
#define SPSR_OFFSET  0x04
#define SPDR_OFFSET  0x08
#define SPER_OFFSET  0x0C
#define SPCS_OFFSET  0x10

void spiInit(spi_id_t spi_id)
{
    uint32_t base = (spi_id == SPI_ID_1) ? SOC_SPI1_BASE_ADDRESS : SOC_SPI2_BASE_ADDRESS;

    SPI_REG(base, SPCR_OFFSET) = 0x53;  // SPI enable, master mode
    SPI_REG(base, SPER_OFFSET) = 0x02;  // Extended features (speed control)

    // Configure GPIO_SEL to assign SPI to the relevant pins
    if (spi_id == SPI_ID_1) {
        // Assume bits 8-11 are for SPI1 (MOSI, MISO, SCK, SS0)
        GPIO_SEL_REG |= (0xF << 8);
    } else {
        // Assume bits 0-3 are for SPI2
        GPIO_SEL_REG |= (0xF << 0);
    }
}

void spiCS(spi_id_t spi_id, spi_ss_t ss_id, uint8_t active)
{
    uint32_t base = (spi_id == SPI_ID_1) ? SOC_SPI1_BASE_ADDRESS : SOC_SPI2_BASE_ADDRESS;
    SPI_REG(base, SPCS_OFFSET) = (active ? (1 << ss_id) : 0x00);
}

void spiCSUp(spi_id_t spi_id, spi_ss_t ss_id)
{
    spiCS(spi_id, ss_id, 0); // 0 = deassert CS
}

void spiCSDown(spi_id_t spi_id, spi_ss_t ss_id)
{
    spiCS(spi_id, ss_id, 1); // 1 = assert CS
}

uint8_t spiSendGetData(spi_id_t spi_id, uint8_t data)
{
    uint32_t base = (spi_id == SPI_ID_1) ? SOC_SPI1_BASE_ADDRESS : SOC_SPI2_BASE_ADDRESS;

    // Start transaction
    SPI_REG(base, SPSR_OFFSET) |= 0x80;

    // Write data
    SPI_REG(base, SPDR_OFFSET) = data;

    // Wait for transaction complete
    while (!(SPI_REG(base, SPSR_OFFSET) & 0x80));

    // Read received byte
    return SPI_REG(base, SPDR_OFFSET);
}
