# Plan: 150 MHz core clock (AXKU5)

## Context
cut7 meets 100 MHz and boots Linux on silicon (`out_axku5_m100_c7`, WNS +0.151). A 150 MHz target is
CDIV 8.67, which the flow cannot express. The nearest CDIV values are:
- **8.5 = 152.94 MHz (6.538 ns)**, the measurement target;
- **9 = 144.44 MHz (6.923 ns)**, the fallback.

`run_synth_then_impl_y2.tcl` now rounds `2*CDIV` to an integer, so 8.5 works.

Estimate from the 100 MHz netlist: all core paths with slack under 3.46 ns would fail at 6.54 ns. That is
**25,029 core_clk endpoints**, worst about -3.3 ns, 20-30 logic levels. That puts the current design at
about 102 MHz. The DDR4 IP's own 200 MHz domain is unaffected.

The measured value comes from `out_axku5_m150_c7` (cut7 at CDIV 8.5, running).

**Measured (2026-10-12, routed signoff at 6.538 ns):** cut7 -1.640, **cut8 -0.622 = 139.7 MHz**. The -3.3 ns
estimate above was too pessimistic (it came from a met build), and the route_design in-progress estimate of
+0.454 was too optimistic. Only routed signoff counts.

| Build | Target | Routed WNS | Achieved |
|---|---|---|---|
| m150_c7 (cut7) | 152.9 MHz | -1.640 | 122.4 MHz |
| m150_c8 (cut8) | 152.9 MHz | -0.622 | 139.7 MHz |
| m144_d8 (cut8 + ROM) | 144.4 MHz | -0.686 | 131.4 MHz |

A tighter target gave a better achieved period. So the looser-clock builds now over-constrain placement
(`PLACE_OVERCONSTRAIN`, removed before route): m144_oc (+0.40) and m137_oc (+0.80). A placement-directive
sweep at 144.4 MHz is also running (m144_pe/pn/pa).

Failing families at 152.9 MHz (`src/out_axku5_m150_c8/crit/`, 7,574 endpoints):

| # | Chain | Worst |
|---|---|---|
| A | walker / D-TLB -> PA -> PMA -> D$ request -> adapter accept CE | -0.622 |
| B | lsu ctx addr -> bare-mode PMP (`pmp_bare_store_fault`) -> exception encoder -> ROB mtval/code | -0.583 |
| C | walker -> I-MMU VA -> I-TLB CAM -> `ITLBMissF` -> `icache_stall` -> `exception_inflight` -> CSR write enables | -0.544 |
| D | precheck flops -> `precise_block_w` -> ROB `head_blocked` -> `commit_trap_sret`/exception -> trap -> clears -> enables | -0.586 |

Round 7 targets these (D, B, A, C, in order of exactness).

**Round 7, implemented (cut9 = cut8 + both flags):**
- **`ROB_XRET_UNBLK` (family D, rob.sv):** `head_blocked` now gates only the retire outputs (`commit_reg/store/is_atomic`, `rob_head_commit_o`). The xRET, pc_select and exception fire fields and the data fields come from the head whenever it is ready.
  - Why this is safe: a blocked head is the pre-checking store, so it is never an xRET, a redirect or an excepting entry. SVA `a_headblk_plain` checks this.
  - Data fields reach the CSRs only through `trap` or `rob_head_commit_o`, and both are 0 while the head is blocked.
- **`DMMU_TP_SPLIT` (family A, data_path.sv):** the core D$ request and the uncached requests no longer read the live `DTLBMissM` or `is_dcacheable`.
  - A paged S/U op uses `~precheck_done_q`, plus `is_dcacheable` latched on its clean pre-check cycle.
  - A bare or M-mode op uses the MEM-stage PMA (`mem_stage_cacheable`).
  - The verdict is frozen for the whole lsu_ql transaction, because a store can outlive its MEM instruction across a trap. The first version missed this, and SVAs `a_tp_*` fired 164 times in trapsafe.
  - `mem_hold_i` now also holds until a paged op's pre-check is done, which closes the dsettle window.
- **Verification:** cut9 passes act 310/312, rvtests 109, dv 13/13, trapsafe 10/10 and dtest2 8 PASS.
  - The `a_tp_*` and `a_headblk_plain` assertions never fire.
  - It is cycle-identical to cut8 on all 487 common tests.
