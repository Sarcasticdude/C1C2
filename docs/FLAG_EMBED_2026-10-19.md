# Embedding the 150 MHz flags into the RTL (2026-10-19)

**Branch:** `sdcard-150mhz-flagless`, starting from `sdcard-axi-slave-150mhz` at 5cd59e2. That base is the native-SD, DMA and branch-predictor core at 150 MHz, bitstream `e97e02a8`.

**What changed:** 173 defines are no longer needed. Their enabled behaviour is now the only RTL.

| | Before | After |
|---|---:|---:|
| Defines passed by synthesis | 179 | 5 (board only) |
| Defines passed by the regression | 60 + 124 in `filelist_ver.f` | `C2_SAIL_COUNTER_COMPAT` + 13 testbench switches |

## Method

Each flag got its own commit: one commit for the 101 names that guarded nothing, then one per flag.

1. **RTL edit.** Every conditional chain that tests the flag is resolved with the flag defined:
   - `ifdef FLAG` / `elsif FLAG`: that arm is taken, and later arms are dropped.
   - `ifndef FLAG`: that arm is dropped, and a following `elsif X` becomes `ifdef X`.
   - Other conditions are left alone.
2. **Config edit.** The define is removed from:
   - `src/*.f`;
   - `src/*defines*.txt`;
   - `regress.py` `SHIPPED_DEFINES`;
   - `run_synthesis_y2.tcl` (pass-through lines, default setters, auto-enable blocks, `foreach` lists);
   - `wrap_axku5_m150_d11e.tcl`;
   - the FATAL list in `build_axku5.sh`.

   Every remaining script reference was edited by hand.
