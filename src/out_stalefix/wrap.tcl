## out_stalefix/wrap.tcl — production bitstream = full fix stack + HPTW_STALE_ACK_FIX.
## NO ILA, NO DCACHE_2WAY (full 4-way production cache). This is the candidate cure
## for the create_linear_mapping silicon hang (source-side stale-external-ack fix).
set ::BRAMCOLFIX        1
set ::LDRET_ACKLATCH    1
set ::DCACHE_B2B_STALL  1
set ::ICACHE_B2B_STALL  1
set ::SPANFIX           1
set ::IDX_FIX           1
set ::HPTWFIX           1
set ::HPTW_FSMEDGE_FIX  1
set ::STDATFWFIX        1
set ::STFWD_HIWORD_FIX  1
set ::HPTW_STALE_ACK_FIX 1
set ::OUT_DIR /home/ali/yocto-riscv/concordia-boot/Concordia-2/src/out_stalefix
source /home/ali/yocto-riscv/concordia-boot/Concordia-2/run_synth_then_impl_y2.tcl