- **Not cut:** family B would cost +1 cycle on every bare/M-mode memop, because those ops skip the pre-check. Family C needs the full front-end/back-end stall split.
- **Builds:** `m150_c9` (152.9 MHz) and `m144_c9` (144.4 MHz, `PLACE_OVERCONSTRAIN` 0.40), both with `ROM_SD_DIV512`.

**Round 7 builds at 152.9 MHz (2026-10-13):**

| Build | Flags | Routed WNS |
|---|---|---|
| m150_c8 / m150_d8 | cut8 | -0.622 / -0.520 |
| m150_c9 | + `ROB_XRET_UNBLK` + `DMMU_TP_SPLIT` v2 | -1.782 |
| m150_c9a | + `ROB_XRET_UNBLK` only | -1.197 |
| m150_c9d | + both, latch enabled on serve, `dont_touch` | -0.887 (134.7 MHz) |

- In both cut9 builds, the worst path is walker state -> dmmu VA mux -> D-TLB CAM -> PA -> PMP (4x CARRY8 TOR compare) -> `precheck_*_q` / `hptw/LSUAccessFaultInReg`. It was -0.60 in cut8.
- cut9a does not touch the D-MMU, yet this cone moved by 0.6 ns. So it is the volatile fmax limiter, and placement noise around it hides the effect of the other cuts.
- **Round 8 must cut this cone:**
  - Register the D-TLB PA (`pa_q`) and run PMP/PMA on `pa_q`. That makes the pre-check 2 cycles, and `PRECHK_1CLEAN` cancels the extra cycle.
  - Give the walker's own PTE-address PMP check (`LSUAccessFaultInReg`) the same split.
  - Alternatively, keep the walker PTE address off the TLB CAM input: CAM on the core VA only, with the walker address muxed in after the TLB.

**Round-6 verification:**
- **cut8z (round 6 without `PRECHK_1CLEAN`):** cycle-identical to cut7 on all 479 common tests.
- **cut8:** act 310/312 (2 XFAIL), rvtests 109 (5 N/A), dv 13/13, trapsafe 10/10, dtest2 8 PASS. 0 FAIL or ERROR.
  - The 20 dtest2 TIMEOUTs are non-self-checking tests that exceed the 600 s wall limit under load. The same set times out on cut7.
- **Cycle effect of `PRECHK_1CLEAN`:** -1272 cycles over 57 tests.
  - It adds +16/+28 cycles on two sv39 tests. That is one extra UART LSR poll iteration (`lwu`/`andi 0x20`/`beq` @ `0x80031abc`) before a print. Apart from that, the retired instruction stream is identical.
- **`fml_completion_never_dropped` (rob.sv:620)** fires in trapsafe t1c_timer, t5_div_ill and t5_div_ld. It is pre-existing: the no-flag baseline fires 6/2/3 times, and cut7, cut8z and cut8 fire 7/2/3. The property has no flush `disable iff`.

Three path families, all ~3.3 ns too long. File:line references are in the three exploration reports.

| # | Family | Chain | Worst |
|---|---|---|---|
| F1 | fetch -> stall | `if_id_reg_en_ff` -> iadu `increment_pc_by_2` -> 64-bit PC-2 carry -> I-TLB CAM -> `ITLBMissOrUpdateAF` -> `HPTWStallNoD` -> `atomic_unit_stall` -> `mem_wb_reg_en` -> `mem_wdata_src` -> LSU / D$ store data | -3.31 |
| F2 | commit -> trap | `rob_entries[valid]` -> head mux -> `commit_trap_sret` -> `priv_x`/`mstatus_x` -> `interrupt_pending` -> `trap` -> `exe_mem_reg_clr` -> RST bypass -> `rob_stall_id` -> enables -> ROB writes | -3.27 |
| F3 | D-TLB -> PMP | satp / walker -> D-TLB CAM -> PA -> PMP TOR (8 entries) -> precheck flops, D$ adapter `addr_q`/`wdata_q`, UC FSM | -3.15 |

## Round 6: zero-cycle, low risk
Each change sits behind a new flag (default off), with a sim assertion where useful.