3. **Check.** A per-file comparison against 5cd59e2, after `verilator -E` with comments, blank lines and `line directives stripped, in three configs:
   - the regression main simulator: `filelist_ver.f` plus the regression define set;
   - the boot-ROM simulator: `verilator_bootrom.f`;
   - synthesis: the exact read list, include dirs and defines, taken from a Tcl dry run of `wrap_axku5_m150_d11e.tcl` that stubs the Vivado commands and stops at `synth_design`.

   The read_verilog list and the XDC/IP list were also compared. The new tree is never given an embedded flag, so a missed site would show up as a difference.

   Every step was identical. The check was proved to catch a fault by deliberately flipping one site: it reported the difference.
4. `GIVEUP_DETECT` and `BSCAN_UPDATE_FIX` were in every AXKU5 bitstream but never in simulation. For those two steps the simulator text is compared with 5cd59e2 preprocessed with those defines added, so simulation now matches silicon.

## Script and flow changes besides the RTL

- **`run_synthesis_y2.tcl`:**
  - DMA and LiteSDCard sources are always read, and `axku5_sd_native.xdc` is always read.
  - The log carries `C2_BUILTIN: DMA_EN=1 SDCARD_EN=1 SDCARD_NATIVE=1`.
  - The initial `DEFINES` list is empty.
- **`scripts/boot_info.sh`:** recognises the `C2_BUILTIN` line as well as the old `verilog_define` lines.
- **`scripts/regress.py`:**
  - The sdcard and dma suites, and the DMA sdboot case, no longer look for their define.
  - sdboot always runs the 9 native cases.
  - The 2 SPI-mode sdboot cases are gone, because the SPI boot ROM is no longer selectable.
- **`src/soc/core/l2_cache_outport.sv`:** `L2_OUTPORT_WDOG_RETRIES` is an unconditional `define 63`. That is the value every build passed; the old RTL default was 3.
- **`src/soc/core/mmu/mmu.sv`:** an `endif` that shared a line with port connections was split before resolving `DTLB_VA_CORE`.

## What is still a define, deliberately

- **Board selection, synthesis only:** `DDR4_AXKU5`, `USE_FPGA_JTAG`, `CORE_CLK_MMCM`, `CORE_CLK_MMCM_FBBUF_OFF`, `AXKU5_CORE_CDIV`. These pick the board, clocking and JTAG path, not core behaviour.
- **Simulation only:**
  - `C2_SAIL_COUNTER_COMPAT`. It makes `mcycle`/`minstret` count like Sail for ACT and riscv-dv. Building it in would break the silicon counters.
  - The testbench switches in `filelist_ver.f`: `BEHAVIORAL_DDR`, `COSIM_TRACE`, `ROB_ASSERT`, `ROB_STENQ`, `RVFI_RETIRE_FIX`, `SIM_INT_GEN`, `STQ_DUP_ADDR`, `TRACER_CORECLK`, `TRACER_NO_IRQ_INJECT`, `VIVADO_SIM`, `Y2_DUALCLK_TB`, `tracer`.
- **190 optional switches still tested in the RTL.** They are debug probes, ILA taps and alternative experiments, and the 150 MHz design never turns them on. Their `ifdef` arms are dead code for this design and could be deleted as a follow-up.
- **Stale configs.** These no longer build what their names say, because features can no longer be turned off:
  - the other wraps (100 MHz, d8e/SPI, d9/d10, s200);
  - the other `src/*.f` filelists;
  - the legacy `build_c2fix*.sh`, `build_clean*.sh` and `build_bootrom.sh`.

## Steps

| # | Flag | Chains | Files | Commit |
|---:|---|---:|---:|---|
| 0 | the 101 names that guarded nothing | 0 | 0 | b4f7381 |
| 1 | `IRQ_DEST_FIX` | 2 | 1 | 00865b4 |
| 2 | `BARE_ADDR_ADD` | 1 | 1 | 392a1e1 |
| 3 | `CDC_RDATA_SYNC_FIX` | 1 | 1 | 6bd3a67 |
| 4 | `CLS_EV_Q` | 1 | 1 | a51d762 |
| 5 | `DC_IDLE_CAPTURE` | 1 | 1 | 62b31e7 |
| 6 | `DC_SETTLED_FSM` | 1 | 1 | af4ac44 |
| 7 | `DFAULT_DEFER_EPC` | 1 | 1 | 1d1cd7a |
| 8 | `GIVEUP_STICKY_ONLY` | 1 | 1 | c7243b2 |
| 9 | `HPTW_WALKPC_Q` | 1 | 1 | 24df6df |
| 10 | `INTB_SFENCE_Q` | 1 | 1 | ee0d917 |
| 11 | `IRQ_PEND_3WAY` | 1 | 1 | ce1933f |
| 12 | `MMIO_HPTW_WDOG` | 1 | 1 | 4a620fb |
| 13 | `RST_BYP_NOCLR` | 1 | 1 | 088c7ea |
| 14 | `WANDER_ILA_OFF` | 1 | 1 | 50e7ec0 |
| 15 | `DBG_QUIET_Q` | 2 | 2 | 6fa41dc |
| 16 | `DPORT_STALL_NOACK` | 2 | 1 | f1c0322 |
| 17 | `LSUDQ_WDATA_Q` | 2 | 1 | 9fe7988 |
| 18 | `LSULQ_PA_SERVE` | 2 | 1 | 347411c |
| 19 | `PMP_PA32` | 2 | 1 | 58c85bf |
| 20 | `PMU_EV_Q` | 2 | 1 | 101f143 |
| 21 | `ROB_ALLOC_FREE` | 2 | 1 | 545d132 |
| 22 | `WB_SEL_WIDTH_FIX` | 2 | 2 | d8b55df |
| 23 | `CSR_ILL_NOSTALL` | 3 | 2 | 25ca894 |
| 24 | `DBG_CSR_ILL_PIPE` | 3 | 2 | 405a999 |
| 25 | `ITLB_VA_NOPRIV` | 3 | 1 | 024e278 |
| 26 | `PRECHK_1CLEAN` | 2 | 1 | c335e71 |
| 27 | `PRECHK_HOLD_Q` | 3 | 1 | 1b1fb73 |
| 28 | `RST_BYP_EXE` | 3 | 2 | 60bb249 |
| 29 | `AXI_BURST_DFILL` | 4 | 1 | c81b208 |
| 30 | `AXI_BURST_IFILL` | 4 | 1 | 5e9dba6 |
| 31 | `DCACHE_PADR_Q` | 4 | 2 | 59398b7 |
| 32 | `DIV_PIPE` | 4 | 1 | 812c406 |
| 33 | `FENCEI_L1_DRAIN` | 4 | 2 | a1ce49f |
| 34 | `HPTW_OWN_Q` | 4 | 2 | 66c8217 |
| 35 | `TRAP_DMMU_CUT` | 4 | 1 | 3b4c9c6 |
| 36 | `TRAP_PC_PRE` | 4 | 2 | 6f1e18a |
| 37 | `TRAP_VEC_SPLIT` | 4 | 2 | 3e54f25 |
| 38 | `BP_PREDECODE_Q` | 5 | 1 | 0f508c3 |
| 39 | `DMMU_VA_REG` | 5 | 1 | 538d0bc |
| 40 | `ITLB_Q` | 5 | 2 | 206504e |
| 41 | `LSUDQ_BUSY_Q` | 5 | 2 | c6059e0 |
| 42 | `ROB_CLR_CTRL` | 5 | 1 | 5a40a52 |
| 43 | `DC_RD_HITWAY` | 6 | 2 | 60ae14a |
| 44 | `DC_WORDSEL_SPLIT` | 6 | 2 | edbc232 |
| 45 | `DFAULT_Q` | 5 | 1 | 47b7a5e |
| 46 | `LSUDQ` | 5 | 1 | a1a8e10 |
| 47 | `LSUDQ_HEAD_Q` | 6 | 2 | 2f0a897 |
| 48 | `DPRECHECK_FIX` | 7 | 1 | a968637 |
| 49 | `LSU_QL_TRAPSAFE` | 7 | 1 | 6f14efc |
| 50 | `SELHPTW_Q` | 7 | 2 | b81d312 |
| 51 | `AXI_BURST_DWB` | 10 | 2 | 654d71c |
| 52 | `DSTALL_NO_DTLB` | 10 | 2 | 58c02e1 |
| 53 | `BP_BTB` | 11 | 2 | 3ae1b21 |
| 54 | `LSULQ` | 12 | 1 | 2a0fac9 |
| 55 | `BARE_PMP_EXE` | 13 | 4 | ba21f88 |
| 56 | `BP_BHT` | 12 | 2 | a75ae3a |
| 57 | `BP_JAL` | 13 | 1 | 44bd72a |
| 58 | `LSULQ_SV39` | 12 | 3 | 3c57309 |
| 59 | `BP_RAS` | 16 | 3 | af81d9a |
| 60 | `BP_PLUMB` | 19 | 7 | 22a5013 |
| 61 | `LSUDQ_CQ` | 23 | 2 | 2fd99ce |
| 62 | `DTLB_VA_CORE` | 6 | 2 | 6b857cc |
| 63 | `L2_OUTPORT_WDOG_RETRIES` | 1 | 1 | 2e9c7d4 |
| 64 | `DBG_AXI_MEM` | 4 | 2 | f66d9d5 |
| 65 | `USE_MIG_DDR2` | 2 | 1 | 181d4bb |
| 66 | `Y2_DUAL_CLOCK` | 2 | 2 | d1a3874 |
| 67 | `DMA_EN` | 12 | 4 | 0995fd8 |
| 68 | `SDCARD_EN` | 9 | 4 | 1c66258 |
| 69 | `SDCARD_NATIVE` | 9 | 3 | 95f603e |
| 70 | `ROM_SD_DIV512` | 0 | 0 | ee6f84d |
| 71 | `GIVEUP_DETECT` (also simulated now) | 10 | 3 | 953fa6b |
| 72 | `BSCAN_UPDATE_FIX` (also simulated now) | 3 | 1 | 56c276b |

The 101 names that guarded nothing: `AMO_RMW_STALE_FIX`, `AMO_TRAP_KILL`, `ATOMIC_ACCESS_TYPE`, `ATOMIC_MISALIGN_AF`, `AXI_WAIT_NO_FORCE`, `BRAMCOLFIX`, `C2_BUSERR_ADDR`, `C2_BUSERR_DRAMONLY`, `C2_BUSERR_PCQUAL`, `C2_BUSERR_QUAL`, `C2_IAF_WITNESS`, `CLINT_WB64`, `COUNTEREN_TM`, `CSR_NONEXIST_READ_TRAP`, `CVW_ICACHE`, `DCACHE_B2B_STALL`, `DCACHE_WB2B_STALL`, `DFAULT_ATTRIB_FIX`, `DFAULT_PRECISE`, `DFAULT_PRECISE2`, `DPRECHECK_AF_LATCH`, `EPC_INT_NEXT`, `FENCEI_DCACHE_DRAIN`, `FENCEI_ICACHE_INVAL`, `FENCEI_ICACHE_POSTDRAIN`, `GIVEUP_FAULT_ALLPATHS`, `HALTREQ_FORCE`, `HPTWFIX`, `HPTW_FSMEDGE_FIX`, `HPTW_NATIVE_ACK`, `HPTW_NATIVE_INTACK`, `HPTW_STALE_ACK_FIX`, `HPTW_STORE_ORDER_FIX`, `HPTW_UC_SETTLE`, `ICACHE_B2B_STALL`, `ICLDRET_ACKLATCH`, `ICWAIT_REDIRECT_FIX`, `IDX_FIX`, `IFAULT_DELIVER_FIX`, `IFAULT_HOLD_REDIRECT_CLR`, `IMMU_MMODE_LIVE_PC`, `IMMU_PMP_TLBMISS_Q`, `INST_AF_ENABLE`, `INT_BOUNDARY_GATE`, `IWALK_EXACT`, `L2ACK_WDOG`, `L2_GIVEUP_FAULT`, `L2_OUTPORT_WDOG`, `L2_POISON_NOINSTALL`, `L2_RDSEL_TXNALIGN`, `L2RD_SETTLE_ROWHOLD`, `L2RD_SETTLE_STALL`, `L2RD_SETTLE_STALL2`, `L2RD_SWAP_DEFER`, `L2WR_GIVEUP`, `LDALIGN_HIWORD_FIX`, `LDALIGN_LATCH`, `LDORPHAN_ROBID_SCOPE`, `LDRET_ACKLATCH`, `LSU_QUEUELESS`, `MEDELEG_18_19`, `MENVCFG_FIOM`, `MSTATUS_WARL`, `PMPADDR_WARL_54`, `PMP_BARE_DATA_CHECK`, `PMP_DATA_FAULT_ENFORCE`, `PMP_LOCK_RULES`, `PTW_AF_ACCESS_TYPE`, `RDBLK_WPEND_TO`, `ROB_NO_RETIRE_EXC`, `ROB_STALE_EXC_FIX`, `RVC_RESERVED_TRAP`, `SATP_WRITE_REFETCH`, `SBEAT_FILL`, `SBEAT_LINECLR`, `SBEAT_RDWDOG`, `SBEAT_WRITE`, `SENVCFG_CSR`, `SFENCE_DRAIN_FIX`, `SPANFIX`, `SRET_MPRV_CLR`, `SRET_PRIV_FETCH`, `STDATFWFIX`, `STFWD_HIWORD_FIX`, `STFWD_LD_SETTLE`, `STFWD_STALL`, `STORE_FAULT_CANCEL`, `SYS_TW_TVM_TRAP`, `TVM_SATP_READ_TRAP`, `UC_BSKID`, `UC_FLUSH_AXI_SAFE`, `UC_FLUSH_COMMITSTORE_FIX`, `UC_RSKID`, `UC_WADDR_8B_FIX`, `WFI_U_ILLEGAL`, `WFI_WAIT`, `XRET_INT_POSTSTATE`, `XRET_PRIV_ILLEGAL`, `XRET_STALL_HOLD`, `ZERO_INST_ILLEGAL`, `ZICNTR_M`.

After the table: `EXE_ID_FWD` was cherry-picked from `exe-id-bypass` aa07141 as ffa70b6, with the RTL
hunks byte-identical. It was then built in by e24ca51, checked against ffa70b6 preprocessed with
`+define+EXE_ID_FWD=1`; without it, 3 files differ, so the check was live. This changes the design on
purpose: CoreMark -6.6% and Dhrystone -7.1% cycles at 100 MHz in simulation.

## Regression

The flag-free design without `EXE_ID_FWD` was run at commit 2ccfc62, output in
`regress_scratch/flagless`. It used the same suites and split as the m150d11 run of 5cd59e2's design,
output in `regress_scratch/m150bp/m150d11_*`.

| Suite | m150d11 (60 defines) | Flag-free (no design defines) |
|---|---|---|
| act | 310 PASS, 2 XFAIL | 310 PASS, 2 XFAIL |
| rvtests | 109 PASS, 5 XFAIL | 109 PASS, 5 XFAIL |
| dv | 13 PASS | 13 PASS |
| dtest2 | 9 PASS, 61 NOCHECK | 9 PASS, 61 NOCHECK |
| lsuq | 18 PASS | 18 PASS |
| dma | 1 PASS | 1 PASS |
| sdcard | 3 PASS | 3 PASS |
| bootrom + sdboot (9 native) + dhrystone | 11 PASS | 11 PASS |
| trapsafe | 10 PASS | 10 PASS |

The two runs agree test by test:
- All 552 tests have the same status.
- 550 tests have identical end-of-run counters: the `[GUARDCNT] cycles=` count, the branch-predictor
  counters and the LSUDQ_CQ counts. The other 2 print no counter.
- Assertion hits are the same per test: 4 tests, the baseline hits.

The design is cycle-for-cycle the m150d11 design.

### With EXE_ID_FWD (commit 37ca7b0, `regress_scratch/flagless_fwd`)

- **Status:** every suite gives the same result as above. All 552 tests have the same status.
- **Cycles:** 545 tests changed their cycle count, as intended. Summed over every test that prints
  `[GUARDCNT]`, the total is −0.88%. Most of these tests are dominated by traps, MMU and memory rather
  than dependent ALU code. The CPI gain on benchmarks still has to be measured on the board.
- **Assertions:** the same three fire as in the baseline: `a_exc_entry_unsafe` 1, `unnamedblk7` 24 and
  `fml_completion_never_dropped`. The last one moves with interrupt timing: 6 hits before, 5 now.
  `t1b_timer` went from 4 to 5 hits and `l6_irqlive` from 2 to 0.

## flagless-m2c: the 2-cycle D-MMU, PMP_PREDECODE and the load-hit fixes (2026-10-20)

Branch `flagless-m2c`, on top of this one.

**What was added.** Six flags, all built in:
- from `mmu-2cycle`: `DMMU_2CYCLE` (e4183cc) and `DMA_REMAIN_Q` (50601df);
- from `nexysvideo-d11` 053b072 + fa8a26a: `PMP_PREDECODE`. `PMP_SPLIT` is left out: its main block exists
  only on the Nexys branch and collides with `DMMU_2CYCLE` in mmu.sv;
- from `load-hit-fast` 6c1c512: `LD_ROB_BYP` and `LQ_PUSH_ISSUE`;
- `EXE_ID_FWD`, already built in above.

**How it was checked.** The flagged integration `m2c-int-flagged` (d3's 7bf184c + the picks) is the
reference. At every step, this branch's `verilator -E` text equals that reference preprocessed with its
full define set (66 + `GIVEUP_DETECT`, `BSCAN_UPDATE_FIX`), for the main sim, the boot-ROM sim and
synthesis (`wrap_axku5_m2cint_a.tcl`).

**Bug found.** `LQ_PUSH_ISSUE` was written on the 100 MHz base. Combined with the 150 MHz cuts
`LSUDQ_BUSY_Q` / `LSUDQ_HEAD_Q`:
- `a_busy_q` and `a_req_addr_q` fired about 360k times;
- 39 rvtests, 11 dv tests, every trapsafe test and some lsuq tests failed.

The cause: `push_iss` sets `iss_q`, but neither registered prediction included it.

**Fix** (m2c-int-flagged 1abe0e7, ported here as 4cd6c56):
- `iss_busy_n` now includes `push_iss`;
- `req_addr_q` loads `push_pa` on a push-issue.

**Regression** (`regress_scratch/flagless_m2c`): 552 tests, the same results as `flagless_fwd`.

| Suite | Result |
|---|---|
| act | 310/312 |
| rvtests | 109 |
| dv | 13/13 |
| dtest2 | 9 PASS |
| lsuq | 18/18 |
| dma | 1/1 |
| sdcard | 3/3 |
| boot | 11 |
| trapsafe | 10/10 |

- **Assertions:** only the baseline types fire: `fml_completion_never_dropped` 8 and `unnamedblk7` 24.
- **Cycles,** summed over the 550 tests that print a count, compared with the flag-free design:
  - −1.30% with all six flags (−0.88% with `EXE_ID_FWD` alone);
  - `c2_mmu_stress` +2.6% (the 2-cycle D-MMU);
  - `l13_cq_burst` −5.7% (the load-hit fixes).
