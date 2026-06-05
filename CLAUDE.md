# CLAUDE.md

Guidance for Claude Code working in this repo.

## Project Overview

Concordia-2: RISC-V RV64IMAC pipelined core with OOO execution — ROB, queue-based LSU, MMU+TLBs, L2 cache, SoC with peripherals on Wishbone/AXI. 5-stage pipeline (IF → ID → EXE → MEM → WB) with OOO complete, in-order commit.

## Onboard-JTAG bring-up (active 2026-06-04)

The onboard FT2232H BSCANE2 path is being brought up on real hardware (Nexys
A7-100T). Status: Xilinx TAP + DTMCS read correctly, but the **Debug Module never
activates (`dmcontrol=0x0`)**. Root cause re-scoped from "DMI decode" to
**clock/reset/MIG-calibration** — `dm.sv`/`debug_top` is reset by `~core_reset_n`,
and `core_reset_n` is the 4-stage sync of `init_calib_complete` gated by
`mmcm_locked` (`src/soc_top_synth_wrapper.sv:133-139`; DM at
`src/soc/soc_top.sv:1700-1736`). If MIG/clock bring-up doesn't complete, the DM is
held in reset. **Read `../ONBOARD_JTAG_BRINGUP_PLAN.md` (in the parent bring-up
kit) before touching `bscan_tap.sv` / the debug reset.** It mandates sim-first
verification (Verilator for logic + root-cause reproduction by forcing
`init_calib_complete`/`mmcm_locked` low; local Vivado xsim for BSCANE2) and a full
core+peripheral sim gate before any bitstream. The bring-up PC has **no VCS** — the
one VCS-only task (does the real MIG calibrate against `ddr2_model.v`) is a
conditional server-session handoff (`../VCS_TASKS_FOR_SERVER.md`), only needed if
the on-HW probe shows calibration failing. Candidate fix
3-A: decouple the DM reset from `init_calib_complete` (spec wants the DM in an
always-on domain). Respect Issue #32 — change only the DM's reset, not the core's.

## Current Status (2026-05-14)

- **Active workstream:** Y2 dual-clock architecture on the `imac_cdc` worktree. Y2 is implemented, verified, AND production-cleaned (Y2 Cleanup Phase 2+3 done 2026-05-14) — Verilator 70/70 PASS @ ITER=10, Vivado post-route WNS = **+0.042 ns**, WHS = **+0.024 ns**, WPWS = **+0.206 ns** (was −4.736 ns before the IDELAYCTRL refclk fix). core_clk = 27.083 MHz (ui_clk/3 via Johnson divider + BUFG); mig_clk = 81.25 MHz natural ui_clk; `axi_cdc` bridges the AXI RAM-slave port between domains; a wrapper-side PLLE2 (×10 ÷5, VCO=1000 MHz) generates 200 MHz `clk_ref_i` for the MIG IDELAYCTRL. The Y2-off path is `\`ifdef Y2_DUAL_CLOCK\`` gated, byte-identical to the pre-Y2 baseline.
- **Y2 documents — read BEFORE doing anything Y2-related:**
  - `Y2_PLAN.md` — original Y2 architecture design + decision log (clock topology, CDC choice, CLINT prescaler change, reset distribution).
  - `Y2_CLEANUP_PLAN.md` — outstanding cleanup work (DTB rebuild, MIG IDELAYCTRL refclk fix, CFGBVS XDC, JTAG CLOCK_DEDICATED_ROUTE) + worktree state caveats. Resume here for the cleanup-to-production-clean pass.