1. **`PC_CORR_BIT1`** (F1, P3). `corrected_pc_if1 = {pc[63:2], pc[1] & ~increment_pc_by_2, pc[0]}`
   (dp ~574).
   - `increment_pc_by_2` implies `pc[1]=1`, so the subtract never borrows past bit 1.
   - Assertion: `increment_pc_by_2 |-> current_pc_if1[1]`.
   - Effect: removes the 64-bit carry from fetch VA -> I-TLB -> I$.
2. **`WDATA_SRC_LIVE`** (F1, P2). `mem_wdata_src = mem_wdata_frw_mem_tmp` (dp ~2193).
   - Every reader samples while `lsu_stall`=1, so `mem_wb_reg_en`=0 then.
   - Assertion: `(txn_q==T_BUSY | amo_start) |-> !mem_wb_reg_en`.
3. **`RST_BYP_NOCLR`** (F2, B1). `valid_exe_byp = inst_valid_exe & ~exe_inserted` (dp ~1241).
   - Every consumer is masked, or squashed by trap/redirect priority.
   - Three flops are not strictly equivalent; confirm with the GUARDCNT/cosim compare.
4. **`IRQ_PEND_3WAY`** (F2, C). Compute `interrupt_pending` / `cause` / `to_s` three ways from flops:
   no-xRET, post-mret and post-sret. A final mux selects on `xret_m_now`/`xret_s_now` (csr ~196-200,
   1186-1210).
   - This keeps ACT InterruptsU-00 behaviour.
5. **`ROB_CLR_CTRL`** (F2, B3). trap / commit / younger flush clear only
   `{valid, complete, pc_select, exception, trap_mret, trap_sret}` (rob ~265, 332, 382).
   - `mtval_value` must also be zeroed in the `ROB_ALLOC_FREE` tail write.
   - Effect: the `trap`/`commit` nets drop from about 22k loads to about 400.
6. **`PRECHK_1CLEAN`** (F3). `precheck_done_q <= precheck_clean & ~DTLBMissOrUpdateDAM`.
   - This is -1 cycle per paged S/U memop (a performance gain).
   - It also pays for the F3 split in round 7.

Measure: cut8 (= cut7 + round 6) at CDIV 8.5.

## Round 7: structural, 0 net cycles
7. **`DMMU_TP_SPLIT`** (F3). Register the D-TLB output (`tq`: PA, miss, pf, UpdateDA, PBMT, access type,
   priv). Run PMA/PMP on `tq.pa` and have the precheck resolve from stage P.
   - lsu_ql latches `{pa[31:12], cacheable}` into `ctx_q` at start. The D$ address, request gating,
     uncached request and `uc_addr_q` use those latched values, not a live re-translation in T_BUSY.
   - Close the `mem_hold_i` dsettle hole: `mem_hold_i = sel_hptw | uncached_stall | (memop_in_mem & ~precheck_done_q)`.
   - +1 cycle per paged memop, cancelled by `PRECHK_1CLEAN`, so net 0.
   - Optional: registered NAPOT masks for the PMP.
8. **`TRAP_FREE_EN`** (F2, B2). Trap-free copies of `if_id_reg_en` / `id_exe_reg_en` / `pc_reg_en` /
   `rob_insert_id` (with `redirect_now_nt`, `icache_stall_nt`).
   - Use them only for flops where trap already wins: clear, `trap_flush` or forced PC load.
9. **`FE_STALL_SPLIT`** (F1, P1), only if F1 still fails after round 6.
   - The live I-TLB-miss stall stays on the front-end enables only.
   - The back end gets registered terms plus `icache_stall_be`, and an EXE bubble on `exe_mem_reg_en & ~id_exe_reg_en`.
   - Cost: an I-walk may start >= 1 cycle later.

Then measure again; the next limiters will come from that report.

**`ROM_SD_DIV512` sim check (sdboot, cut8 flags):**
- Init up to the first CMD18 takes 1.95x as long as the `/256` control, as expected for /512. After the switch to /16 the two runs are identical, offset by that gap.
- Stage 0 loads stage 1 and stage 1 prints its banner in both runs.
- Both runs then hit the 11.25 M-cycle sim budget during the OpenSBI payload copy. That is a harness limit; the control stops at the same place.
- Vivado reads `rom_512.mem` ("read successfully") in every `*_d8` build.

## Round 8 plan (2026-10-13): take the walker state off the TLB inputs

