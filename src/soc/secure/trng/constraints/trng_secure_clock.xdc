# Private source OOC timing reference, not Nexys package pins.
create_clock -name trng_secure_ref_clk -period 10.000 [get_ports {clk_i}]