- **Working tree on `imac_cdc` is NOT at HEAD (4270e46).** It was reset to `97e0e67` + re-applied Y2 edits because bisect identified commit `cf77146` (ROB_DEPTH 32→16) as the breaker of the Verilator regression. The FPGA cuts after 97e0e67 are intentionally absent — Y2 lets the core run slow (~27 MHz) where the original RTL closes timing easily. See `Y2_CLEANUP_PLAN.md` "Context" section.
- **Stable single-clock baseline:** `imac_virt_exc` (70/70 PASS).
- **Pre-Y2 workstream (now suspended):** 50 MHz FPGA timing closure on Nexys A7-100T (XC7A100T-CSG324-1). Post-route WNS @ 50 MHz target = **−6.162 ns** after 13 runs of RTL cuts + tool tweaks. 50 MHz is inside MIG's natural ui_clk range [42.9, 85.7] MHz so no MIG fight. Y2 supersedes this — we no longer fight the 50 MHz target.
- **20 MHz retarget — STA-only, NOT HW-FUNCTIONAL.** MIG MMCM VCO floor blocks it. See Common Issue #30. Bitstream on disk programs but core stays in reset.
- **MIG IP regenerated** against stock Vivado `nexys-a7-100t` board preset (Common Issue #29). DDR2 pins now correct.
- **Yocto Phase 1+2 done** (commit `eece5fc` and earlier): SATP WARL clamp, PLIC S-mode, ACLINT CLINT decode, mtime ÷5 prescaler, mip[5] OR-in. Plan E (SATP/CLINT/PLIC unit tests) + Plan F A1–A6 (mideleg/timer, HADE, MSIP IPI, PLIC inject, mret→S walk) all PASS on 2026-05-08 simv.
- **C1 boot smoke** with `+define+MAX_MEM_ASSOC + +boot_image_dir`: OpenSBI fw_jump first ~14 instr correct (mv s0/a0, AMO hartid spinlock). MIG protocol overhead caps sim at ~3.5 cyc/sec — Plan F C2 (behavioral AXI memory, `+define+BEHAVIORAL_DDR`) is the unblock.

riscv-dv `TEST_LIST`: `riscv_arithmetic_basic_test`, `riscv_jump_stress_test`, `riscv_loop_test`, `riscv_rand_jump_test`, `riscv_mmu_stress_test`, `riscv_amo_test`, `riscv_ebreak_test` — all PASS @ ITER=10 (70/70).

---

## What NOT to do (DO NOT REGRESS list)

Each item is load-bearing — reverting will reintroduce a bug fixed in this session or prior.

- Do NOT add Sv48/sv57 to SATP WARL legal set without extending HPTW/TLB/vm64check/params.
- Do NOT revert load_unit's CAM + `last_pop_*` scheme back to `last_enq_rob_id` register (Common Issue #13).
- Do NOT enable ASID-selective TLB flush (Issue 7 deferred).
- Do NOT re-merge `m_external_irq`/`s_external_irq` ports; do NOT restore the `mideleg[11]`-based external-IRQ demux.
- Do NOT change CLINT's ACLINT params back to legacy `0x20000Cxx`.
- Do NOT regress ECALL trap-wait drain at `tb_mig_top.sv:907-933` (Common Issue #14).
- Do NOT "fix" `div_unit.sv` `start_ff` carry-over with a clear-on-`ready_o` — original logic correct.
- Do NOT revert `wb_intercon.sv:202-214` comment block to pre-Phase-2 layout.
- Do NOT "fix" Issues 4/7 from `~/RTL_CHANGES_REQUIRED.md` — premise wrong (no L4_ADR; TLB CAM already has ASID).
- Do NOT revert AXI MMIO routing — `axi_intercon.sv` `en_default_mst_port_i=3'b111`, `default_mst_port_i='0`, and the IO-port tie-off block in `.vh` must stay removed (Common Issue #16).
- Do NOT revert `uc_done_q` to simple 2-branch clear (Common Issue #17).
- Do NOT revert `load_unit.sv`'s selective flush block (Common Issue #18).
- Do NOT revert `csr_file.sv:450` to `mip_reg[5] = irq_s_timer_ff` only — keep `|| mip_STIP` OR-in (Common Issue #19).
- Do NOT remove `tb_mig_top.sv` boot plusargs (`+boot_image_dir`, `+sim_timeout`) — they're additive, no-op when absent.
- Do NOT shrink AXI `AddrMap` RAM-rule below `0x88000000` (Common Issue #20).
- Do NOT change `csr_file.sv` `ADDR_MENVCFG` from `12'h30A` (Common Issue #21).
- Do NOT drop `+define+MAX_MEM_ASSOC` for boot runs (37 MB kernel); do NOT require it for riscv-dv regression.
- Do NOT shrink `axi_mem_slave_inst.MEM_BYTES` below 256KB (Common Issue #22).
- Do NOT remove `mstatus[35:32]` SXL/UXL OR-in at `csr_file.sv:940` (Common Issue #23).
- Do NOT re-gate `l2_cache.sv` `mem_out_*` ports behind `USE_MIG_DDR2`.
- Do NOT enable pyflow Verilator regression without `timeout 60` on Spike (Common Issue #24).
- Do NOT delete `rvgen-patches/` — `setup.sh` produces non-functional rvgen without it (Common Issue #25).
- Do NOT pass `+define+BEHAVIORAL_DDR` to FPGA synthesis (Common Issue #26).
- Do NOT remove or default-out the `axi_behavioral_mem` `EXPECTED_CLK_PERIOD_PS` check (Common Issue #31) — it's the only Verilator-side guard against TB-clock misconfig, which already cost one VCS-vs-Verilator triage cycle.
- Do NOT revert CLINT mtime prescaler in `clint_wb.sv:41-49` from ÷2 to ÷5 unless retargeting to 50 MHz; keep prescaler matched to active script's core clock (Common Issue #28).
- Do NOT remove `set_property SEVERITY {Warning} [get_drc_checks PDRC-34]` or `set_clock_groups -asynchronous {tck_clk_pin} {clk_pll_i}` from the 20 MHz impl scripts (Common Issue #28).
- Do NOT use `regen_mig_100t.tcl` — use `regen_mig_a7_100t_board.tcl` (Common Issue #29).
- Do NOT revert `mig.prj` to `<SystemClock>Differential</SystemClock>` or `<ReferenceClock>Differential</ReferenceClock>` — Nexys A7-100T is single-ended only.
- Do NOT revert `mig.prj` `<UIExtraClocks>` from `0` to `1` (Common Issue #30).
- Do NOT try to push `pll_clk3_out` below ~43 MHz on this MIG (Common Issue #30).
- Do NOT delete `src/soc/mig_7series_0.custom_pinout.bak/` until 50 MHz/Y2 stable.

---

## Debug History — One-line lessons

- **Store-commit deadlock — RESOLVED.** Split `lsu_rob_id_o` (load completion) from `lsu_st_rob_id_o` (comp_q head). Never merge. Plus ghost-store gate, age-ordered forwarding, `already_in_comp_q` check, `STORE_QUEUE_DEPTH=8`, `rob_n` propagation, `rob_head_is_store_o`. In `rob.sv`, `commit_store` NOT gated by `~lsu_rob_stall`; advance signal is. Store path gated by `!comm_full` in `store_unit.sv`.
- **I-Cache deadlock after ROB_FLUSH — MISDIAGNOSIS.** Sim-timeout artifact. Defensive AMO-FSM flush guard in `lsu_controller.sv` was kept anyway (reset amo_state + clear progress flops on flush rising edge when `!amo_at_head_i && amo_state != IDLE`).
- **load_unit duplicate tracking — RESOLVED 2026-05-06.** See Common Issue #13.
- **ECALL premature-exit — RESOLVED 2026-05-07.** See Common Issue #14.
- **AXI crossbar MMIO unreachable — RESOLVED 2026-05-07.** See Common Issue #16.
- **LSU `uc_done_q` back-to-back deadlock — RESOLVED 2026-05-07.** See Common Issue #17.
- **`mip[5]` STIP software-write was dead — RESOLVED 2026-05-07.** See Common Issue #19.
- **load_unit asymmetric flush handling — RESOLVED 2026-05-07.** See Common Issue #18.
- **STALE_*_BLOCKED width-promotion — FIXED in `dcc2505`.** See Common Issue #15.
- **Verilator regression brought up — RESOLVED 2026-05-07 (branch `verilator_fix`).** Three independent bugs: l2_cache `mem_out_*` gating, `axi_mem_slave_inst` 64KB→256KB, `mstatus[35:32]` SXL/UXL OR-in. See Common Issues #22, #23, plus `verilator.f` axi2wb_bridge files added.
- **Synthesis (Nexys A7-100T):** ROB_DEPTH 64→32; LSU queues 4 default; `ZIHPM_SUPPORTED=0`, `COUNTERS=12'd4`; crypto/PQC disabled (but `crypto_bitmanip_lib.sv` kept for ALU); PMP_ENTRIES=16. See `synthesis_100t.md` + Common Issue #28 trail.

---

## FPGA 50 MHz Timing Closure — `fpga_test` workstream

**Goal:** close 50 MHz core clock on Nexys A7-100T. MIG DDR2 + AXI64 + ID=6 + ROUND_ROBIN.

### Scripts at repo root
- `run_synthesis.tcl` — non-project synth (Vivado 2018.2, MIG 4.1). `CORE_PERIOD_NS=20.000` (20 ns = 50 MHz).
- `regen_mig_a7_100t_board.tcl` — MIG regen from stock board preset (current canonical script; supersedes `regen_mig_100t.tcl`).
- `run_impl_50mhz.tcl` — opens synth dcp, applies 50 MHz override, runs opt → place → phys_opt → route. 50 MHz override is `create_generated_clock -multiply_by 2 -divide_by 13` on `pll_clk3_out` from `sys_clk_p`. `opt_design -directive RuntimeOptimized` (Default hangs in Pwropt).
- `run_synth_then_impl_50mhz.tcl` — full flow in one Vivado call.
- `run_impl_20mhz.tcl` / `run_synth_then_impl_20mhz.tcl` — 20 MHz scripts (PDRC-34 + JTAG async clock-groups already wired).
- `retime_50mhz.tcl` — STA-only override on existing dcp (no impl).

### Diagnostic helpers in `tcl_scripts/`
`probe_clocks/ddr2_banks/phaser/post_opt/post_xdc/sites.tcl` — open synth dcp + introspect. Use when placer errors with "is not a valid site name" or similar.

### Critical path (post-route, 50 MHz target, run-3 baseline)
45 logic levels, 38.2 ns delay (6.7 ns logic + 31.5 ns route — 84% routing). Chain crosses 5 module boundaries in one cycle: `load_unit` → `lsu_controller` → `hptw` → `dmmu/tlb` → `rob_entries[i].pc.CE` (wrong-path-flush enable in `rob.sv:249`, driven by `(pc_sel_mem | sfencevmaM | fenceiM | exception_mem | trap_mret_mem | trap_sret_mem) && !trap_flush_prev`). Structural bottleneck: MMU/TLB exception encode → ROB writes whole entry on flush. The 20 MHz routed timing-worst-setup report shows the same chain (source = `ld_q_reg[1][addr][1]`, dest = `rob_entries_reg[9][pc][46]/CE`).

### Result trajectory @ 50 MHz target

| Run | Synth dir | LSU depth | PMP | RTL cuts | Post-route WNS | LUT util | Total flow |
|---|---|---|---|---|---|---|---|
| baseline | AreaOpt_high | 4/8 | 64 | — | placer failed | 89.7% | n/a |
| (2) | AreaOpt_high | 4/4 | 64 | — | −33.457 ns | 81.5% | 232 min |
| (3) | default+retiming | 4/4 | 16 | — | −18.579 ns | 73.1% | 41 min |
| (4) | default+retiming | 4/4 | 16 | **Plan A (LSU→HPTW)** | **−14.541 ns** | TBD | **100 min** |

Applied: `STORE_QUEUE_DEPTH=4` (`lsu.sv:6`), `PMP_ENTRIES=64→16` (`config.vh:139` + `csr_file.sv` array bound edits — `pmpaddr_read_view`, `pmpaddr_reg`, `PMPnCFG` all `[0:15]`; loop bounds `<64→<16`, `<63→<15`; `pmpcfg_reg`/`pmpcfg_wr_mask` kept `[0:7]`; `pmpaddr_n` gated `<16` with explicit `[3:0]` slice), synth directive `default -retiming` (run_synthesis.tcl:393-403), **Plan A pipeline cut at LSU→HPTW interface** (data_path.sv lines ~1370-1500).

### Plan A — LSU→HPTW pipeline cut (applied 2026-05-11)

Registers `core_mem_read`, `core_mem_write`, `mem_addr_mem_virt` in `data_path.sv` before they enter HPTW. External bypass mux (`hptw_muxed_rw`, `hptw_muxed_addr` driven by `sel_hptw ? hptw_internal : combinational_lsu`) keeps DMMU/cache zero-latency on the common case (HPTW idle / TLB hit). Net CPI impact: ~zero for normal loads/stores; +1 cycle on TLB-miss walk setup (negligible vs the multi-cycle walk).

Verification: rvgen Verilator regression 70/70 ITER=10 PASS. Post-route WNS gain: +4.038 ns vs pre-cut baseline.

**Plan C (second cut, attempted but reverted):** registering MEM-stage flush signals (`pc_sel_mem`, `exception_mem`, `trap_mret_mem`, `trap_sret_mem`, `sfencevmaM`, `fenceiM`, `rob_id_mem`, `next_pc_mem`, `e_code_mem`, `mtval`) at the ROB+RST boundary. **DOES NOT WORK as-is** — delaying exception by 1 cycle lets wrong-path instructions advance one more pipeline stage, hitting cache/uncached MMIO with side effects (riscv_ebreak_test 10/10 UNKNOWN with traces showing different opcodes at the same PC). Reverted. For a safe Plan C, must ALSO add `exception_mem` (unregistered) to `atomic_unit_stall` so the pipeline stalls immediately when an exception is detected, even before the registered ROB exception bit propagates.

### Architectural fix plan — closing the residual −14.5 ns gap

Post-Plan-A critical path (40 LUTs, 34 ns, 81% routing):
- **Source:** `load_unit/head_ptr_reg[1]_rep/Q` (fanout 108, replicated)
- **Destination:** `hptw/PTEReg/q_reg[28]/CE` (HPTW PTE register write enable)
- **Path:** head_ptr → `ld_funct3_o`/`head_ld_bsel` → `st_fwd_hit` → `lsu_controller` stall → `hptw_vaddr_stable` input cone → HPTW `WalkerStateReg` cone → DMMU TLB CAM/RAM → CSR_file PMP CARRY4 chain (~6 stages) → pmpchecker `Match`/`FirstMatch` → back into HPTW `WalkerStateReg` (computing `NextWalkerState`) → `PTEReg` CE.

Two-cut prescription for closing 50 MHz:

**Cut B1 (the next big one): Register DMMU's `mem_addr_mem` + `is_dcacheable` outputs.** Adds 1 pipeline stage between DMMU/TLB and the cache. Breaks the TLB → PMP → HPTW back-edge that dominates the residual chain. Expected gain: ~10–15 ns of WNS. CPI cost: +1 cycle per load/store (cache lookup starts 1 cycle after DMMU finishes).

**Cut B2 (refinement, if B1 isn't enough): Plan C with `exception_mem`-to-`atomic_unit_stall` correction.** Register MEM-stage flush/trap signals at ROB+RST boundary, AND OR `exception_mem` into `atomic_unit_stall` so the pipeline holds for the trap-delay cycle.

Re-verify with Verilator full regression after each cut (`riscv_mmu_stress_test` highest risk for B1; `riscv_ebreak_test`/`riscv_amo_test` highest risk for B2).

DO NOT: register ROB-internal signals; register EXE→MEM forwarding paths; restructure HPTW FSM topology; re-pipeline `load_unit/head_ptr` register; revert Plan A's external bypass mux (the bypass is what keeps Plan A performance-neutral).

---

## Build and Simulation

**Preferred RTL verification flow = Verilator + BEHAVIORAL_DDR.** It builds in ~20s, runs ~3 orders of magnitude faster than VCS-on-real-MIG (~3.5 cyc/sec for the latter — see CLAUDE.md Issue #27 calibration note), and is the canonical correctness check (70/70 PASS @ ITER=10). Reach for VCS only when you specifically need: real-MIG DDR2 protocol exercise, post-synth/post-route sim, JTAG/OpenOCD, or a feature Verilator doesn't support. The behavioral model now mirrors the MIG's PHASER_REF clock-frequency check (Issue #31), so the previous "Verilator passes / VCS fails on TB-clock misconfig" class of asymmetry is closed.

### Verilator (primary)
```bash
cd src && make -f verilator.mk           # build + run
make -f verilator.mk build_verilator_sim
make -f verilator.mk run
```

70/70 PASS @ ITER=10. Default generator path is rvgen (one-time setup `bash rvgen-patches/setup.sh`), ~52s end-to-end:
```bash
bash rvgen-patches/setup.sh
cd src && make -f verilator.mk build_verilator_sim
cd ../riscv-dv && make all VERILATOR=1 ITER=10 OUT_DIR=$(pwd)/out_$(date +%F)
```

Fallback path = VCS-staged `.S` files (~90s) — stage `.S` from a VCS regression then run from `compile_tests` onward.

Pyflow path (`VERILATOR=1 RVGEN=0`) kept for reference but NOT recommended (Common Issue #24).

Tooling: `~/local/bin/verilator` (5.028), `/opt/riscv/bin/spike`, `/opt/riscv/bin/riscv64-unknown-linux-gnu-gcc`, `riscv-dv/.venv` (pyvsc/pandas/bitstring), `rvgen/.venv` (Py 3.11 via `uv`).

### VCS (boot smoke / post-synth / JTAG)
```bash
cd src && make            # build + run
make simv                 # build only
make run_simv             # run existing simv
make simv_synth           # post-synthesis sim
make simv_fast            # behavioral DDR (Plan F C2)
make kill                 # kill running sims
```

### riscv-dv full regression
```bash
cd riscv-dv
make all                                  # dv_gen → build_simv → sim → trace → compare → summarize
make all CUSTOM=1 ASM_TEST=path/to/test.S
make resim                                # rebuild simv + re-run existing tests
```
Config: `TEST_LIST`, `ITER`, `SEED`, `SIM_DEBUG`, `DUMP_VCD`, `ISS_TIMEOUT` (300s), `POST_SYNTH`/`POST_ROUTE`. Parallel sim flow: each `(test,iter)` gets `$(OUT_DIR)/<test>/sim_scratch_<i>/` with symlinks to simv. 70 simvs at ITER=10 ≈ 32 min on 72-core.

Triage failing seed: `make all CUSTOM=1 ASM_TEST=custom_tests/failed_tests/<test>.S OUT_DIR=$(pwd)/out_<unique>`.

### Lightweight regression (`src/c2.mk`)
```bash
cd src && make -f c2.mk all
make -f c2.mk only_compare
make -f c2.mk summarize
```

### JTAG
T1 `make simv`, T2 `make openocd`, T3 `make run_gdb` (edit `GDB_ELF` in Makefile).

### Plan E/F runner
`riscv-dv/custom_tests/plan_e/run_test.sh <name> [+plusargs...]` — ASM → hex → run `./simv`. Output to `riscv-dv/out_plan_e/<name>.simlog`. PASS = `gp=1`.

### Plan F TB plusargs (`tb_mig_top.sv`)
- `+boot_image_dir=<path>` — load fw_jump@0x80000000 + Image-initramfs@0x80200000 + dtb@0x87F00000; force a0=0/a1=0x87F00000 after reset deassert.
- `+sim_timeout=N` — overrides 2 M-cycle outer cap.
- `+plic_inject_source=N +plic_inject_at=cycles` — Plan F A4 PLIC IRQ injection.

---

## Architecture

### Core Pipeline (`src/soc/core/`)
5-stage, OOO complete + in-order commit. Key files: `rv64imac_top.sv`, `data_path.sv` (~1500 lines, central wiring), `control_unit.sv`, `pipeline_controller.sv`, `forwarding_unit.sv`, `hazard_controller.sv`.

### ROB (`src/soc/core/rob/`)
Default 64 entries; FPGA build uses 32. Operand forwarding via `rob_rs1_data`/`rob_rs2_data`. `rst.sv` = Register Status Table.

### LSU (`src/soc/core/lsu/`)
Queue-based OOO: Load Queue + Store Queue. Store-to-load forwarding (`st_fwd_hit`). `amo_unit.sv` for LR/SC + AMO ALU. AMO FSM in `lsu_controller.sv`: IDLE → AMO_DRAIN → AMO_LOAD → AMO_COMPUTE → AMO_STORE_WRITE → AMO_COMPLETE.

### MMU/TLB (`src/soc/core/mmu/`)
`mmu.sv` (top), `hptw.sv` (Sv39/Sv48 walker), `tlb/tlb.sv` (LRU), `pmpchecker.sv`/`pmachecker.sv`.

### Cache
`l2_cache.sv`/`l2_cache_axi.sv`, `l2_cache_core.sv`/`l2_cache_core_vipt.sv`, `data_mem_cache.sv`.

### Forwarding/hazards
EXE→EXE, MEM→EXE, WB→EXE, ROB-based; multi-stage mul; LSU store-to-load. Stalls: load-use, ROB full, LSU queue full, mul/div busy, `div_hazard`.

### Mul/Div
`mul_unit.sv` multi-cycle w/ stage forwarding; `div_unit.sv` iterative w/ busy/ready handshake.

### SoC (`src/soc/`)
- `soc_top.sv`, `nexys_a7_fpga_top.sv` (FPGA wrapper), `io_mux.sv`, `soc_top_synth_wrapper.sv` (synth top).
- Interconnect: `WishboneInterconnect/wb_intercon.sv`, `AxiInterconnect/axi_intercon.sv` (PULP crossbar), `axi2wb_bridge`.
- Peripherals (`uncore/`): GPIO, UART, SPI+flash, I2C, CLINT, PLIC, PTC.

### Debug (`src/soc/debug/`)
RISC-V Debug Module + JTAG: `dtm.sv` → `dm.sv` → core; `core_dbg_fsm.sv`. OpenOCD via SimJTAG.

### Crypto (optional, `+define+crypto`/`+define+pqc`)
`crypto/crypto_unit.sv` (AES, bitmanip), `pqc/pqc_top.sv` (Montgomery mul).

---

## Testbench

- **`src/tb/tb_mig_top.sv`** — actual sim top (VCS + Verilator). All `SIM_DEBUG` `$display`s live here.
- `src/tb_top.sv` — legacy, NOT used.
- `tb/core_logger.sv`, `tb/tracer.sv` (`+define+tracer`), `tb/SimJTAG.sv/cc`, `tb/axi_behavioral_mem.sv` (Plan F C2, sim-only).

### Trace verification
Sim → `trace_core_00000001.log` → `scripts/core_log_to_trace_csv.py` → CSV. Spike → `scripts/spike_log_to_trace_csv.py`. `scripts/instr_trace_compare.py` compares; `scripts/regression_summary.py` summary.

### SIM_DEBUG prints
`ROB_FULL_STUCK[0..3]`, `LSU_FULL`, `MEM_STAGE`, `LOST_OP`, `ROB16_MEM`, `STALE_DIV_BLOCKED`/`STALE_MUL_BLOCKED` (uses `rob_inst.{mul,div}_rob_dist` directly).

---

## Compilation Defines

| Define | Purpose |
|--------|---------|
| `VCS_SIM` | VCS-specific paths |
| `VIVADO_SIM` | Vivado/Verilator compat |
| `USE_SRAM` | TSMC SRAM vs RTL models |
| `tracer` | Instruction tracing |
| `crypto`/`pqc` | Crypto/PQC extensions |
| `JTAG` | JTAG interface |
| `SIM_DEBUG` | `$display`s in `tb_mig_top.sv` |
| `USE_MIG_DDR2` | MIG DDR2 controller (FPGA); raw 256-bit outport from l2_cache |
| `MAX_MEM_ASSOC` | DDR2 model uses SV assoc-array sparse storage (boot sims) |
| `MAX_MEM` | DDR2 model uses flat 256 MB reg array (slow) |
| `BEHAVIORAL_DDR` | Plan F C2 sim-only: replace MIG with behavioral AXI memory |
| `POST_SYNTH`/`POST_ROUTE` | Post-syn/route sim |

---

## Common Issues and Gotchas

1. **64-bit transition** — RV32 → RV64; some legacy 32-bit comments remain.
2. **ROB integration** — OOO complete, in-order commit; always check ROB state.
3. **LSU queue depths** — adjust `LOAD_QUEUE_DEPTH`/`STORE_QUEUE_DEPTH` in `lsu.sv`.
4. **Forwarding paths** — ROB-based, multi-stage mul, LSU store-to-load.
5. **Memory alignment** — `load_bsel_decoder.sv` + `store_unit.sv`.
6. **Cache data timing** — `inport_data_rd_o` combinational, NOT stable post-ack; latch on ack cycle.
7. **`dummy_ack` in `data_path.sv`** — bridges LSU↔cache (not direct `mem_ack_mem`).
8. **Wishbone timing** — peripherals may take multiple cycles; check `mem_ack`/`stall_pipl`.
9. **Store unit queues** — `comp_q` (speculative) flushed on pipeline flush; `comm_q` (committed) NOT flushed.
10. **AMO stores** — bypass store queue via `amo_store_issue_o` direct memory write, NOT via comp_q.
11. **`lsu_rob_id_o` vs `lsu_st_rob_id_o`** — keep separate. `lsu_rob_id_o` = load/AMO completion; `lsu_st_rob_id_o = comp_q[head].rob_id`. Never merge.
12. **`commit_store` requires `lsu_st_comp_valid = !comp_empty`.** Empty comp_q with store at ROB head = deadlock. AMOs complete via `complete` bit (NOT `commit_store`); need `is_store=0` OR `complete=1`.
13. **load_unit duplicate detection** (`load_unit.sv`) — CAM over `ld_q[*].valid && ld_q[*].rob_id == ld_rob_id_i` PLUS `last_pop_*` shadow latch. Do NOT revert to `last_enq_rob_id`. Do NOT clear `last_pop_valid` on `!ld_valid_i` alone without keeping CAM (AMO has `ld_valid_i=0` → too-aggressive clear lets AMO re-enqueue itself).
14. **Test-end detection requires waiting for trap, not `ecall_mem`** (`tb_mig_top.sv:907-933`) — `ecall_mem` pulses at MEM, NOT retire. After breaking on `ecall_mem`, fork/join_any wait for `DATA_PATH.trap` with 2000-cycle cap. Do NOT bare-break + `$finish` — cuts off multi-cycle div, wedges ROB.
15. **`STALE_*_BLOCKED` width-promotion** — uses `rob_inst.{mul,div}_rob_dist` directly. Do NOT recompute inline (Verilog 6b widening wraps).
16. **AXI crossbar default-master ON for MMIO** — `axi_intercon.sv` `en_default_mst_port_i=3'b111`, `default_mst_port_i='0`, IO-port tie-off in `.vh` removed. Without all three, MMIO returns `CA11AB1EBADCAB1E` + SLVERR.
17. **Uncached LSU re-fire gate is rob_id-aware** (`data_path.sv` UC FSM) — `uc_done_q` clears on (a) no-MMIO-in-MEM OR (b) `rob_id_mem != uc_busy_rob_id_q`. Latch `uc_busy_rob_id_q` in same `always_ff` as `uc_done_q` (FSM case → multi-driver). Without this, back-to-back MMIO deadlocks when MEM is packed.
18. **load_unit selective flush mirrors store_unit** — `flush_rob_id_i`+`rob_head_i` plumbed; `ld_flush_mask` by age; `do_enq` gated with `~flush_i`; count/tail_ptr rolled back AFTER enq/deq case. Do NOT drop `~flush_i` gate.
19. **`mip[5]` STIP takes CLINT-driven OR software-set** — `csr_file.sv:450`: `mip_reg[5] = irq_s_timer_ff || mip_STIP`. Mirrors mip_reg[9] (SEIP). OpenSBI MTIP→STIP promotion needs the software-set bit.
20. **AXI RAM rule covers full DRAM** — `0x80000000` to `0x88000000` (128 MB). Do NOT narrow — OpenSBI hartid spinlock at `0x80040008` would fault.
21. **MENVCFG addr 0x30A in RV64** — `csr_file.sv:179` `ADDR_MENVCFG = 12'h30A`. 0x31A = `menvcfgh` (RV32 high-half).
22. **`axi_mem_slave_inst` 256KB (1<<18)** in `soc_top.sv:671`. At 64KB, riscv-dv `.text@0x80000000` and `.data@0x80020000` alias to offset 0 — data writes corrupt instructions, no trace. Non-MIG path only.
23. **`mstatus[35:32]` SXL/UXL hardwire** (`csr_file.sv:940`) — RV64 hardwires SXL[33:32]=2, UXL[35:34]=2. OR-in `64'h0000_000a_0000_0000` on `ADDR_MSTATUS` read path. Without it, `riscv_ebreak_test` fails 4/10.
24. **Pyflow NOT self-sufficient under pyvsc 0.9.4** — try/except fallbacks + recursion-limit bump (50k) in `riscv-dv/pygen/`; even with those, can produce infinite-loop assembly hanging Spike for hours with 100+ GB trace dumps. Prefer rvgen (#25); if using pyflow, wrap Spike with `timeout 60`.
25. **rvgen is default Verilator generator** (`RVGEN=1` when `VERILATOR=1`). Pure-Python (PyYAML only), Py 3.11+ via `uv`. Two patches under `rvgen-patches/`: (a) `rv64imac.yaml` user target (rvgen lacks this combo); (b) `LrScInstrStream` `dest != base` distinctness patch — without it SC takes misalign on loaded data used as addr. Do NOT drop the patch or yaml; upstream rvgen has neither.
26. **`+define+BEHAVIORAL_DDR` is SIM-ONLY** (Plan F C2). VCS `make simv_fast`; Verilator unified on `tb_mig_top` with `+define+USE_MIG_DDR2 +define+BEHAVIORAL_DDR` in `verilator.f`. FPGA synth MUST use real MIG; `soc_top_synth_wrapper.sv` has file-scope `` `ifdef BEHAVIORAL_DDR → `error `` guard. `axi_mig_id_adapter` masks AXI addr with `0x07FFFFFF` — preload at offset 0x0 (not 0x80000000) when writing `DUT.u_behavioral_mem.mem`.
27. **Verilator + tb_mig_top quirks** (sim-only, BEHAVIORAL_DDR gated):
    - `always @(*) sig <= #(0) ...` → tight-loop at t=0. PCB-trace-delay blocks gated `\`ifndef BEHAVIORAL_DDR`.
    - `disable fork` and `disable <fork_label>` both broken; rewrite as polling loop with explicit timeout.
    - X-init poll predicates: use `sig !== 1'b1` not `!sig`.
    - `force` on unpacked array elements doesn't compile; boot a0/a1 force gated `\`ifndef VERILATOR`.
    - `SIM_DEBUG` block has unpacked `rob_entries` bitwise ops; disabled in `verilator.f`.
    - `automatic int idx = expr;` inside fork-nested for loop → V3Task internal error; hoist declaration.
    - `repeat(N) @(posedge clk)` inside fork → LIFETIME warning; replace with explicit while loop.
    - BEHAVIORAL_DDR calibrates in ~50 cyc vs MIG's ~32k cyc; PLIC `+plic_inject_at=N` may need smaller N.
28. **20 MHz retarget — STA-closed, NOT HW-functional** (2026-05-11). Working path is Y2 (separate core clock + CDC), not constraint-only retarget. Lessons:
    - PLL ratio: `create_generated_clock` `pll_clk3_out` mult=4 div=65 from sys_clk_p (325 MHz × 4/65 = 20 MHz, VCO=1300 MHz in [800,1600]).
    - CLINT prescaler: `clint_wb.sv:41-49` ÷5 (50 MHz) or ÷2 (20 MHz); 10 MHz mtime invariant.
    - PDRC-34: `set_property SEVERITY {Warning} [get_drc_checks PDRC-34]` — MIG downstream MMCM VCO=280 MHz < 600 MHz floor with retargeted CLKINx; STA-only fudge, silicon still at IP defaults.
    - JTAG async: `set_clock_groups -asynchronous {tck_clk_pin} {clk_pll_i}` — DTM/DM has real synchronizers; pulls ~7 ns false WNS.
    - `CORE_PERIOD_NS=20.000` in `run_synthesis.tcl:414` is the 50 MHz-period misnomer; over-pipelined synth is OK for 20 MHz flow (more margin at 50 ns).
29. **Original MIG IP was customized for wrong board** (2026-05-11). Manual config: differential `sys_clk_p/n`, separate `clk_ref_p/n`, auto-assigned DDR2 pins overlapping UART (C4/D4), SW[12] (H6), SD card, CLK100MHZ (E3). `regen_mig_a7_100t_board.tcl` rebuilds from stock `nexys-a7-100t` board preset. Old broken-pinout tree backed up at `src/soc/mig_7series_0.custom_pinout.bak/` (gitignored). Top-level RTL impact: dropped `sys_clk_n`, `clk_ref_p`, `clk_ref_n` from `soc_top_synth_wrapper.sv`, `soc_top.sv`, `tb_mig_top.sv`. Board preset sets `IOSTANDARD LVCMOS25` on `sys_clk_i` but board is 3.3V → `BIVC-1`; impl scripts override to LVCMOS33 post-open_checkpoint.
30. **MIG ui_clk floor — designs < ~43 MHz cannot use this MIG** (2026-05-11). Inside `mig_7series_v4_1_infrastructure.v`, second MMCM (`gen_mmcm.mmcm_i`) has `CLKFBOUT_MULT_F=14, DIVCLK_DIVIDE=1` fixed in generated RTL. VCO needs CLKIN1_PERIOD ∈ [11.67, 23.33] ns → CLKIN1 ∈ [42.9, 85.7] MHz. PLLE2 `pll_clk3_out` default 81.25 MHz. Patching `CLKOUT3_DIVIDE=65` for real 20 MHz silicon → VCO=280 MHz < 600 MHz floor → MMCM never locks → SoC reset never deasserts. Core Fmax (~26 MHz post-route) is below this MIG floor. Resolutions: (a) lift core Fmax ≥ 43 MHz (LSU→HPTW pipelining) and use natural ui_clk, OR (b) Y2 = soft clock divider in `soc_top.sv` + async-FIFO CDC at AXI bridge. 50 MHz target is inside MIG's natural range so doesn't need Y2. Related MIG prj changes: `ReferenceClock=Use System Clock` (was `No Buffer`), `UIExtraClocks=0` (was 1) — both correct regardless of clock target.
31. **BEHAVIORAL_DDR PHASER_REF surrogate — clock-period check** (2026-05-12). `axi_behavioral_mem` measures its `clk` period over 8 cycles after reset and `$fatal`s if it falls outside `EXPECTED_CLK_PERIOD_PS ± CLK_PERIOD_TOLERANCE_PCT` (defaults 10000 ps / 5%, set on the soc_top.sv instantiation). Mirrors the real MIG's `PHASER_REF.v:155` "Invalid average CLKIN frequency detected" check, which is what caught the stale `tb_mig_top.sv CLKIN_PERIOD = 3077 ps` regression under VCS (commit cf76ead) — without this surrogate, Verilator+BEHAVIORAL_DDR silently accepts any clock period because it bypasses the MIG model entirely. If you legitimately retarget sys_clk_i (e.g. to a non-stock MIG), update BOTH `tb_mig_top.sv` `CLKIN_PERIOD` AND `soc_top.sv` `EXPECTED_CLK_PERIOD_PS`. Pass `EXPECTED_CLK_PERIOD_PS=0` to disable the check (don't do this without a reason). Implementation uses `realtime`/`$realtime`, `wait (rst === 1'b1)` then `wait (rst === 1'b0)` (Verilator X-init safe per Issue #27), `repeat(N) @(posedge clk)` outside any fork.
32. **Y2 architecture — two clock domains** (2026-05-14). The Y2 build (`+define+Y2_DUAL_CLOCK`) splits the design into `mig_clk` (~81 MHz, MIG natural ui_clk) and `core_clk` (~27 MHz, ui_clk/3 via Johnson divider + BUFG in `soc_top_synth_wrapper.sv` `u_core_clk_bufg`). The `axi_cdc` bridge inside `axi_intercon.sv` is the **only** CDC in the design. Do NOT merge them back without re-validating CDC. The `core_clk` reset is `init_calib_complete` synchronized through a 4-stage `ASYNC_REG` shift register clocked by `core_clk`; do NOT drive `core_clk` reset directly from `ui_clk_sync_rst`. Y2-off path (`\`ifndef Y2_DUAL_CLOCK`) is byte-identical to the pre-Y2 baseline RTL.
33. **Y2 `axi_cdc` location is load-bearing** (2026-05-14). The `axi_cdc` sits inside `axi_intercon.sv` between `slaves_req[1]` / `slaves_resp[1]` (xbar's RAM-slave output, in `core_clk` domain) and the `o_ram_*` / `i_ram_*` external ports (in `mig_clk` domain → `axi_mig_id_adapter` → MIG). Do NOT move or collapse. The xbar default-master routing for MMIO (Issue #16) is preserved because the entire xbar runs in `core_clk` — only the RAM port crosses to `mig_clk`.
34. **Y2 xbar + peripherals all run in `core_clk`** (2026-05-14). `axi_xbar`, `axi2wb_bridge`, `wb_intercon`, CLINT, PLIC, UART, SPI, I2C, GPIO, PTC, DM, DTM — all on `core_clk` (~27 MHz). No CDC for MMIO. The IO-slave-port → `axi2wb_bridge` → `wb_intercon` chain is single-domain. Y2 deliberately keeps MMIO simple by not bridging it.
35. **Y2 CLINT prescaler is a mod-3 single-cycle pulse, not the ÷2 toggle** (2026-05-14). Under `+define+Y2_DUAL_CLOCK`, `clint_wb.sv:41-49` produces a `mtime_tick` pulse 1 cycle in 3 instead of toggling every cycle. mtime increments at `core_clk / 3 = 9.0278 MHz` (= 9027778 Hz integer). DTS `timebase-frequency` MUST be `<9027778>` to match. Reverting either (RTL or DTS) without the other corrupts Linux timekeeping (RCU stalls, drifting `clock_gettime`). On the single-clock baseline the prescaler is ÷2 toggle for 10 MHz mtime (Issue #28). See also Issue #40.
36. **Y2 `core_clk` requires BUFG** (2026-05-14). `soc_top_synth_wrapper.sv` `u_core_clk_bufg` is mandatory under Y2 — without it, `place_design` treats `core_clk` as a fabric net and hold violations appear everywhere. The Johnson-style 3-state divider (positive-edge counter 0→1→2→0 plus negative-edge re-time, OR'd) before the BUFG gives a balanced 50% duty-cycle ÷3 output. The `create_generated_clock -name core_clk -divide_by 3` in `run_impl_y2.tcl` is required because Vivado does NOT auto-infer a generated clock through a fabric divider.
37. **Y2 CDC constraints in `run_impl_y2.tcl` are load-bearing** (2026-05-14). `set_max_delay -datapath_only 12.3` and `set_false_path -hold` on the `cdc_fifo_gray` async pointer/data crossings. Without them, Vivado tries to time the gray-pointer hops as synchronous paths and reports huge false-WNS that hides real violations. The constraints target specific cells: `wptr_q_reg* → wptr_synced_q_reg*`, `rptr_q_reg* → rptr_synced_q_reg*`, and `async_data_q_reg* → i_cdc_fifo_gray_dst/*`. Bound is `min(T_mig, T_core) = T_mig ≈ 12.3 ns`.
38. **DRC REQP-1839 / REQP-1840 deferred — BRAM async control** (2026-05-14). 40 BRAMs in `l2_cache_data_ram.sv`, `l2_cache_tag_ram.sv`, `tlb/tlbram.sv`, `reg_file.sv` use async reset (`always_ff @(posedge clk or negedge reset_n)`). Vivado prefers sync reset for inferred BRAMs. Cosmetic DRC — functional behavior is identical because reset is glitch-free (driven by `aresetn_r` registered in ui_clk). Refactor to sync-reset semantics when there's time (~2-4 h). Not blocking.
39. **DRC DPIP-1 / DPOP-2 deferred — DSP48 not fully pipelined** (2026-05-14). `src/soc/core/mul_unit.sv` instantiates DSP48E1 cells without `AREG`/`BREG` (input) and `MREG`/`PREG` (output) pipeline registers. Cosmetic; would gain ~3 ns timing margin if fully pipelined. Add `(* USE_DSP = "yes" *)` and register the multiplier inputs/outputs. Not blocking — `mul_unit.sv` already has a multi-cycle pipeline, the missing DSP-internal regs only matter for sub-ns critical paths. Address when targeting > 50 MHz or for a clean DRC log.
40. **DTS `timebase-frequency` must match CLINT prescaler** (2026-05-14). Single-clock baseline (20 MHz core, ÷2 toggle): `timebase-frequency = <10000000>` (10 MHz). Y2 (27.083 MHz core, mod-3 pulse): `timebase-frequency = <9027778>` (9.028 MHz). Wrong value → Linux RCU thinks time is moving wrong rate → soft-lockup warnings + drifting `clock_gettime`. The DTB lives in the Yocto/OpenSBI fw_jump build tree, not in this SoC repo. See Phase 1 of `Y2_CLEANUP_PLAN.md`.
41. **MIG IDELAYCTRL refclk — wrapper-side 200 MHz PLLE2** (2026-05-14). `mig.prj` is set to `<SystemClock>No Buffer</SystemClock>` AND `<ReferenceClock>No Buffer</ReferenceClock>`; both buffers + the 200 MHz refclk are owned by `soc_top_synth_wrapper.sv`. The wrapper instantiates one IBUF on `sys_clk_i`, fans it to both `soc_top.sys_clk_i` (→ MIG) and to a `PLLE2_BASE` (CLKFBOUT_MULT=10, DIVCLK_DIVIDE=1, CLKOUT0_DIVIDE=5 → VCO=1000 MHz ∈ [800,1600], output 200 MHz), followed by a BUFG. The BUFG output drives `soc_top.clk_ref_i` → MIG IDELAYCTRL. Prior config (`<ReferenceClock>Use System Clock</ReferenceClock>`) tied the IDELAYCTRL refclk to the 100 MHz `sys_clk_i` directly even though `REFCLK_FREQ=200` is hardcoded in the PHY, causing WPWS = −4.736 ns. After the fix WPWS = +0.206 ns. The MIG-regenerated XDC no longer constrains `sys_clk_i` (PACKAGE_PIN E3 / IOSTANDARD / create_clock lines all commented out under `No Buffer`); those constraints now live in `pin-assignment.xdc`. Do NOT revert `mig.prj` to `Use System Clock` / `Single-Ended` without also re-enabling the MIG XDC pin constraints AND removing the wrapper PLLE2. The PLCK-12 demotion in the impl scripts requires `Advisory` severity — `INFO` is NOT a valid Vivado 2018.2 severity (errors with `[Vivado 12-2485] Invalid severity INFO`).

---

## Plan E/F skeleton

Self-contained M-mode unit tests bypassing Spike. Result in `gp` (x3): `gp=1` PASS. Runner expects no Spike, no riscv-dv prologue.

```asm
.section .text
.globl _start
_start:
    la t0, mtvec_handler ; csrw mtvec, t0
    li t0, 0x1800        ; csrw mstatus, t0   # MPP=M (+0x80 for MPIE if mret needs IRQs)
    la t0, main          ; csrw mepc, t0
    mret
main:
    # ... test body ...
    li gp, 1             # PASS
    j done
done:
    ecall
.align 2
mtvec_handler: j mtvec_handler
```

---

## File Organization

```
src/
├── soc/
│   ├── core/{lsu,rob,mmu/tlb,generic,crypto,pqc}, l2_cache*.sv, data_path.sv
│   ├── uncore/, debug/, WishboneInterconnect/, AxiInterconnect/, axi2wb_bridge/, mig_7series_0/
│   └── soc_top.sv
├── tb/, scripts/, Makefile, c2.mk, verilator.mk, filelist.f, verilator.f
└── tb_top.sv (legacy, not used)

riscv-dv/custom_tests/plan_e/   # Plan E + Plan F unit tests + run_test.sh
```
