# Filelist for VCS simulation

# Compilation Flags
-timescale=1ns/10ps
-sverilog

#+define+PD_BUILD
+define+POST_SYNTH
#+define+POST_ROUTE

#+define+BOOT
+define+VCS_SIM   
+define+USE_SRAM
+define+tracer
+define+debug

# sram 
# verilog model for simulation
post_synth_route/tsmc_32k_rtl.v
post_synth_route/tsmc_8k_rtl.v

# rom

# system verilog models for prototyping
post_synth_route/tsmc_rom_1k_rtl.v



# pad library and top module file 
post_synth_route/tpz018nv.v     


#post_synth/post_syn.v
post_synth_route/tcb018gbwp7t.v

S25fl128s/model/s25fl128s.v

# Testbench files


rv32i_soc_tb.sv


# Optionally, include any other files you want for the simulation.
