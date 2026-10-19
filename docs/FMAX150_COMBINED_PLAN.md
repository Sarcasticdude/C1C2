# 150 MHz on the full-feature core (branch axku5-150m)

**Native SD controller closed at 150.000 MHz (2026-10-19):** `m150_d11e` (-0.147) + `postroute_opt.tcl` -> -0.091,
retargeted to 150.000 MHz: WNS **+0.036**, true hold +0.011, 0 loops, DRC identical ->
`bitstream/concordia2_axku5_m150_sdnative_e97e02a8.bit`. Other d11 placements: d11 -0.256, d11n -0.150 (PO no gain),
d11t at CDIV 7.0 -1.358 (6.74 ns achieved; the tighter target did not help).

**Native SD controller (2026-10-16, user request):**
- Merged from `sdcard-axi-slave` 0fc16638 (d0c3d40): LiteSDCard native 4-bit SD on crossbar slave 8, flags
  SDCARD_EN + SDCARD_NATIVE, needs DMA_EN.
- 150 MHz boot ROM `rom_native.mem` (DIV_ID 380 / DIV_RUN 6, 7fed68f) and `stage1/stage1-150m-sdnative.bin` (69bfb1d5).
- Builds `m150_d10` / `m150_d10e` (the d8 set + SDCARD_EN SDCARD_NATIVE), regression `m150d10` (adds the `sdcard` suite and the
  native sdboot tests). Card script `scripts/card_150m_sdnative.sh`.
- d10 signoff at 6.538 ns: `m150_d10` -0.558, `m150_d10e` -0.543. No failing path touches the SD controller; the core
  families that d8e met at exactly 0.000 moved over (divider rs1_q -> u_divu -0.56; exe_mem -> D-TLB -> precheck / uc; satp ->
  walker; precheck_saf -> ROB; xbar in-flight counter -> aw_spill). `DIV_PIPE` (8d8d09c) cuts the divider family.
- d11 (d10 + DIV_PIPE): `m150_d11` / `m150_d11e` / `m150_d11n` at CDIV 8.5, `m150_d11t` at CDIV 7.0 (5.385 ns; the peer's
  m200_f186 achieved ~6.38 ns at that target).

**Result (2026-10-15 21:05): timing closed at 150.000 MHz with the DMA.**
- Build: `m150_d8e` (`wrap_axku5_m150_d8e.tcl`, Explore placement, CDIV 8.5). The flags are the d8 set:
  - the bppe set;
  - DBG_QUIET_Q, WANDER_ILA_OFF;
  - LSUDQ_HEAD_Q, LSULQ_PA_SERVE, LSUDQ_WDATA_Q, BP_PREDECODE_Q;
  - DC_SETTLED_FSM, ITLB_Q, TRAP_VEC_SPLIT, CLS_EV_Q, GIVEUP_STICKY_ONLY;
  - DC_WORDSEL_SPLIT, DC_RD_HITWAY, BARE_ADDR_ADD, PMP_PA32, IRQ_DEST_FIX, TRAP_PC_PRE;
  - DMA_EN, DC_IDLE_CAPTURE, LSUDQ_BUSY_Q, DPORT_STALL_NOACK.
- Timing:
  - At 152.94 MHz: WNS 0.000, 0 failing endpoints.
  - Retargeted on the routed DCP to 150.000 MHz (MMCM 6.0/8.0; `out_axku5_m150_d8e_150m`): WNS **+0.126**,
    true hold **+0.010**, 0 loops, fully routed, DRC identical.
- Bitstream: `bitstream/concordia2_axku5_m150_dma_ab853263.bit`.
- Boot images: `stage1/stage1-150m-dma.bin`, `linux/fw_jump-150m.bin`, `linux/my-soc-150m.dtb`.
- Cycle cost against the pre-150 MHz design comes from `BP_PREDECODE_Q` (+1.76% per peer), `ITLB_Q` (+0.009%) and
  `DC_SETTLED_FSM` (fences only). The user has not yet decided on the cycle-costing flags; this build includes them.
- Not yet booted on silicon.

