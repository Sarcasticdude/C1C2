# VC Formal: the properties of mailbox_sva.sv on mailbox_core, for any
# sequence of register accesses, with the C1C2 memory map.
set_fml_appmode FPV
set ROOT [file normalize [file dirname [info script]]/../../..]
set MBX $ROOT/src/soc/mailbox
read_file -top mailbox_core -format sverilog -sva -vcs "-assert svaext \
  -pvalue+mailbox_core.NS_MEM_BASE=32'h85000000 -pvalue+mailbox_core.NS_MEM_LIMIT=32'h85ffffff \
  -pvalue+mailbox_core.S_MEM_BASE=32'h00000000 -pvalue+mailbox_core.S_MEM_LIMIT=32'h7fffffff \
  $MBX/rtl/mailbox_pkg.sv $MBX/rtl/mailbox_addr_check.sv $MBX/rtl/mailbox_fsm.sv \
  $MBX/rtl/mailbox_core.sv $MBX/sva/mailbox_sva.sv"
create_clock clk_i -period 100
create_reset rst_ni -sense low
sim_run -stable
sim_save_reset
check_fv -block
report_fv -list > fpv_results.txt
report_fv
quit
