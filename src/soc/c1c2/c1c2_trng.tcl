# c1c2_trng.tcl -- TRNG ring-oscillator exceptions for the secure zone (read with
# read_xdc -unmanaged, so it is applied to the synthesized netlist and travels with the
# checkpoint). Same rules as the Concordia-1 v2 board flow (src/fpga_v2/c1v2_nexys.xdc):
# the rings are intentional combinational loops; the first sampler flop of each ring is
# the metastability catcher, so the path into it is not timed.
# Device independent (the ring cells are LUT1/LUT2 primitives); ring placement is left to
# Vivado. run_synthesis_y2.tcl checks after synth_design that 16 rings and 16 sampler pins
# exist, and stops the build if they do not.
set ro_loop_nets [get_nets -quiet -hierarchical -regexp {.*u_ro_array/gen_ro\[[0-9]+\]\.u_ro/(n0|inv_nodes_w\[1\])$}]
if {[llength $ro_loop_nets] > 0} { set_property ALLOW_COMBINATORIAL_LOOPS TRUE $ro_loop_nets }
set ring_meta_d [get_pins -quiet -hierarchical -regexp {.*u_sampler/ring_meta_q_reg\[[0-9]+\]/D$}]
if {[llength $ring_meta_d] > 0} { set_false_path -to $ring_meta_d }
