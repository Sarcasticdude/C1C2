## micro-SD, native 4-bit mode (LiteSDCard, sdcard_wrap), AXKU5 V1.1 bank 84. SDCARD_NATIVE only.
## Pins from AXKU5_1.1_User_Manual.pdf (SD table), checked on the xcku5p-ffvb676 package.
##   SD_CLK Y13 (L11_P)  SD_CMD AA13 (L11_N)  SD_D0 W13 (L12_N)  SD_D1 W12 (L12_P)
##   SD_D2 AF15 (L1_N)   SD_D3 AF14 (L1_P)    SD_CD AD14 (L4_N)
## Port names = soc_top_synth_wrapper_axku5.sv under SDCARD_NATIVE.
set_property PACKAGE_PIN Y13  [get_ports sd_clk]
set_property PACKAGE_PIN AA13 [get_ports sd_cmd]
set_property PACKAGE_PIN W13  [get_ports {sd_dat[0]}]
set_property PACKAGE_PIN W12  [get_ports {sd_dat[1]}]
set_property PACKAGE_PIN AF15 [get_ports {sd_dat[2]}]
set_property PACKAGE_PIN AF14 [get_ports {sd_dat[3]}]
set_property PACKAGE_PIN AD14 [get_ports sd_cd]
## LVCMOS33: the standard the SPI-mode SD path already boots Linux with on this bank.
set_property IOSTANDARD LVCMOS33 [get_ports {sd_clk sd_cmd sd_dat[*] sd_cd}]
## CMD and DAT0-3 are released (open) between transfers: pull-ups. CD floats with no card.
set_property PULLUP true [get_ports {sd_cmd sd_dat[*] sd_cd}]
