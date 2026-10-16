## micro-SD, SPI mode (SPI2), AXKU5 V1.1 bank 84. Default; not used with SDCARD_NATIVE.
## (Moved unchanged from axku5_pins.xdc.)
## micro-SD (SPI mode), bank 84: CLK=SCK, CMD=MOSI, DAT0=MISO, DAT3=CS. DAT1/DAT2 unused.
set_property PACKAGE_PIN Y13  [get_ports sd_sck]
set_property PACKAGE_PIN AA13 [get_ports sd_cmd]
set_property PACKAGE_PIN W13  [get_ports sd_dat0]
set_property PACKAGE_PIN AF14 [get_ports sd_dat3]
set_property PACKAGE_PIN AD14 [get_ports sd_cd]
set_property IOSTANDARD  LVCMOS33 [get_ports {sd_sck sd_cmd sd_dat0 sd_dat3 sd_cd}]
set_property PULLUP true [get_ports sd_dat0]
set_property PULLUP true [get_ports sd_cd]
