#include "uart.h"
#include "spi_flash.h"


void delay(int cycles){
    while(cycles--){

    }
}

int main(void) {
    uint8_t sync;
    uint8_t manufacturer_id;
    
    uart_init();
    sync = uart_getc;
    uart_putc(sync);

    // Read just the Manufacturer ID
    gpioSelectNON_GPIO(8);
    gpioSelectNON_GPIO(9);
    gpioSelectNON_GPIO(10);
    gpioSelectNON_GPIO(11);
        
    // spi_flash_init(SPI_ID_1, SPI_SS_0);
    // spiCSDown(SPI_ID_1, SPI_SS_0);
    // manufacturer_id = spiSendGetData(SPI_ID_1,0xAB);
    

    // manufacturer_id = spiSendGetData(SPI_ID_1,0x00);
    // uart_putc(manufacturer_id);
    // manufacturer_id = spiSendGetData(SPI_ID_1,0x00);
    // uart_putc(manufacturer_id);
    // manufacturer_id = spiSendGetData(SPI_ID_1,0x00);
    // uart_putc(manufacturer_id);
    // manufacturer_id = spiSendGetData(SPI_ID_1,0x00);
    // uart_putc(manufacturer_id);
    // manufacturer_id = spiSendGetData(SPI_ID_1,0x00);
    // uart_putc(manufacturer_id);
    // manufacturer_id = spiSendGetData(SPI_ID_1,0x00);
    // uart_putc(manufacturer_id);
    // manufacturer_id = spiSendGetData(SPI_ID_1,0x00);
    // uart_putc(manufacturer_id);
    // spiCSUp(SPI_ID_1, SPI_SS_0);
    // manufacturer_id = spiSendGetData(SPI_ID_1,0x00);
    // uart_putc(manufacturer_id);
    // manufacturer_id = spiSendGetData(SPI_ID_1,0x00);
    // uart_putc(manufacturer_id);


    // /* READ STATUE REGISTER*/
    // manufacturer_id = spiSendGetData(SPI_ID_1,0x05);
    // uart_putc(manufacturer_id);
    // manufacturer_id = spiSendGetData(SPI_ID_1,0x00);
    // uart_putc(manufacturer_id);
    // manufacturer_id = spiSendGetData(SPI_ID_1,0x00);
    // uart_putc(manufacturer_id);
    // manufacturer_id = spiSendGetData(SPI_ID_1,0x00);
    // uart_putc(manufacturer_id);



    // manufacturer_id = spi_flash_read_id();  // custom function

    // // Send marker and the ID
    // uart_putc('I');
    // uart_putc(':');
    // uart_putc(manufacturer_id);

    while (1);
}
