# Plan: 150 MHz (round 9)

## Target

The MMCM output divider has 0.125 steps (`CLKOUT0_DIVIDE_F`, MMCME4), so the core clock is `1300 MHz / CDIV`.

| CDIV | Clock | Period | Gap to the best achieved (6.870 ns) | Status |
|---|---|---|---|---|
| **8.625** | **150.72 MHz** | 6.635 ns | 0.235 ns | **target** |
| 8.75 | 148.57 MHz | 6.731 ns | 0.139 ns | fallback |
| 9 | 144.44 MHz | 6.923 ns | met | deployed (`out_axku5_m144_rt`, WNS +0.053) |

The best netlist so far is `m150_r8e` (cut8 + round 8, Explore placement): routed WNS -0.332 at 6.538 ns, i.e.
6.870 ns achieved. Strategy (unchanged): place and route at CDIV 8.5, because the tight target gives the best
netlist, then retarget the routed DCP to the highest CDIV step that signs off.

**Flow changes needed before CDIV 8.625:**
- `run_synth_then_impl_y2.tcl:50` rounds `2*CDIV` to an integer, so 8.625 would become 8.5. Change the constraint
  to `-multiply_by 52 -divide_by [expr {int(round(8*CDIV))}]`. That gives 52/69 for 8.625 and is identical
  for 8.5 (52/68 = 13/17) and 9 (52/72 = 13/18).
- The retarget script (`src/out_axku5_m144_rt/retarget.tcl`) takes CDIV as an argument and uses the same 52/(8xCDIV) form.
- Boot images for 150.72 MHz:
  - stage 1: `make CORE_HZ=150724638`. UART_DIV is 164 (57,440 baud, -0.28%). SD init runs at /512 = 294 kHz.
  - FDT: `fdt_clk2.py ... 150724638`, giving timebase 50,241,546.
  - The ROM is unchanged: `ROM_SD_DIV512` is good up to 204 MHz.

## What still fails at 6.538 ns in m150_r8e

There are 699 failing endpoints in 104 groups (`src/out_axku5_m150_r8e/crit/`). The walker-state cone that
headed rounds 6-8 is gone.

| # | Chain | Worst | Endpoints |
|---|---|---|---|
| G1 | D$ LRU RAM -> victim `LineDirty` -> `CacheBusRW[0]` -> `SelBusBeat` -> word select (`WordAdrrMux`) -> `subcachelineread` -> `dcache_rdata` -> lsu_ql load align -> `rob_data_q` | -0.332 | 35 |
| G2 | `sret_priv_settle_q` (I-MMU priv, fo 67) -> I-TLB CAM -> PTE -> `instr_access_fault_if` -> `iafw_dfirst_*` witness CE | -0.321 | 63 |
| G3 | lsu_ql `amo_q`/`txn_q` -> `lsu_txn_busy` (fo 87) -> `dmmu_core_va` select -> D-TLB CAM -> PA -> PMA -> request -> D$ adapter `addr_q`/`wdata_q`/`bmask_q` CE | -0.319 | ~250 |
| G4 | (G3 front) -> PA -> PMP (4x CARRY8) -> `precheck_done_q` / `precheck_clean_q` / `precheck_laf_q` | -0.319 | ~10 |
| G5 | `priv_lvl` -> ROB `head_blocked` / head cause mux -> `scause`/`mcause` select -> delegation -> `tvec` -> `trap_pc` -> `PC_inst` / debug `dpc` | -0.294 | ~100 |
| G6 | ALU op2 mux (fo 82) -> ALU -> `result_exe` -> `bare_addr_exe` -> EXE-stage PMP -> `bare_fault_reg` (new in round 8) | -0.289 | 2 |
| G7 | `SelHPTWQi` -> I-MMU VA select -> I-TLB CAM | -0.202 | 72 |
| - | `pb_uc_q` -0.175, debug FSM -0.11, lsu `txn_q` -0.094 | | |

## Round 9 changes (each behind its own default-off flag)

**Wave 1: exact, zero-cycle and cheap**

1. **`IAFW_Q` (G2).** The `C2_IAF_WITNESS` registers (`iafw_dfirst_*`, CSRs 0xFC1-0xFC4) are observation only.
   They should sample a one-cycle-delayed copy of their inputs (fault terms, PC, error address).
   - The functional instruction-fault path is unchanged.
   - Then check the next G2 endpoints (`ifault_redirect_armed_q`, `if_fault_pending_q`) and cut them in wave 2 if they are close.
2. **`LSU_BUSY_Q` (G3, G4).** Add registered copies of `lsu_txn_busy`, one per consumer, loaded from lsu_ql's next-state logic. This is the `SELHPTW_Q` pattern.
   - They drive the `dmmu_core_va` select and `hptw_vaddr_stable`.
   - SVA: each copy equals `lsu_txn_busy`.
   - Effect: removes the one-hot decode and the fo-87 net from the front of the D-TLB cone.
