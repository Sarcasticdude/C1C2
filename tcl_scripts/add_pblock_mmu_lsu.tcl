## ====================================================================
## add_pblock_mmu_lsu.tcl
##
## Floorplan helper to constrain LSU + HPTW + DMMU + TLB + csr_file PMP
## logic into a single rectangular region. Reduces inter-module routing
## on the post-D-1+D-2 critical path. Apply BEFORE place_design.
##
## Usage from impl script (insert between opt_design and place_design):
##   source tcl_scripts/add_pblock_mmu_lsu.tcl
## ====================================================================

# Conservative pblock spanning roughly SLICE_X45..X80, Y100..Y200
# Covers the modules that appeared in the routed critical path.
create_pblock pb_mmu_lsu
add_cells_to_pblock pb_mmu_lsu [get_cells -hier -filter {NAME =~ *lsu_inst/load_unit_inst*}] -clear_locs
add_cells_to_pblock pb_mmu_lsu [get_cells -hier -filter {NAME =~ *lsu_inst/lsu_controller_inst*}] -clear_locs
add_cells_to_pblock pb_mmu_lsu [get_cells -hier -filter {NAME =~ *hptw}] -clear_locs
add_cells_to_pblock pb_mmu_lsu [get_cells -hier -filter {NAME =~ *dmmu*}] -clear_locs
add_cells_to_pblock pb_mmu_lsu [get_cells -hier -filter {NAME =~ *csr_file_inst/dmmu*}] -clear_locs

resize_pblock pb_mmu_lsu -add {SLICE_X45Y100:SLICE_X80Y200}
set_property CONTAIN_ROUTING true [get_pblocks pb_mmu_lsu]
set_property EXCLUDE_PLACEMENT false [get_pblocks pb_mmu_lsu]

puts "INFO: pb_mmu_lsu pblock created spanning SLICE_X45Y100:X80Y200"
puts "INFO: Cells in pblock: [llength [get_cells -of [get_pblocks pb_mmu_lsu]]]"
