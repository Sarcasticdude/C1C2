## Open the synthesis checkpoint and generate a hierarchical utilization report
set PROJ_DIR  [file normalize [file dirname [info script]]]
set OUT_DIR   $PROJ_DIR/src/vivado_synth_output_a7100t
set DCP       $OUT_DIR/soc_top_synth_wrapper_synth.dcp

puts "Opening checkpoint: $DCP"
open_checkpoint $DCP

puts "Generating hierarchical utilization report..."
report_utilization -hierarchical -hierarchical_depth 4 \
    -file $OUT_DIR/utilization_hier.rpt

puts "Done. Report: $OUT_DIR/utilization_hier.rpt"