**Without `DC_SETTLED_FSM`** (user gate 2 for 200 MHz did not approve it), the d9 set = d8 minus `DC_SETTLED_FSM`:
- Regression `m150d9` passes in full: baseline assertion hits only, -2,484 cycles vs d8.
- Signoff at 6.538 ns: `m150_d9` -0.588 (~140 MHz), `m150_d9e` -0.995. Neither reaches 150 MHz (a 150 MHz retarget needs
  >= -0.129).
- The cone `DC_SETTLED_FSM` cut comes back on top in d9e: D$ tag -> CacheStall -> fence.i `fencei_icache_reinval` -> I$
  FSM -> `icache_cstall` -> ifu commit -> BTB / BHT / `fva` (-0.85..-0.98).
- `DC_SETTLED_FSM` costs **+0.0015%** cycles over 536 tests (worst +0.12%), only on sfence / fence.i / CQ drains.

**200 MHz directive sweep** (d7 set, CDIV 6.5 = 5.000 ns, routed signoff):

| Build | Placement | WNS @ 5 ns | Achieved |
|---|---|---:|---|
| s200_end | ExtraNetDelay_high | -2.570 | 132 MHz |
| s200_eto | ExtraTimingOpt | -3.208 | 125 MHz |
| s200_asl | AltSpreadLogic_high | -2.662 | 131 MHz |

Placement sweep verdict: ExtraNetDelay_high and AltSpreadLogic_high are within noise of each other; ExtraTimingOpt is
worse. The route-only stage was not run: the user paused the 200 MHz D-TLB work, and the peer owns that design.

At 5 ns the limiters are structural: MEM address -> D-TLB -> PA -> PMP -> precheck / uncached registers in one cycle
(-2.57), and precheck fault -> ROB (6,549 endpoints). Placement directives do not close that. The 45% overconstraint also
places worse than the 6.538 ns target, where the same netlist closes 150 MHz.

The full-feature core is LSUDQ+CQ, AXI bursts, the ifu_v2b fetch pipeline with PMU, and the branch predictor
(bp-predictor-m100, d5f2795). The 150 MHz timing work from fmax150-cut3 is ported in 8ff609b.

## Measured at CDIV 8.5 (6.538 ns), routed (2026-10-14)

| Build | Configuration | WNS | Failing endpoints | Achieved |
|---|---|---|---|---|
| m150_bp0 | wrap_axku5_m100_bp.tcl set (100 MHz production) | -1.995 | 27,749 | 117 MHz |
| m150_bp | + RST_BYP_NOCLR IRQ_PEND_3WAY ROB_CLR_CTRL PRECHK_1CLEAN DTLB_VA_CORE SELHPTW_Q DBG_CSR_ILL_PIPE BARE_PMP_EXE ROM_SD_DIV512, ExtraPostPlacementOpt | -1.830 | 13,351 | 120 MHz |
| m150_bpe | same, Explore | -1.642 | 13,460 | 122 MHz |

The old core (lsu_ql + the old fetch) reaches 150.000 MHz at +0.127 with the same flags (`out_axku5_m150_rt_r8p_po`).
The ~1.6 ns gap here comes from the features the old core does not have. Crit data:
`src/out_axku5_m150_bpe/crit/` and `src/out_axku5_m150_bp/crit/` (all_paths.tsv, path_1..10.rpt).

## Failing families (m150_bpe / m150_bp)

| # | Chain | Worst | Endpoints | Owner |
|---|---|---|---|---|
| Q | lsudq `lq_head_q` / `sq_head_q` (fo 52-78) -> head-entry address mux -> `mem_addr_mem_o` -> `dmmu_core_va` -> D-TLB CAM -> PA -> PMP -> `precheck_*_q`, `lsulq_pa_q`, `pb_uc_q` | -1.63 | ~3,000 | other session: `LSUDQ_HEAD_Q` |
| W | stall network -> `mem_wb_reg_en` rise mux -> store data -> D$ adapter `wdata_q`, `uc_wdata_q` (`WDATA_SRC_LIVE` is blocked with LSUDQ) | -1.80 | 256 | other session: `LSUDQ_WDATA_Q` |
| P | `priv_lvl` -> I-MMU VA select (fo 64) -> I-TLB CAM -> `ITLBMissF` -> `hptw_stall_pipe` -> `atomic_unit_stall` -> lsu `pmu_ev4` -> csr `hpm_cnt` CE | -1.64 | ~2,000 | this branch: `PMU_EV_Q`, `ITLB_VA_NOPRIV` |
| T | D$ / I$ tag BRAM output -> hit -> ROB entries (1,347), ifu fetch queue `q_pt`, predictor `pr_tgt` | -1.31..-1.80 | ~9,000 | this branch, next |

