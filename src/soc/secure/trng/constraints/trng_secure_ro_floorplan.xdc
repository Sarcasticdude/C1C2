# Part 1 V1.1 private secure-source implementation constraints.
# Target xc7a100tcsg324-1. This is not a package-pin board top.
# Use late in implementation only; synthesis timing is in trng_secure_clock.xdc.
# Exact Pblock geometry matches the separately audited Nexys board RO array.
# NOTE (CSP-lite): these SLICE coordinates are xc7a100t-only and sized for
# 7-stage rings; the rings are now 7..47 stages. Use trng_ku5p_ro.xdc on the
# ALINX AXKU5 (xcku5p) instead of this file.

set ro_feedback_nets [get_nets -quiet -hierarchical -regexp {.*u_ro_array/gen_ro\[[0-9]+\]\.u_ro/n0$}]
set_property ALLOW_COMBINATORIAL_LOOPS TRUE $ro_feedback_nets

# CSP-lite: one metastability-catching flop per ring (ring_meta_q[i]).
set sampler_meta_d [get_pins -quiet -hierarchical -regexp {.*u_qualified_source/u_sampler/ring_meta_q_reg\[[0-9]+\]/D$}]
set_false_path -to $sampler_meta_d
set_false_path -from [get_ports {rst_ni}]

# RO0: clock region X0Y0
create_pblock pblock_ro0
resize_pblock [get_pblocks pblock_ro0] -add {SLICE_X4Y10:SLICE_X5Y11}
add_cells_to_pblock [get_pblocks pblock_ro0] [get_cells -hierarchical -regexp {.*u_ro_array/gen_ro\[0\]\.u_ro$}]
set_property EXCLUDE_PLACEMENT TRUE [get_pblocks pblock_ro0]
set_property CONTAIN_ROUTING FALSE [get_pblocks pblock_ro0]

# RO1: clock region X0Y0
create_pblock pblock_ro1
resize_pblock [get_pblocks pblock_ro1] -add {SLICE_X40Y10:SLICE_X41Y11}
add_cells_to_pblock [get_pblocks pblock_ro1] [get_cells -hierarchical -regexp {.*u_ro_array/gen_ro\[1\]\.u_ro$}]
set_property EXCLUDE_PLACEMENT TRUE [get_pblocks pblock_ro1]
set_property CONTAIN_ROUTING FALSE [get_pblocks pblock_ro1]

# RO2: clock region X1Y0
create_pblock pblock_ro2
resize_pblock [get_pblocks pblock_ro2] -add {SLICE_X56Y10:SLICE_X57Y11}
add_cells_to_pblock [get_pblocks pblock_ro2] [get_cells -hierarchical -regexp {.*u_ro_array/gen_ro\[2\]\.u_ro$}]
set_property EXCLUDE_PLACEMENT TRUE [get_pblocks pblock_ro2]
set_property CONTAIN_ROUTING FALSE [get_pblocks pblock_ro2]

# RO3: clock region X1Y0
create_pblock pblock_ro3
resize_pblock [get_pblocks pblock_ro3] -add {SLICE_X76Y10:SLICE_X77Y11}
add_cells_to_pblock [get_pblocks pblock_ro3] [get_cells -hierarchical -regexp {.*u_ro_array/gen_ro\[3\]\.u_ro$}]
set_property EXCLUDE_PLACEMENT TRUE [get_pblocks pblock_ro3]
set_property CONTAIN_ROUTING FALSE [get_pblocks pblock_ro3]

# RO4: clock region X0Y1
create_pblock pblock_ro4
resize_pblock [get_pblocks pblock_ro4] -add {SLICE_X4Y60:SLICE_X5Y61}
add_cells_to_pblock [get_pblocks pblock_ro4] [get_cells -hierarchical -regexp {.*u_ro_array/gen_ro\[4\]\.u_ro$}]
set_property EXCLUDE_PLACEMENT TRUE [get_pblocks pblock_ro4]
set_property CONTAIN_ROUTING FALSE [get_pblocks pblock_ro4]

# RO5: clock region X0Y1
create_pblock pblock_ro5
resize_pblock [get_pblocks pblock_ro5] -add {SLICE_X40Y60:SLICE_X41Y61}
add_cells_to_pblock [get_pblocks pblock_ro5] [get_cells -hierarchical -regexp {.*u_ro_array/gen_ro\[5\]\.u_ro$}]
set_property EXCLUDE_PLACEMENT TRUE [get_pblocks pblock_ro5]
set_property CONTAIN_ROUTING FALSE [get_pblocks pblock_ro5]

# RO6: clock region X1Y1
create_pblock pblock_ro6
resize_pblock [get_pblocks pblock_ro6] -add {SLICE_X56Y60:SLICE_X57Y61}
add_cells_to_pblock [get_pblocks pblock_ro6] [get_cells -hierarchical -regexp {.*u_ro_array/gen_ro\[6\]\.u_ro$}]
set_property EXCLUDE_PLACEMENT TRUE [get_pblocks pblock_ro6]
set_property CONTAIN_ROUTING FALSE [get_pblocks pblock_ro6]

