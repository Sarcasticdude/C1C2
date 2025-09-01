#include "spi_flash.h"

#define CMD_READ_DATA         0x03
#define CMD_PAGE_PROGRAM      0x02
#define CMD_WRITE_ENABLE      0x06
#define CMD_READ_STATUS       0x05
#define CMD_POWER_UP          0xAB
#define CMD_READ_ID           0xAB

static spi_id_t spi_used;
static spi_ss_t ss_used;

void spi_flash_init(spi_id_t spi, spi_ss_t ss) {
    spi_used = spi;
    ss_used = ss;
    spiInit(spi_used);
    spi_flash_power_up();
}

void spi_flash_power_up(void) {
    spiCSDown(spi_used, ss_used);
    spiSendGetData(spi_used, CMD_POWER_UP);
    spiCSUp(spi_used, ss_used);
}

uint8_t spi_flash_read_status(void) {
    uint8_t status;
    spiCSDown(spi_used, ss_used);
    spiSendGetData(spi_used, CMD_READ_STATUS);
    status = spiSendGetData(spi_used, 0xFF);
    spiCSUp(spi_used, ss_used);
    return status;
}

void spi_flash_wait_while_busy(void) {
    while (spi_flash_read_status() & 0x01);  // Wait while BUSY bit is set
}

void spi_flash_write_enable(void) {
    spiCSDown(spi_used, ss_used);
    spiSendGetData(spi_used, CMD_WRITE_ENABLE);
    spiCSUp(spi_used, ss_used);
}

void spi_flash_program_page(uint32_t addr, const uint8_t *data, int len) {
    if (len > 256) len = 256; // Page size limit

    spi_flash_write_enable();

    spiCSDown(spi_used, ss_used);
    spiSendGetData(spi_used, CMD_PAGE_PROGRAM);
    spiSendGetData(spi_used, (addr >> 16) & 0xFF);
    spiSendGetData(spi_used, (addr >> 8) & 0xFF);
    spiSendGetData(spi_used, addr & 0xFF);

    for (int i = 0; i < len; ++i)
        spiSendGetData(spi_used, data[i]);

    spiCSUp(spi_used, ss_used);
    spi_flash_wait_while_busy();
}

void spi_flash_read_data(uint32_t addr, uint8_t *buf, int len) {
    spiCSDown(spi_used, ss_used);
    spiSendGetData(spi_used, CMD_READ_DATA);
    spiSendGetData(spi_used, (addr >> 16) & 0xFF);
    spiSendGetData(spi_used, (addr >> 8) & 0xFF);
    spiSendGetData(spi_used, addr & 0xFF);

    for (int i = 0; i < len; ++i)
        buf[i] = spiSendGetData(spi_used, 0xFF);

    spiCSUp(spi_used, ss_used);
}







/* 
        Read Electronic Signature (RES) (ABh)
*/
uint8_t  spi_flash_read_id( void ) {
    uint8_t id;
    spiCSDown(spi_used, ss_used);

    spiSendGetData(spi_used, CMD_READ_ID);

    // 24 bit address 0x000000h
    spiSendGetData(spi_used, 0x00);
    spiSendGetData(spi_used, 0x00);
    spiSendGetData(spi_used, 0x00);

    // First byte Manufacturer ID, Secod Byte is the Device ID
    id  = spiSendGetData(spi_used, 0xFF);

    spiCSUp(spi_used, ss_used);

    return id;
}