3. **`BARE_ADDR_ADD` (G6).** Compute `bare_addr_exe` with a dedicated `rdata1_frw_exe + imm_exe` adder, or `rdata1_frw_exe` for atomics, instead of the ALU result.
   - The ALU op2 mux, the ALU op-select and the result mux leave the path.
   - SVA: equals `result_exe` for every non-atomic memop in EXE.
4. **`DC_WORDSEL_SPLIT` (G1).** Give the core read data its own word mux on `PAdr` only (`subcachelineread` copy). The `BeatCount`/`SelBusBeat` mux stays for bus writeback data.
   - Why it is safe: a load consumes `ReadDataWord` only when `SelBusBeat=0`. `SelBusBeat` is high only in bus/writeback phases (buscachefsm.sv:161).
   - SVA: core read-data valid -> `!SelBusBeat`.
   - Cost: one more 4:1 x 64 mux of LUTs.

**Wave 2: if wave 1 leaves G5/G7 as the limit**

5. **`TRAP_DELEG_Q` (G5).** Store "delegated to S" (`priv_lvl < M & medeleg[code]`) in the ROB entry when an exception is stamped. The commit trap then selects `tvec` from that bit instead of head cause -> medeleg -> priv.
   - Validity: priv changes only on traps and xRETs, which flush the ROB. A `medeleg` write must become a refetch barrier: extend `csr_bar_mem` with 0x302/0x303.
   - SVA: the stored bit equals the live delegation at commit.
6. **G7.** If the I-side CAM remains the limit, give the I-TLB CAM the fetch VA only, as `DTLB_VA_CORE` did for the D side. Keep the walker's stable VA for the I-TLB fill key, with an SVA proving the key is unchanged.

**Not pursued:**
- Registering the D-TLB PA / pipelining the PMP. That costs +1 cycle per paged memop, and G4 is shallow once `LSU_BUSY_Q` removes the front.
- Round-7 flags (`ROB_XRET_UNBLK`, `DMMU_TP_SPLIT`). They measured worse in both placements.

## Verification (same as round 8)
- Lint with all flags on and off.
- act / rvtests+dv / dtest2 in parallel, then trapsafe. Output goes to `/home/ali/yocto_ACT/regress_scratch/` (root is only 70 GB).
- New SVAs must never fire.
- `[GUARDCNT] cycles=` must be identical to cut8 + round 8 for every wave-1 flag. Each one is zero-cycle.
- dtest2 wall-clock TIMEOUTs are rerun without the wall limit before they are accepted.

## Builds
- Launch builds together with the regressions. If the regressions catch a bug, kill and relaunch the builds.
- **Wave 1 (4 builds at CDIV 8.5):**
  - base cut8 + round 8, plus all wave-1 flags, with Explore and with ExtraTimingOpt;
  - the same with `DC_WORDSEL_SPLIT` off, to separate the cache-side change.
- Compare against m150_r8e (-0.332) and m150_r8 (-0.551).
- Retarget the best routed DCP to 8.625, else 8.75, else keep 144.44 MHz. Check signoff: WNS >= 0, inter-clock,
  loops and DRC equal to the source build.

## Expected outcome
- Wave 1 removes G1-G4 and G6, i.e. every group worse than -0.29.
- The limit then becomes G5 (-0.294) and G7 (-0.202). With about 0.2 ns of placement noise, the achieved period
  should land around 6.75-6.85 ns. That is enough for CDIV 8.75 (148.57 MHz).
- Reaching 150.72 MHz (6.635 ns) most likely needs wave 2.

## Status (2026-10-13 19:35): wave 1 implemented and verified
- **Flags:** `IAFW_Q`, `LSU_BUSY_Q`, `BARE_ADDR_ADD`, `DC_WORDSEL_SPLIT`, all in the run_synthesis_y2.tcl pass-through list.
  - **Flow:** the constraint is now `-multiply_by 52 -divide_by 8*CDIV` (a first version used 104 = 2x the clock; the first m150_r9* builds were invalid and were relaunched).
  - **Retarget:** `scripts/retarget_cdiv.tcl <dcp> <out> <CDIV>`.
  - **Boot images:** `stage1-151m.bin`, `fw_jump-151m.bin`, `my-soc-151m.dtb` and the `-149m` set.
- **Regressions (r9 = cut8 + round 8 + wave 1, output in `/home/ali/yocto_ACT/regress_scratch`):**
  - act 310/312, rvtests 109, dv 13/13, trapsafe 10/10, and the 8 self-checking dtest2 tests PASS.
  - The 24 dtest2 wall-clock TIMEOUTs (load average 40+) were rerun without the limit. All reach the 2.5 M-cycle budget with 0 assertions, the same as round 8.
  - The new SVAs never fired: `a_busy_q`, `a_bare_addr_add`, `a_dc_wordsel_split`.
  - **Cycle-identical** to round 8 on all 479 common tests.
- **Builds at CDIV 8.5:**

| Build | Configuration | Placement |
|---|---|---|
| `m150_r9e` | wave 1 | Explore |
| `m150_r9` | wave 1 | ExtraTimingOpt |
| `m150_r9ne` | wave 1 without `DC_WORDSEL_SPLIT` | Explore |
| `m150_r9n` | wave 1 without `DC_WORDSEL_SPLIT` | ExtraTimingOpt |