**Data:** routed failing paths at 152.9 MHz from `out_axku5_m150_d8/crit` (cut8, -0.520, 5,074 endpoints) and
`out_axku5_m150_c9d/crit` (cut9d, -0.887, 5,486 endpoints).

**Finding:** every top-10 path in both builds starts at `hptw/WalkerStateReg`. The walker state chooses the
VA in front of **both TLB CAMs**:

| Side | Chain | d8 | c9d |
|---|---|---|---|
| D | walker state -> `hptw_muxed_addr_raw` mux (fo 91/89/44) -> `dmmu_vaddr` (fo 97) -> D-TLB CAM -> PTE RAM -> addressmux -> PMP (4x CARRY8 TOR) -> `precheck_{laf,saf,fault,clean}_q`, `hptw/LSUAccessFaultInReg` | -0.520 | -0.887 |
| D | (same front) -> PA -> request -> D$ adapter `addr_q/wdata_q/bmask_q/rd_q` CE | -0.516 | removed by `DMMU_TP_SPLIT` |
| I | walker state -> `hptw_pcspill` select (`sel_hptw & priv!=M`, fo 59/94) -> I-TLB CAM -> `CAMHit` -> `ITLBMissF` -> `icache_stall` -> `exe_mem_reg_en`/csr_en -> ROB, pmpaddr, if_id, exe_mem CE | -0.519 | - |
| I | (same front) -> I-TLB PTE -> `instr_access_fault_if` -> `ifault_redirect_armed_q`, `if_fault_pending_q`, `if1_if2_fault`, `iafw_*` | - | -0.70 |
| dbg | `dm_inst/command_reg` -> `dbg_ar_ad` -> CSR address mux -> `non_existent` -> `illegal_inst_mem` -> `exception_mem` (fo 101) -> ROB entries (2,766 endpoints) | - | -0.533 |

The walker front costs about 4-5 levels with fan-outs of 44-97 (about 2 ns). It sits ahead of the CAM even
though, while the walker owns the D-MMU (`DisableTranslation=sel_hptw`), the TLB result is never used.

**Changes**, each behind its own flag and default off:

1. **`DTLB_VA_CORE` (largest gain).**
   - Give `mmu.sv` a separate `VAdrTLB` port for the TLB (CAM, PTE RAM, tlbcontrol), driven by `dmmu_core_va` (no walker mux). `addressmux` keeps `VAdr` (walker or core) as its bypass arm.
   - This is equivalent because, when `sel_hptw=1`, `Translate=0` gates every TLB output (`tlbcontrol.sv:119-126`) and `addressmux` selects the bypass.
   - On a TLB fill (`DTLBWriteM`), the walker currently presents `hptw_vaddr_stable`, the core VA latched at walk start (`hptw.sv:354,364`). MEM holds the op through the walk, so `dmmu_core_va` carries the same VPN.
   - SVAs:
     - `DTLBWriteM |-> dmmu_core_va[VPN] == hptw_vaddr_stable[VPN]`;
     - `!sel_hptw |-> VAdrTLB == VAdr`.
   - Expected effect: the walker -> PMP paths lose the CAM and PTE RAM (about 5 levels). Walker paths become walker -> address -> PMP. Core paths become `dmmu_core_va` flop -> CAM -> PMP.
   - **Not strictly zero-cycle.** The LRU updates on `TLBHit = CAMHit & TLBAccess` (`tlblru.sv:53`, `tlbcontrol.sv:125`), which `Translate` does not gate. During walker accesses it would update on core-VA hits instead of walker-address hits, so replacement and cycle counts can shift in paged tests. Those deltas are expected; tests must still pass.
   - `PBMemoryType` is `Translate`-gated (`tlbcontrol.sv:83`), so walker PTE fetches are unaffected.
2. **`SELHPTW_Q`.** Add an exact registered copy of `SelHPTW` in hptw.sv: `SelHPTW_q <= ~(reset|FlushW) & (NextWalkerState != IDLE)`.
   - Use it for the `hptw_pcspill` select and the `dmmu_vaddr` select.
   - SVA: `SelHPTW_q == SelHPTW`.
   - Effect: the select starts at a replicable flop instead of a 4-bit state decode with fan-out 59-94. The I-side paths lose about 2 high-fan-out levels.
   - Use one explicit copy per consumer (I-select, D-select), not `dont_touch` on one high-fan-out flop. Synthesis retiming cost cut9 1.2 ns, and `dont_touch` would block phys_opt replication.