# RO7: clock region X1Y1
create_pblock pblock_ro7
resize_pblock [get_pblocks pblock_ro7] -add {SLICE_X76Y60:SLICE_X77Y61}
add_cells_to_pblock [get_pblocks pblock_ro7] [get_cells -hierarchical -regexp {.*u_ro_array/gen_ro\[7\]\.u_ro$}]
set_property EXCLUDE_PLACEMENT TRUE [get_pblocks pblock_ro7]
set_property CONTAIN_ROUTING FALSE [get_pblocks pblock_ro7]

# RO8: clock region X0Y2
create_pblock pblock_ro8
resize_pblock [get_pblocks pblock_ro8] -add {SLICE_X4Y110:SLICE_X5Y111}
add_cells_to_pblock [get_pblocks pblock_ro8] [get_cells -hierarchical -regexp {.*u_ro_array/gen_ro\[8\]\.u_ro$}]
set_property EXCLUDE_PLACEMENT TRUE [get_pblocks pblock_ro8]
set_property CONTAIN_ROUTING FALSE [get_pblocks pblock_ro8]

# RO9: clock region X0Y2
create_pblock pblock_ro9
resize_pblock [get_pblocks pblock_ro9] -add {SLICE_X40Y110:SLICE_X41Y111}
add_cells_to_pblock [get_pblocks pblock_ro9] [get_cells -hierarchical -regexp {.*u_ro_array/gen_ro\[9\]\.u_ro$}]
set_property EXCLUDE_PLACEMENT TRUE [get_pblocks pblock_ro9]
set_property CONTAIN_ROUTING FALSE [get_pblocks pblock_ro9]

# RO10: clock region X1Y2
create_pblock pblock_ro10
resize_pblock [get_pblocks pblock_ro10] -add {SLICE_X56Y110:SLICE_X57Y111}
add_cells_to_pblock [get_pblocks pblock_ro10] [get_cells -hierarchical -regexp {.*u_ro_array/gen_ro\[10\]\.u_ro$}]
set_property EXCLUDE_PLACEMENT TRUE [get_pblocks pblock_ro10]
set_property CONTAIN_ROUTING FALSE [get_pblocks pblock_ro10]

# RO11: clock region X1Y2
create_pblock pblock_ro11
resize_pblock [get_pblocks pblock_ro11] -add {SLICE_X76Y110:SLICE_X77Y111}
add_cells_to_pblock [get_pblocks pblock_ro11] [get_cells -hierarchical -regexp {.*u_ro_array/gen_ro\[11\]\.u_ro$}]
set_property EXCLUDE_PLACEMENT TRUE [get_pblocks pblock_ro11]
set_property CONTAIN_ROUTING FALSE [get_pblocks pblock_ro11]

# RO12: clock region X0Y3
create_pblock pblock_ro12
resize_pblock [get_pblocks pblock_ro12] -add {SLICE_X4Y160:SLICE_X5Y161}
add_cells_to_pblock [get_pblocks pblock_ro12] [get_cells -hierarchical -regexp {.*u_ro_array/gen_ro\[12\]\.u_ro$}]
set_property EXCLUDE_PLACEMENT TRUE [get_pblocks pblock_ro12]
set_property CONTAIN_ROUTING FALSE [get_pblocks pblock_ro12]

# RO13: clock region X0Y3
create_pblock pblock_ro13
resize_pblock [get_pblocks pblock_ro13] -add {SLICE_X40Y160:SLICE_X41Y161}
add_cells_to_pblock [get_pblocks pblock_ro13] [get_cells -hierarchical -regexp {.*u_ro_array/gen_ro\[13\]\.u_ro$}]
set_property EXCLUDE_PLACEMENT TRUE [get_pblocks pblock_ro13]
set_property CONTAIN_ROUTING FALSE [get_pblocks pblock_ro13]

# RO14: clock region X1Y3
create_pblock pblock_ro14
resize_pblock [get_pblocks pblock_ro14] -add {SLICE_X56Y160:SLICE_X57Y161}
add_cells_to_pblock [get_pblocks pblock_ro14] [get_cells -hierarchical -regexp {.*u_ro_array/gen_ro\[14\]\.u_ro$}]
set_property EXCLUDE_PLACEMENT TRUE [get_pblocks pblock_ro14]
set_property CONTAIN_ROUTING FALSE [get_pblocks pblock_ro14]

# RO15: clock region X1Y3
create_pblock pblock_ro15
resize_pblock [get_pblocks pblock_ro15] -add {SLICE_X76Y160:SLICE_X77Y161}
add_cells_to_pblock [get_pblocks pblock_ro15] [get_cells -hierarchical -regexp {.*u_ro_array/gen_ro\[15\]\.u_ro$}]
set_property EXCLUDE_PLACEMENT TRUE [get_pblocks pblock_ro15]
set_property CONTAIN_ROUTING FALSE [get_pblocks pblock_ro15]