## Fixes on this branch

- **`PMU_EV_Q`** (csr_file.sv): the HPM counters count the previous cycle's events (registered `pmu_ev2/3/4`,
  `pmu_cat` and count enable). `mcycle`, `minstret` and the classifier bank stay live and exact. This removes the
  ~2,000 `hpm_cnt` CE endpoints.
- **`ITLB_VA_NOPRIV`** (data_path.sv): the I-TLB CAM looks up `sel_hptw_qi ? iptw_vaddr_stable : corrected_pc_if1`
  without the `immu_priv_eff != M` term.
  - Exact: with the I-MMU in M-mode, `Translate=0` gates every I-TLB output, and an I-TLB fill only happens on a translating walk.
  - The bypass / PMA address keeps the full select.
  - SVA `a_itlb_va_nopriv`.
  - Needs `SELHPTW_Q` and `DTLB_VA_CORE`.
- **Integration fixes already in 8ff609b:**
  - `lsulq_pa_q` latch under `PRECHK_1CLEAN`;
  - `csr_bar_mem` in ifu_v2b;
  - guards: `WDATA_SRC_LIVE` with LSUDQ; `LSU_BUSY_Q` / `LSU_ADDR_Q` / `DMMU_TP_SPLIT` with LSULQ.

## Verification

- Regressions use `/home/ali/yocto_ACT/regress_scratch/m150bp/{base100,m150,m150p}_*`. Define files are in the same directory.
- base100 and m150 pass act 310/312, rvtests 109, dv 13/13, dtest2 (8 PASS, 0 TIMEOUT) and trapsafe 10/10.
- Pre-existing on d5f2795, not from this port: `lsudq.sv:1128 "rob_id queued twice (SQ)"`, 24 hits in trapsafe
  t5_div_ld / t5_div_ill. The other session is triaging it.
- `PMU_EV_Q` is invisible to the regressions (`C2_SAIL_COUNTER_COMPAT` compiles the PMU out in sim). It is linted with
  the PMU compiled in.

## Round r1 (2026-10-15)

Flags: m150_bppe set + `DBG_QUIET_Q`, `WANDER_ILA_OFF` + the axku5-200m round-1 cuts (`LSUDQ_HEAD_Q`, `LSULQ_PA_SERVE`,
`LSUDQ_WDATA_Q`, `BP_PREDECODE_Q`, cherry-picked from be1bdfd). Builds: `m150_r1` (ExtraPostPlacementOpt), `m150_r1e` (Explore).

- **`DBG_QUIET_Q`** (core_dbg_fsm.sv):
  - The drained debug halt uses last cycle's `core_quiet`, sampled only while `halt_drain_o` was already high.
    Nothing can have entered the ROB since, so the halt is one cycle later, never early.
  - SVA `a_dbg_quiet_q`.
  - JTAG_TEST: identical results with and without the flag (35 retired in the halt window, same 5 pre-existing harness failures).
- **`WANDER_ILA_OFF`** (data_path.sv): drops `mark_debug` on the unused `dbg_w_*` registers, so synthesis prunes them.
- **`DC_SETTLED_FSM`** (cvw_cache_wrap.sv, r2):
  - `store_settled_o` = adapter idle & FSM in ACCESS & no flush request, from flops. This implies `~CacheStall`
    (SVA `a_settled_fsm`).
  - Not zero-cycle: +2 to +196 cycles on 16/145 tests, all with sfence/fence.i/CQ fences.