3. **`DBG_CSR_ILL_PIPE`.** The illegal / non-existent CSR check (`illegal_exec`) uses the pipeline's `csr_addr_mem`, not the debug-muxed CSR address.
   - Debug abstract accesses never raise pipeline exceptions.
   - SVA: equal while `!core_halted`.
4. **`BARE_PMP_EXE` (family B).** `csr_file pmpaddr` -> bare-mode `mem_stage_pmp` (data_path.sv:2414) -> `pmp_bare_*_fault` -> exception encoder -> ROB entries. That is 1,098 failing endpoints at -0.433 in d8.
   - Bare and M-mode ops skip the pre-check (`memop_in_mem` requires paging, data_path.sv:2507), so a latch would cost +1 cycle per M-mode memop.
   - Instead, run the PMA/PMP check on the EXE-stage address and carry the verdict in `exe_mem_reg`. This is zero-cycle, but it puts ALU -> PMP into the EXE stage, and that has to fit.
   - SVA: the registered verdict equals the live MEM-stage check whenever `inst_valid_mem` and no LSU tail is active.
   - If ALU -> PMP does not fit, fall back to the +1 cycle bare hold.
5. **Measure, then decide:**
   - If the walker's own PTE-address PMP check (`LSUAccessFaultInReg`) is still the worst path, run that PMP check one state earlier: the address is stable in `L*_ADR`, and the result can be registered for `L*_RD`.
   - If the I-side CAM -> miss -> `icache_stall` -> enables path (family C) is still the worst, do `FE_STALL_SPLIT`.

**Base:** cut9d (cut8 + `ROB_XRET_UNBLK` + `DMMU_TP_SPLIT`) + round 8.
- Round 7 targets families D (`precheck_clean_q` -> if_id/PC CE, -0.511 in d8) and A (adapter CE, -0.516).
- Its builds lost to cut8 because the walker cone swung, not because of the changes. DTLB_VA_CORE removes that cone.
- Keep cut8 + round 8 as the A/B arm.

**Expected worst groups after round 8** (d8 slack). Round 8 is not expected to close 152.9 MHz by itself:
- div `rs1_q` -0.299;
- dm `pstate` -0.292;
- adapter `addr_q` start -0.334;
- whatever the I-side CAM -> `icache_stall` -> enables chain leaves after `SELHPTW_Q`.

At 144.4 MHz (0.385 ns more margin), those d8 groups would pass.

**Verification:** lint; act / rvtests+dv / dtest2 in parallel, then trapsafe. The new SVAs must never fire, and
`[GUARDCNT] cycles=` must be identical to cut9d for `SELHPTW_Q`, `DBG_CSR_ILL_PIPE` and `BARE_PMP_EXE`. Paged tests may differ for `DTLB_VA_CORE`, because of the LRU.

**Builds:** two placement directives (ExtraTimingOpt + Explore) per measurement at CDIV 8.5, with a cut8 control
on the same two directives in the same batch. That makes 6 builds: cut8, cut9d+R8 and cut8+R8. Run-to-run noise
is +/-0.3-0.6 ns, so a single build cannot rank a change. Retarget the better routed DCP to the highest CDIV
that signs off (see memory: retarget-routed-dcp-clock). Clean the regression scratch after each round
(`/` was at 97%).

### Round 8 implemented and verified (2026-10-13, cut10 = cut9d + round 8)
- **Flags:** `DTLB_VA_CORE`, `SELHPTW_Q`, `DBG_CSR_ILL_PIPE`, `BARE_PMP_EXE`, all in the run_synthesis_y2.tcl pass-through list.
  - `BARE_PMP_EXE` adds `csr_bar_mem`: a write to mstatus, pmpcfg or pmpaddr in MEM flushes the younger instructions and refetches pc+4. It does not flush the TLB or drain stores. The change spans `data_path.sv`, `control_unit.sv` and `rv64imac_top.sv`.
