# C1C2 simulation: the Concordia-2 file list plus the secure zone, the mailbox and
# the block that joins them (src/soc/c1c2). Run from src/, like filelist_ver.f:
#   verilator --binary --timing --top-module tb_mig_top -f filelist_c1c2.f ...
# The secure core's memories load the images named by C1V2_ROM_HEX / C1V2_IMEM_HEX /
# C1V2_DMEM_HEX (defines, full paths in quotes); verif/c1c2/run_soc.sh sets them.
# The list of files below is: find soc/secure soc/mailbox/rtl soc/c1c2 -name '*.sv', packages first.
-f filelist_ver.f
+define+C1C2
+incdir+soc/secure/trng/rtl
soc/secure/trng/rtl/sha256_pkg.sv
soc/secure/c1v2/c1v2_pkg.sv
soc/mailbox/rtl/mailbox_pkg.sv
soc/c1c2/c1c2_axil2axi64.sv
soc/c1c2/c1c2_zone.sv
soc/mailbox/rtl/mailbox_addr_check.sv
soc/mailbox/rtl/mailbox_axil.sv
soc/mailbox/rtl/mailbox_core.sv
soc/mailbox/rtl/mailbox_fsm.sv
soc/secure/c1v2/c1v2_alu.sv
soc/secure/c1v2/c1v2_core.sv
soc/secure/c1v2/c1v2_csr.sv
soc/secure/c1v2/c1v2_decode.sv
soc/secure/c1v2/c1v2_decomp.sv
soc/secure/c1v2/c1v2_fetch.sv
soc/secure/c1v2/c1v2_muldiv.sv
soc/secure/c1v2/c1v2_pmp.sv
soc/secure/c1v2/c1v2_tcm.sv
soc/secure/c1v2/c1v2_xunit.sv
soc/secure/crypto/aes_unit.sv
soc/secure/crypto/crypto_bitmanip_lib.sv
soc/secure/rtl/c1c2_secure.sv
soc/secure/rtl/c1s_axil_demux.sv
soc/secure/rtl/c1s_axil_master.sv
soc/secure/rtl/c1s_axil_regs.sv
soc/secure/rtl/c1s_sysctrl.sv
soc/secure/rtl/c1s_timer.sv
soc/secure/rtl/c1s_uart.sv
soc/secure/trng/rtl/kms_dev_capture_gate.sv
soc/secure/trng/rtl/sha256_conditioner.sv
soc/secure/trng/rtl/sha256_qualified_window_conditioner.sv
soc/secure/trng/rtl/sha256_reset_sync.sv
soc/secure/trng/rtl/sha256_round_core.sv
soc/secure/trng/rtl/sha256_stream.sv
soc/secure/trng/rtl/trng_enable_sync.sv
soc/secure/trng/rtl/trng_entropy_core.sv
soc/secure/trng/rtl/trng_entropy_source.sv
soc/secure/trng/rtl/trng_health_tests.sv
soc/secure/trng/rtl/trng_markov_ht.sv
soc/secure/trng/rtl/trng_qualified_window_source.sv
soc/secure/trng/rtl/trng_reset_sync.sv
soc/secure/trng/rtl/trng_ro_array.sv
soc/secure/trng/rtl/trng_ro_cell.sv
soc/secure/trng/rtl/trng_sampler.sv
soc/secure/trng/rtl/trng_secure_entropy_source.sv
soc/secure/trng/rtl/trng_zkr_seed_source.sv