### r1 routed signoff (6.538 ns, 2026-10-15 13:05)

| Build | WNS | Failing | Achieved |
|---|---:|---:|---|
| m150_r1 (ExtraPostPlacementOpt) | -1.000 | 7,975 | 133 MHz |
| m150_r1e (Explore) | **-0.722** | 5,891 | **138 MHz** |

r1e families (`src/out_axku5_m150_r1e/crit/all_paths.tsv`):

| Family | Worst | Endpoints | Cut |
|---|---:|---:|---|
| MEM address / lsu amo_q -> `lsu_txn_busy` -> D-TLB -> PMA -> `wrreq` -> D$ adapter `addr_q`/`wdata_q`/`bmask_q` CE | -0.72 | ~100 | `DC_IDLE_CAPTURE` (new) |
| D$ tag -> read word -> lsu `rob_data_q` | -0.71 | 61 | `DC_RD_HITWAY` (r6) |
| D$ tag -> stall network -> `id_exe`, BTB, ROB, hpm/CSR CEs, divider | -0.69..-0.45 | ~2,700 | `GIVEUP_STICKY_ONLY`, `DC_SETTLED_FSM` (r4) |
| ROB -> trap PC -> `dpc` / `fva` | -0.69 / -0.66 | 89 | `TRAP_PC_PRE` (r6) |
| `id_exe` -> `bare_fault` | -0.67 | 2 | `BARE_ADDR_ADD`, `PMP_PA32` (r6) |
| `id_exe` -> ifu `cursor` / `q_rd` / `if_id` | -0.66..-0.58 | ~300 | open |
| same front -> D-TLB -> PMP -> `precheck_*_q`, `pb_uc_q` | -0.68..-0.47 | ~10 | open (the `lsu_txn_busy` VA select) |
| axi_xbar demux in-flight counter -> `uc_wvalid_q` | -0.54 | 1 | open |
| ifu `fva` -> RST | -0.51 | 186 | `ITLB_Q` (r4) |

### Rounds r4-r6 flags (all default off)

| Flag | File | Cut | Cycles |
|---|---|---|---|
| `ITLB_Q` | data_path.sv, hptw.sv | I-walk starts on live & last-cycle miss; `HPTWStallNoD` reads the flop (`ITLBMissStallF`). SVAs `a_itlbq_start`, `a_itlbq_cover` | **+0.009%** (144 tests, max +0.28% icache-alias); user decides adoption |
| `TRAP_VEC_SPLIT` | data_path.sv, csr_file.sv | vectored trap PC: 8-bit add + `tvec_hi_inc` select. SVA `a_trap_vec_split` | 0 |
| `CLS_EV_Q` | csr_file.sv | classifier bank counts last cycle's category (needs `PMU_EV_Q`) | PMU only |
| `GIVEUP_STICKY_ONLY` | data_path.sv | no live D$ give-up term in the load/store access faults; sticky `giveup_fault_q` still faults the next MEM instruction | only on a bus give-up (no D-side give-up test exists) |
| `DC_RD_HITWAY` | cache.sv, cacheway.sv | CPU read word's ways by `HitWay` alone (needs `DC_WORDSEL_SPLIT`); `a_dc_wordsel_split` checks at every ack | 0 |
| `IRQ_DEST_FIX` | csr_file.sv | **bug fix**: `trap_to_s_mode` masked by `~any_m_target_int`. Before, an M-target interrupt valid together with an S-target one went to S with the M cause (Linux: MTIP -> scause=7). Test `dtest2/irq_dest` fails without it | 0 |
| `TRAP_PC_PRE` | csr_file.sv, data_path.sv | trap PC = priority select (by `g_*`) of targets precomputed from the CSR flops (needs `IRQ_DEST_FIX`). SVA `a_trap_pc_pre` | 0 |

Builds: `m150_r4(e)` = r1 + `DC_SETTLED_FSM ITLB_Q TRAP_VEC_SPLIT CLS_EV_Q GIVEUP_STICKY_ONLY`.
Regressions: `m150r3` = r2 + `ITLB_Q TRAP_VEC_SPLIT`; `m150r5` = r3 + `CLS_EV_Q GIVEUP_STICKY_ONLY DC_WORDSEL_SPLIT
DC_RD_HITWAY BARE_ADDR_ADD PMP_PA32`; `m150r6` = r5 + `IRQ_DEST_FIX TRAP_PC_PRE`.