- **Bug found by the regressions (fixed):** `csr_bar_mem` also reached lsu_ql's `rob_flush_i`, and the amo_unit drops the LR reservation on that flush. A `csrw mstatus` between LR and SC therefore failed the SC (ACT `sv39_exceptions_Zalrsc_Mmode`).
  - Removing flags one at a time showed only `BARE_PMP_EXE` causes it.
  - Fix: `rob_flush_i((flush_rst & ~csr_bar_mem) | trap)`.
- **Results:** act 310/312, rvtests 109, dv 13/13, trapsafe 10/10.
  - The 8 dtest2 TIMEOUTs are wall-clock only. Rerun with no wall limit, all 8 reach the 2.5 M-cycle budget with 0 assertions (501-539 s), the same as cut9d (NOCHECK).
  - The new SVAs never fired: `a_dtlb_fill_key`, `a_selhptw_q`, `a_bare_pmp_exe`.
- **Cycles vs cut9d:** +44 per test (median), from the refetch barrier. The largest increase is +24,724 on `mcsr_walk-0x`. No test is faster. A barrier costs a few cycles per mstatus/PMP write, which happens only in M-mode firmware.
- **Builds at 152.9 MHz:**

| Build | Netlist | Placement |
|---|---|---|
| `m150_e8` | cut8 control | Explore |
| `m150_d8` | cut8 control (existing) | ExtraTimingOpt |
| `m150_c10` | cut10 | ExtraTimingOpt |
| `m150_c10e` | cut10 | Explore |
| `m150_r8` | cut8 + round 8 | ExtraTimingOpt |
| `m150_r8e` | cut8 + round 8 | Explore |

### Round 8 results at 152.9 MHz (routed WNS)

| Netlist | ExtraTimingOpt | Explore |
|---|---|---|
| cut8 (control) | -0.520 | -0.519 |
| cut8 + round 8 | -0.551 | **-0.332** (145.6 MHz) |
| cut9d + round 8 (adds round 7) | -0.775 | -0.601 |

- **Round 7 hurts in both directives** (-0.22 / -0.27 ns vs the same directive without it). Drop `ROB_XRET_UNBLK` and `DMMU_TP_SPLIT` from the deploy set. They stay as verified, default-off flags.
- **Round 8 is worth up to ~0.19 ns,** but only one of the two directives showed it. Placement noise (~0.2-0.3 ns) is the same size as the effect.
- **Deploy:** m150_r8e retargeted to CDIV 9 = **144.44 MHz, WNS +0.053** (`out_axku5_m144_rt`, `a32bdc9d`).
- **Next for 152.9 MHz:** extract the 699 remaining failing endpoints of m150_r8e and plan round 9 from them.

## Final bitstream and boot images (for the CDIV that closes: 8.5, else 9)
- **Boot ROM SD init must stay <= 400 kHz.** /256 is only in spec up to 102 MHz. Use /512
  (`SPER=2, SPCR=0x40`, espr 1000, clkcnt 0xff): 299 kHz at 152.9 MHz. Then set `SPER=1, SPCR=0x41` (/16)
  after init. This is a rom.mem change, so do it before the deploy build.
- **stage1:** `make CORE_HZ=152941176`.
  - `UART_DIV` = 166 (57,583 baud, -0.03%).
  - Init needs /512 above 102.4 MHz: extend the `CORE_HZ` divider table with SPER=2.
  - Bulk SPI /8 = 19.1 MHz (<= 20 MHz rule).
- **FDT:** `fdt_clk2.py ... 152941176`, giving timebase 50,980,392.
- **Deploy build:** production `wrap_axku5.tcl` set + all flags at the chosen CDIV.

## Verification (every round)
- Lint (Verilator `--lint-only --assert`). Pass every flag to regress.py explicitly; `--define` replaces
  the defaults.
- Regressions: act / rvtests+dv / dtest2 as parallel `regress.py` runs, then trapsafe sequentially on the
  prebuilt sims.
- Compare `[GUARDCNT] cycles= dmmu_serve_mem=` per test against the previous round. Use this counter, not
  `$finish` time, which is printed in whole ms.
  - Zero-cycle flags must match exactly.
  - `PRECHK_1CLEAN` / `DMMU_TP_SPLIT` changes must show the expected deltas.
- New assertions must never fire.
- Netlist: `check_timing -loops` = 0. Measured fmax = 1/(6.538 + abs(WNS)) at CDIV 8.5.
- Silicon: boot to login with the matching SD image set.
