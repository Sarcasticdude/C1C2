# lsu_ql trap-on-store directed tests

Issue regression for `LSU_QL_TRAPSAFE` (lsu_ql ghost transaction). Each test lands a trap
(timer interrupt or commit-time exception) at a swept offset from back-to-back `sd` bursts,
then checks every stored slot.

| Test | Trap source |
|---|---|
| t1_timer, t1b_timer | timer interrupt, `sd` bursts (+ ALU/ld pairs in t1b) |
| t1c_timer | timer interrupt, `divu` every 10 stores (delays commit) |
| t2_exc, t3_trapsrc | misaligned `ld` / several trap sources before the burst |
| t4_sd, t4_ill, t4_ldmiss | misaligned `sd`, illegal instruction, `ld` miss (from gen_t4.py) |
| t5_div_ld, t5_div_ill | as t4, with a `divu` before the faulting instruction |

Pass: `ecall` reached with `a0 = 0x600D600D` and `s4` (x20, mismatches) = 0.
Without the fix 6 of these hang (T1c, T2, T4sd, T4ill, T4ldmiss, T5ill). Build: `make`.