### Regression results (2026-10-15, `regress_scratch/m150bp/m150r{1,3,5,6}_*`)

| Set | act | rvtests | dv | dtest2 | lsuq | trapsafe | Cycles |
|---|---|---|---|---|---|---|---|
| r1 | 310/312 | 109 (+5 XFAIL) | 13/13 | 8 PASS, 0 TIMEOUT | 18/18 | 10/10 | baseline |
| r3 (+`DC_SETTLED_FSM ITLB_Q TRAP_VEC_SPLIT`) | 310/312 | 109 | 13/13 | 8 PASS | 18/18 | 10/10 | +3,300 over 457 tests (fences, I-walks); `robgap_coincide` +0.7% |
| r5 (+`CLS_EV_Q GIVEUP_STICKY_ONLY DC_WORDSEL_SPLIT DC_RD_HITWAY BARE_ADDR_ADD PMP_PA32`) | 310/312 | 109 | 13/13 | 8 PASS | 18/18 | 10/10 | identical to r3 (457/457) |
| r6 (+`IRQ_DEST_FIX TRAP_PC_PRE`) | 310/312 | 109 | 13/13 | **9 PASS** (+`irq_dest`) | 18/18 | 10/10 | identical to r5 (534/534) |
| d6 = r6 + `DMA_EN` (dma-integration merged, 044442a) | 310/312 | 109 | 13/13 | 9 PASS | 18/18 | 10/10 | identical to r6 (535/535); also dma 1/1, bootrom 1/1, sdboot 2/2 (CPU and DMA), dhrystone 1/1 |
| d7 = d6 + `DC_IDLE_CAPTURE LSUDQ_BUSY_Q` | 310/312 | 109 | 13/13 | 9 PASS | 18/18 | 10/10 | identical to d6 (536/536); dma, bootrom, sdboot 2/2, dhrystone pass |
| d8 = d7 + `DPORT_STALL_NOACK` | 310/312 | 109 | 13/13 | 9 PASS | 18/18 | 10/10 | identical to d7 (536/536); dma, bootrom, sdboot 2/2, dhrystone pass; `a_dport_noack` silent |
| d10 = d8 + `SDCARD_EN SDCARD_NATIVE` (native SD controller) | 310/312 | 109 | 13/13 | 9 PASS | 18/18 | 10/10 | identical to d8 (536/536); dma 1/1, sdcard 3/3, sdboot 9/9 (native, all variants), bootrom 1/1 (after the rom_native.mem harness fix a3ecbc2), dhrystone 1/1 |
| d11 = d10 + `DIV_PIPE` (+1 cycle per DIV/REM) | 310/312 | 109 | 13/13 | 9 PASS | 18/18 | 10/10 | +0.017% over 533 tests (timer tests excluded: their interrupt alignment shifts), worst +2.9% (`t5_div_ld`, mostly divides); dma, sdcard 3/3, sdboot 9/9, bootrom, dhrystone pass; `a_div_lzc_q` silent |

