# VC Formal: the two-port wrapper (mailbox_axil_sva.sv), with the core's own
# properties bound in as well, for any traffic on the two AXI4-Lite ports.
set_fml_appmode FPV
set ROOT [file normalize [file dirname [info script]]/../../..]
set MBX $ROOT/src/soc/mailbox
read_file -top mailbox_axil -format sverilog -sva -vcs "-assert svaext \
  $MBX/rtl/mailbox_pkg.sv $MBX/rtl/mailbox_addr_check.sv $MBX/rtl/mailbox_fsm.sv \
  $MBX/rtl/mailbox_core.sv $ROOT/src/soc/secure/rtl/c1s_axil_regs.sv $MBX/rtl/mailbox_axil.sv \
  $MBX/sva/mailbox_sva.sv $MBX/sva/mailbox_axil_sva.sv"
create_clock clk -period 100
create_reset rst_n -sense low
sim_run -stable
sim_save_reset
check_fv -block
report_fv -list > fpv_results.txt
report_fv
quit