## Round 9 wave 1 results (2026-10-14, valid 52/68 constraint, 6.538 ns)

| Build | ExtraTimingOpt | Explore |
|---|---|---|
| round 8 (reference) | -0.551 | **-0.332** |
| round 9 wave 1 | -0.936 | -0.720 |
| round 9 without `DC_WORDSEL_SPLIT` | -1.023 | -0.734 |

**Wave 1 is worse by about 0.4 ns** in all four builds. The worst path is now lsu_ql `amo_q`/`txn_q` (fo 146-158) -> lsu_ql's own
address output mux (`mem_addr_mem_o = A_LOAD|A_STORE ? amo_ctx.addr : T_BUSY ? ctx_q.addr : 0`, lsu_ql.sv:372-396)
-> `dmmu_core_va` -> D-TLB CAM -> PMP -> `precheck_*_q`.
- `LSU_BUSY_Q` registered the *select* of `dmmu_core_va`, but its busy-side data leg is itself a state-decoded mux.
  With the select flop no longer shared, synthesis no longer folds the two.

**Next fix candidate, `LSU_ADDR_Q`:**
- Add one address register loaded with `mem_addr_mem_i` on `start_plain` or `amo_start`. Both FSMs latch the same input at start, and only one runs at a time.
- Use `dmmu_core_va = busy_q ? busy_addr_q : mem_addr`, so both legs are flops.
- The only difference from today is `A_COMPUTE`/`A_DONE`, where the old leg is 0 and no access is presented. All D-MMU outputs are access-gated there.
- SVA: `(mem_read_mem_o | mem_write_mem_o) |-> busy_addr_q == mem_addr_mem_o`.

**Deploy is unchanged:** 144.44 MHz (`out_axku5_m144_rt`).

## 2026-10-14: closing 150 MHz (autonomous run)

**New levers:**
- **Exact 150.000 MHz.** The core MMCM is dedicated (CLKOUT0 only), so the VCO can also move. `CLKFBOUT_MULT_F` 6.0 with
  `CLKOUT0_DIVIDE_F` 8.0 gives VCO 1200 MHz and a 150.000 MHz core (6.667 ns). Use `scripts/retarget_clk.tcl <dcp> <out> <MULT> <DIV>`.
  - Validated: 6.5/9 reproduces the 144.44 MHz signoff exactly (+0.053).
  - m150_r8e at 150.000 MHz gives WNS -0.205.
  - Boot images: `stage1-150m.bin` (UART_DIV 163), `fw_jump-150m.bin`, `my-soc-150m.dtb` (timebase 50,000,000).
- **Post-route optimisation (`scripts/postroute_opt.tcl`).** On m150_r8e: -0.332 -> -0.286 (AggressiveExplore) -> -0.238
  (AlternateFlowWithRetiming), i.e. 6.776 ns. The standard flow does only one pass. It is now chained onto every build (`auto_po.sh`).
- **`PMP_PA32`.** 32-bit PMP compares. They are exact because every PMA base and mask is below 2^32, so any PA >= 2^32 already
  takes a PMA access fault, which is the same exception. `a_pmp_pa32` checks equality with the full width for PA < 2^32.
- **`ITLB_16` / `DTLB_16`.** 16-entry TLBs: half the CAM fan-out and one less PTE-mux level. This is a capacity trade-off.
- **`LSU_ADDR_Q`.** lsu_ql transaction address as one register, so both legs of the D-MMU VA select are flops.
- **`ROB_XRET_UNBLK` is back in the max stack.** It cuts `head_blocked` from the commit -> trap -> PC/dpc path (-0.294 in r8e).

**Regressions** (output in /home/ali/yocto_ACT/regress_scratch). For every config below: act 310/312, rvtests 109,
dv 13/13, trapsafe 10/10, 8 dtest2 self-checks pass, 0 new-SVA hits. dtest2 wall-clock TIMEOUTs were rerun without the limit
(all reach the 2.5 M-cycle budget).

| Config | Cycles |
|---|---|
| r10b (round 9 + LSU_ADDR_Q) | identical to round 9 |
| rp32 (round 8 + PMP_PA32) | identical to round 8 |
| rt16 (round 8 + TLB16) | +132..+989 on the 4 `c2_mmu_stress` tests only |
| mx (max stack) | the same 4 tests only |

**Builds at CDIV 8.5 (6.538 ns),** each followed automatically by `postroute_opt.tcl`:
- r10a/r10ae: round 8 + LSU_BUSY_Q + LSU_ADDR_Q
- r10b/r10be: round 9 + LSU_ADDR_Q
- r8p/r8s: round 8 with ExtraPostPlacementOpt / AltSpreadLogic_medium placement
- t16e/t16ae: + TLB16
- mx/mxe: max stack

Pick the best post-optimised DCP and retarget to 150.000 MHz (needs <= 6.667 ns achieved), else the highest MULT/DIV that signs off.