Signoff so far at 6.538 ns: r1 -1.000 / r1e -0.722; r4 -1.283 / r4e -1.203 (r4's flags do not touch the worst family,
the lsu busy -> D-TLB -> D$ adapter / precheck front, so its WNS is that family's placement noise). That front is cut by
`DC_IDLE_CAPTURE` + `LSUDQ_BUSY_Q` (d7), and the D$ ack -> `atomic_unit_stall` -> enables family by `DPORT_STALL_NOACK`
(d8). Builds `m150_d8` / `m150_d8e` (DMA) start after r6e.
r6e signoff -1.295 (r4 + `DC_RD_HITWAY BARE_ADDR_ADD PMP_PA32 TRAP_PC_PRE IRQ_DEST_FIX`, no busy/adapter cut yet): the D$
families are gone from the top. Remaining: the lsu busy front (-1.30, fixed in d7/d8) and a commit/trap broadcast,
`rob_inst/head` -> head complete -> xret detect -> `IRQ_PEND_3WAY` post-xret irq select -> `int_pend` -> trap (fo 146) ->
(a) `ifu_walk_inhibit` -> `hptw_imiss_in` -> walker registers (-0.96), (b) lsudq enqueue enables `sq_mem` (1,117
endpoints, -0.81) / `lq_mem` (-0.77), (c) RST (-0.69). Candidate: take interrupts without the same-cycle post-xret
lookahead (one cycle later after an xret; must not open a window after a csrw that disables interrupts). Decide after the
d8 signoff.
200 MHz directive sweep (user request): `s200_end` / `s200_eto` / `s200_asl` = d7 set at CDIV 6.5, place
ExtraNetDelay_high / ExtraTimingOpt / AltSpreadLogic_high; then route-only variants on the best placement.

Assertion hits are the baseline in every set: trapsafe 24 `queued twice` and 9 `fml_completion_never_dropped`
(11 before `BP_PREDECODE_Q`); lsuq 2 `fml_completion_never_dropped`; dtest2 1 `a_exc_entry_unsafe`. No new SVA fired.

### What-if on the m150_bppe routed DCP (false paths, no re-place)

`scratchpad/whatif/whatif{3,4}.tcl`. Stage A cuts all 6 `dont_trap` net copies (the netlist replicates the driver; cutting
one copy hides nothing). B over-approximates `LSUDQ_HEAD_Q` (no path from the lsu queue state). C over-approximates
`BP_PREDECODE_Q` (no path from I$ RAM to `q_*`/`pr_*`/`ras_*`).

| Family (start -> end) | bppe | after A | after A+B+C | Chain / next cut |
|---|---:|---:|---:|---|
| D$ tag -> ifu cursor/fva | -1.375 | **-0.015** | | CacheStall -> core_quiet -> dont_trap: `DBG_QUIET_Q` |
| D$ tag -> RST / ROB / SQ | -0.79..-1.03 | -0.785 / -0.635 / -0.625 | | ack -> `l2_giveup_err_mem` -> `load/store_amo_access_fault_mem` -> lsudq `mem_read_i` -> `lsu_stall` -> `mem_wb_reg_en` |
| ifu `fva` -> RST / ctx / ROB / SQ / hpm | | | -1.011 / -0.964 / -0.861 / -0.856 / -0.707 | I-TLB CAM -> `ITLBMissF` -> `HPTWStallNoD` (IDLE & I-miss) -> `atomic_unit_stall` -> `mem_wb_reg_en` (fo 106): **`ITLB_Q`** |
| ifu `fva` -> `uc_wdata_q` / D$ `wdata_q` | | -1.442 / -1.370 | | same stall -> store-data select: `LSUDQ_WDATA_Q` (r1) |
| ROB entry -> ifu cursor/fva | | | -0.877 / -0.863 | commit -> int_pend -> `trap_to_s_mode` (fo 87) -> 64-bit trap-PC add -> fva: `TRAP_VEC_SPLIT`, then `TRAP_PC_Q` |
| D$ LRU -> lsu `rob_data_q` | | | -0.946 | load data way select |
| `id_exe` -> `bare_fault` | | | -0.937 | `BARE_PMP_EXE` check in EXE |
| `precheck_laf_q` -> ROB `num_entries` | | | -0.871 | fault -> ROB flush |
| lsu `iss_q` -> csr `cls_cnt` | | | -0.846 (1,536) | PMU classifier counters are still live |

## Next

1. Measure `PMU_EV_Q` + `ITLB_VA_NOPRIV` (m150_bpp / m150_bppe).
2. Design T from its full chains (`crit/t_*.rpt`).
3. Merge `LSUDQ_HEAD_Q` / `LSUDQ_WDATA_Q` from axku5-200m when they pass regression.
4. Build with two placements per step, run `postroute_opt.tcl`, and retarget to 150.000 MHz (`retarget_clk.tcl ... 6.0 8.0`).
