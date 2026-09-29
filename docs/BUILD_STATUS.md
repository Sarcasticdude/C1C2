# Concordia-2 build status

Updated 2026-09-25 11:15. All flag columns are deltas **against the baseline**, nothing else differs.

## Baseline

| item | value |
|---|---|
| filelist | `filelist_pmpq.f` (110 defines) |
| distinguishing flag | `IMMU_PMP_TLBMISS_Q` |
| bitstream | `out_pmpfix`, md5 `8236545f` |
| simulator | `obj_dir_suppress` (baseline + probes only) |
| ACT | 243 PASS / 0 FAIL / 2 TIMEOUT |
| ACT timeouts | `priv_Sv_sv39_nleaf_pte_DAU_Smode`, `priv_Sv_sv39_nleaf_pte_DAU_Umode` |
| xv6 | boots to shell |
| Linux | reaches ld.so, then corrupts `s11`; `l_addr = 0x906FA60C` (delta `0x60C`) |

Probe-only flags carried everywhere and never affecting logic: `FWDPROBE`, `SUPPRESS_PROBE`,
`TRAPDROP_PROBE`, `TRAPRST_PROBE`, `UCHPTW_PROBE`, `WBGUARD_PROBE`.

## Bitstreams

| build | flags vs baseline | md5 | ACT | xv6 | Linux | status |
|---|---|---|---|---|---|---|
| `out_pmpfix` | (baseline) | `8236545f` | 243/0/2 | OK | ld.so, delta `0x60C`, IAF ~1-in-5 | reference |
| `out_nofwd` | `NO_FWD` | `d73a18ca` | 243/0/2 | OK | ld.so, delta `0x60C` (2/2) | done — ruled forwarding out |
| `out_iaf2` | `MRET_PRIV_FETCH_FIX` | `6d97526d` | — | — | no printk (2384 B) | dead end |
| `out_dfafix` | `DFAULT_ATTRIB_FIX` | `ecaf310e` | 243/0/2 | OK | dies at "Btrfs loaded", IAF 5/5 | **regressed, unexplained** |
| `out_tpf3` | `TRAP_PRIV_FETCH{,2,3}` | — | 243/0/2 | — | — | Vivado segfault `rc=139` at Phase 6.1.1 |
| `out_combo` | `DFAULT_ATTRIB_FIX` + `TRAP_PRIV_FETCH{,2,3}` | `140da45585a8` | 243/0/2 | OK | **dies at "Btrfs loaded", instr access fault at `handle_exception+0x0`, panic** | **FAILED — same signature as `out_dfafix`; TRAP_PRIV_FETCH ruled out** |

`out_combo` has already passed Phase 6.1.1 twice, i.e. past where `out_tpf3` died.

## Simulator builds

| build | flags vs baseline | purpose | status |
|---|---|---|---|
| `obj_dir_suppress` | probes only | measure the bug on baseline | done |
| `obj_dir_nofwd` | `NO_FWD` | eliminate forwarding | done |
| `obj_dir_dfcb` | `DFC_BASE` | count non-exception events in the fault window | done — all zero |
| `obj_dir_dfafix` | `DFAULT_ATTRIB_FIX` | the fix | done — bug gone |
| `obj_dir_dfb` | `DFAULT_ATTRIB_FIX` + `DFALLBACK_DBG` | count fallbacks to `rob_head` | done — zero |
| `obj_dir_precise` | `DFAULT_ATTRIB_FIX` + `DFAULT_PRECISE` + `DFAULT_PRECISE_DBG` | BOOM-style retirement hold | built, ACT running (24/245 PASS) |
| `obj_dir_combo` | `DFAULT_ATTRIB_FIX` + `TRAP_PRIV_FETCH{,2,3}` | combined | done — ACT 243/0/2 |

## Flags

| flag | what it changes | verdict |
|---|---|---|
| `IMMU_PMP_TLBMISS_Q` | registers the I-side PMP verdict | in baseline |
| `DFAULT_ATTRIB_FIX` | stamps the fault on the faulting memop's own entry, not `rob_head` | **fixes the ROB bug in sim; regressed Linux on silicon** |
| `DFAULT_PRECISE` | holds that memop at the head until its pre-check resolves (BOOM `rob_unsafe`) | works, max hold 3 cycles; value unproven |
| `TRAP_PRIV_FETCH{,2,3}` | privilege/PC settling at trap entry | ACT clean; silicon untested |
| `NO_FWD` | disables forwarding | diagnostic only — bug persists without it |
| `MRET_PRIV_FETCH_FIX` | earlier privilege-fetch attempt | abandoned |
| `DFC_BASE`, `DFALLBACK_DBG`, `DFAULT_PRECISE_DBG` | counters | measurement only |

## Directed tests — baseline vs fix

All in `scratchpad/dtest2/`. Detail in `ROB_GAP_DIRECTED_TESTS.md`.

| test | checks | baseline | `DFAULT_ATTRIB_FIX` | `+ DFAULT_PRECISE` |
|---|---|---|---|---|
| `robgap_coincide.S` | register values, software only | **2999 lost / 3000** | 0 | 0 |
| `auipc_pf.S` | `x27` after `auipc`/`addi` | **2999 wrong / 3000** | 0 | 0 |
| `robgap_epc.S` | destroyed writes | **1999 / 2000** | 0 | 0 |
| `robgap_epc.S` | `mepc` correctness | 0 bad (report is precise) | 0 | 0 |
| `robgap_consist.S` | opcode at `mepc` | 0 bad; 1998 destroyed writes | — | — |
| `robgap_age2.S` | forward progress | **stalls, counter 0** | completes | — |
| `robgap_age3.S` | victim identity | **7813 faults / 1000 iters** | completes | completes |
| `robgap_livelock.S` | negative control | passes | passes | passes |
| `robgap_age.S` | age arbitration | **void** — never concurrent | — | — |

## Counters

| counter | build | result | meaning |
|---|---|---|---|
| `[DFCB]` branch/xret | `obj_dir_dfcb` | **0** of 6000+ | no branch redirect in the fault window |
| `[DFCB]` fence/sfence | `obj_dir_dfcb` | **0** | no fence in the window |
| `[DFALLBACK]` fell back | `obj_dir_dfb` | **0** of 957, 58 sv39 tests | fix never reverts to `rob_head` |
| `[HB]` max consecutive | `obj_dir_precise` | **3 cycles** | retirement hold cannot wedge |

## Open

| item | state |
|---|---|
| `out_combo` | **done, FAILED** — `Btrfs loaded` then instr access fault, panic (12:10) |
| Why `DFAULT_ATTRIB_FIX` regresses Linux | **open**; not an incomplete fix (fallback = 0), and **not** `TRAP_PRIV_FETCH` (combo tested it) |
| Next candidate | I-side PMP registered cut — stale PMP verdict vs current-cycle `~TLBMiss`, already reproduced in sim |
| `DFAULT_PRECISE` full ACT | running, 24/245 PASS |
| `DFAULT_PRECISE` value | unproven — the case it fixes was never observed |
| Age arbitration (BOOM `IsOlder`) | untested; two faults never coexist |
| Instruction access fault | open; see `iside-pmp-registered-cut` |
