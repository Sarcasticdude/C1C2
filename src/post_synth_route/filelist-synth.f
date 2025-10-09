
# include directories
-timescale=1ns/1ps
-debug_access+all

+define+VCS_SIM   
+define+SOC
+define+USE_SRAM
#+define+tracer


+incdir+../sv
+incdir+../tests+../sequences


+incdir+../../Peripherals/Wishbone_x_UART/sv
+incdir+../../Peripherals/Wishbone_x_UART/uart/sv
+incdir+../../Peripherals/Wishbone_x_UART/wb_uart_module/sv
+incdir+../../Peripherals/Wishbone_x_UART/tests
+incdir+../../Peripherals/Wishbone_x_UART/sequences

+incdir+../../Peripherals/Wishbone-Compatible-SPI/sv
+incdir+../../Peripherals/Wishbone-Compatible-SPI/spi/sv
+incdir+../../Peripherals/Wishbone-Compatible-SPI/wb_spi_module/sv
+incdir+../../Peripherals/Wishbone-Compatible-SPI/tests
+incdir+../../Peripherals/Wishbone-Compatible-SPI/sequences

+incdir+../clock_and_reset/sv
+incdir+../wishbone_bfm/sv

defines.sv
../../Peripherals/Wishbone_x_UART/sv/uart_defines.sv
../../Peripherals/Wishbone-Compatible-SPI/sv/spi_defines.sv

../wishbone_bfm/sv/wishbone_pkg.sv 
../wishbone_bfm/sv/wishbone_if.sv 



../../Peripherals/Wishbone_x_UART/uart/sv/uart_pkg.sv          //UART pkg should be there
../../Peripherals/Wishbone_x_UART/uart/sv/uart_if.sv           //This is UART interface
../../Peripherals/Wishbone_x_UART/wb_uart_module/sv/wb_uart_module_pkg.sv 




../../Peripherals/Wishbone-Compatible-SPI/spi/sv/spi_pkg.sv
../../Peripherals/Wishbone-Compatible-SPI/spi/sv/spi_if.sv
../../Peripherals/Wishbone-Compatible-SPI/wb_spi_module/sv/wb_spi_module_pkg.sv 



../clock_and_reset/sv/clock_and_reset_pkg.sv 
../clock_and_reset/sv/clock_and_reset_if.sv 


+incdir+../soc_module/sv
../soc_module/sv/soc_module_pkg.sv 




clkgen.sv



-sverilog


+define+PD_BUILD
#+define+BOOT
#+define+VCS_SIM   
#+define+USE_SRAM
+define+tracer
+define+debug

# sram 
# verilog model for simulation
post_synth/tsmc_32k_rtl.v
post_synth/tsmc_8k_rtl.v

# rom

# system verilog models for prototyping
post_synth/tsmc_rom_1k_rtl.v



# pad library and top module file 
post_synth/tpz018nv.v     


post_synth/post_syn.v
post_synth/tcb018gbwp7t.v

hw_top.sv 
tb_top.sv 
