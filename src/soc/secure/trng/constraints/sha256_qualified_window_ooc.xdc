# Prototype standalone interface budget; the chip allocator owns final pins.
create_clock -name clk_i -period 10.000 [get_ports clk_i]
set_property HD.CLK_SRC BUFGCTRL_X0Y16 [get_ports clk_i]
set_false_path -from [get_ports rst_ni]
set data_inputs [get_ports -filter {DIRECTION == IN && NAME != clk_i && NAME != rst_ni}]
set data_outputs [get_ports -filter {DIRECTION == OUT}]
set_input_delay -clock clk_i -max 2.000 $data_inputs
set_input_delay -clock clk_i -min 0.000 $data_inputs
set_output_delay -clock clk_i -max 2.000 $data_outputs
set_output_delay -clock clk_i -min 0.000 $data_outputs
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
