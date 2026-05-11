# CLAUDE.md

Guidance for Claude Code working in this repo.

## Project Overview

Concordia-2 is a RISC-V RV64IMAC pipelined core with OOO execution: ROB, queue-based LSU, MMU+TLBs, L2 cache, and a SoC with peripherals over Wishbone/AXI.

## Current Status (2026-05-11)

- **Active branch:** `imac_main` (HEAD = `b6f6c6d` + uncommitted MIG board-preset regen + Y2 prep). Stable: `imac_virt_exc` (70/70 PASS).
- **20 MHz FPGA retarget — STA-CLOSED, NOT HW-FUNCTIONAL.** Routed WNS at constraint = +0.336 ns, but the constraint is a lie: the `create_generated_clock` retarget is STA-only and the silicon MMCM/PLL chain can't actually output 20 MHz on `pll_clk3` without falling below the MMCM VCO floor (Common Issue #30). The downstream MMCM (`gen_mmcm.mmcm_i` inside MIG) has `CLKFBOUT_MULT_F=14` fixed in netlist; with our patched 20 MHz CLKIN1=50 ns it computes VCO=280 MHz < 600 MHz minimum → MMCM never locks → SoC reset never deasserts → core never boots. Bitstream `src/vivado_synth_output_a7100t/soc_top_20mhz.bit` is on disk but will not run.
- **MIG IP regenerated against the stock Vivado Nexys A7-100T board preset** (Common Issue #29). The original MIG was customized for a generic CSG324 target with auto-assigned DDR2 pins that conflicted with the Nexys A7-100T board (UART/SW/SD pins shared with DDR2). Replaced with the stock board preset + project AXI64/ID6/RR. DDR2 pins now correct.
- **Next-session direction (50 MHz target).** 50 MHz is inside MIG's natural ui_clk range [42.9, 85.7] MHz, so the focus is bringing core Fmax up (LSU→HPTW pipelining per the prior 50 MHz workstream, CLAUDE.md "Architectural fix plan" section) rather than fighting the MIG. With core Fmax ≥ 50 MHz, the original 50 MHz scripts work — just need to refresh the create_generated_clock mult/div for the new MIG (CLKIN now 100 MHz vs old false claim of 325 MHz).
- **Regression:** 7/7 riscv-dv at ITER=1 PASS after every RTL change this sprint; 70/70 ITER=10 baseline (~32 min) — re-run before merging.
- **Phase 1 + Phase 2 of Yocto enablement done.** Plan E (4 base + 2 `_orig`) and Plan F (A1–A6) all PASS on the 2026-05-08 simv. C1 boot smoke partial.
- **C1 status:** with `+define+MAX_MEM_ASSOC` and boot plusargs, OpenSBI fw_jump's first ~14 instructions execute correctly (mv s0/a0, mv s1/a1, jal, AMO hartid spinlock all work). Sim is wallclock-slow at ~3.5 cyc/sec — likely MIG protocol overhead. Plan F C2 (behavioral AXI memory) is the unblock.

riscv-dv `TEST_LIST`: `riscv_arithmetic_basic_test`, `riscv_jump_stress_test`, `riscv_loop_test`, `riscv_rand_jump_test`, `riscv_mmu_stress_test`, `riscv_amo_test`, `riscv_ebreak_test` — all PASS.

- **Verilator regression** (`verilator_fix` merge): 70/70 PASS at ITER=10 in ~90s with VCS-staged `.S`, ~52s with rvgen as default generator. RTL/build fixes: `l2_cache.sv` always exposes `mem_out_*` (was `USE_MIG_DDR2`-gated, broke non-MIG path); `verilator.f` adds axi2wb_bridge files + `l2_cache_core_vipt.sv`; `axi_mem_slave_inst` 64KB→256KB so `.text/.data` don't alias (Common Issue #22); `csr_file.sv` OR-in `mstatus[35:32]=4'b1010` for RV64 SXL/UXL hardwire (Common Issue #23). rvgen is now the default `RVGEN=1` Verilator generator (pure-Python, PyYAML-only); pyflow path retained as `RVGEN=0` fallback (Common Issue #24/#25). See `rvgen-patches/setup.sh`.
- **`fpga_test` merge:** MIG regen for Nexys A7-100T (XC7A100TCSG324-1) + LUT/timing reductions for 50 MHz fit. Probe `tcl_scripts/` (`probe_clocks/ddr2_banks/phaser/post_opt/post_xdc/sites`) for diagnostic Vivado runs. Post-route WNS still negative; LSU→HPTW pipelining is the next gate to close.

Net uncommitted RTL touches this sprint (full diff is in `git status` / `git diff`): `axi_intercon.{sv,vh}` (MMIO routing — Issue #16, #20), `data_path.sv` (UC FSM rob_id-aware — Issue #17), `lsu/load_unit.sv` + `lsu.sv` (selective flush — Issue #18), `csr_file.sv` (MENVCFG addr — Issue #21; mip[5] OR-in — Issue #19), `mig_7series_0/.../ddr2_model.v` (MAX_MEM_ASSOC sparse mode), `tb/tb_mig_top.sv` (boot plusargs, UART monitor, PLIC inject hooks), `riscv-dv/custom_tests/plan_e/run_test.sh`. **Commit before next session.**

---

## Yocto Linux Boot Enablement

Source of truth for required RTL changes: `~/RTL_CHANGES_REQUIRED.md` (audited 2026-05-07; all boot-blocking items fixed).

### Phase 1+2 — DONE (commit `eece5fc` and earlier)
- Issue 1 SATP WARL clamp (`csr_file.sv:537-555`).
- Issue 2+3 PLIC `irq_o` wired + S-mode context (`NUM_CONTEXTS=2`, M @ `0x21200000` / S @ `0x21201000`, separate `m_external_irq`/`s_external_irq` ports through `rv64imac_top → data_path → csr_file`; `mideleg[11]`-based external-IRQ demux removed — mideleg controls delegation, not IRQ source).
- Issue 5 ACLINT-compliant CLINT decode (`clint_wb.sv:7-11`): MSIP @ `0x20010000`, MTIMECMP @ `0x20014000`, MTIME @ `0x2001BFF8`. Legacy `0x20000Cxx` was outside the wb window — every MMIO access silently fell to default. Invisible until OpenSBI/Linux because no riscv-dv test pokes CLINT MMIO.
- Issue 6 mtime ÷5 prescaler (`clint_wb.sv:43-49`) → 10 MHz from 50 MHz core clock.
- Issue 4 (sv57 HPTW) **DROPPED** — no `L4_ADR` exists; `VPN_BITS=36`/`PPN_BITS=44`/`PA_BITS=56` are sv48-bounded; SATP WARL clamp (Issue 1) is the right fix.
- Issue 7 (ASID-selective TLB flush) **DEFERRED** — TLB CAM at `tlbcamline.sv:60-77` *does* have ASID tagging (`Key_ASID`/`MatchASID`); doc claim wrong. Broad flush is functionally safe.
- Side fix: `wb_intercon.sv:202-214` comment block updated to match decoder. `verilator.f` inline `#` removed (Verilator `-f` parser only accepts line-leading `#`).

### Plan E + Plan F — DONE 2026-05-07/08

Self-contained M-mode unit tests under `riscv-dv/custom_tests/plan_e/`. All PASS (gp=1 in trace_core_00000001.log register-file dump).

| Test | What it covers |
|------|----------------|
| `satp_warl_test.S` | SATP MODE WARL clamp (sv57/sv48 → preserve old MODE; ASID/PPN update) |
| `clint_mtime_test.S` (+`_orig`) | mtime non-zero monotonic |
| `clint_mtimecmp_test.S` | write MTIMECMP=mtime+128, see MTIP set |
| `plic_smode_decode_test.S` (+`_orig`) | M/S thresholds round-trip independently |
| `mret_to_smode_walk_test.S` (F-A6) | M builds Sv39 PT, mrets to S, fetch+ld+st through translation |
| `mideleg5_timer_smode_test.S` (F-A1) | mideleg[5]+mip.STIP delivers S-timer trap (scause=0x80…05) |
| `hade_a_bit_update_test.S` (F-A2) | menvcfg.HADE=1; HW writeback of PTE.A,D |
| `hade_off_fault_test.S` (F-A3) | HADE=0 → first S-mode fetch raises mcause=12 |
| `clint_msip_ipi_test.S` (F-A5) | write MSIP, M-soft trap fires (mcause=0x80…03) |
| `plic_irq_inject_test.S` (F-A4) | TB-side `+plic_inject_source/at` forces source pending; PLIC raises irq, claim/complete cycle works |

`_orig` tests (interleaved sw/lwu, backward `bne main`) exposed the LSU/AXI bugs (Issues #16, #17, #18); kept as regression for the MMIO path.

### Plan F C1 — fw_jump-only boot smoke (PARTIAL)

Linux image at `/mnt/storage/Concordia-2/my-soc-image/` (fw_jump 268KB @ `0x80000000`, Image-initramfs 36MB @ `0x80200000`, dtb 2.8KB @ `0x87F00000`; total ~127MB fits 128MB DDR2). DTB aligned with Phase 1/2 (CLINT @ 0x20010000, PLIC M+S, 7 sources, 10MHz, ISA `rv64imac_zicsr_zifencei`).

- TB infra: `+boot_image_dir=<path>` (chunked `$fread → preload_file()` to DDR2), `+sim_timeout=N`, UART16550 THR-write monitor, a0/a1 force at reset deassert. Default behavior unchanged when plusarg absent.
- Build flag: `+define+MAX_MEM_ASSOC` — DDR2 model uses SystemVerilog associative array (sparse) instead of legacy 32 KB index/address pair (overflows on 37 MB kernel) or flat 256 MB reg array (slow). 50–200× faster than flat array on long workloads.
- Run results: OpenSBI entry at `0x80000000` executes correctly through the hartid AMO spinlock at `0x80040008`. UC_AXI read returned 0, write 1, both `resp=00`. All RTL plumbing works end-to-end.
- **Blocker:** ~3.5 cyc/sec walltime; 20 M-cycle boot cap takes hours. Need behavioral AXI memory model (Plan F C2 below) to make full Linux boot tractable.

### Plan F TB plusargs (`tb_mig_top.sv`)

- `+boot_image_dir=<path>` — load fw_jump@0x80000000 + Image-initramfs@0x80200000 + dtb@0x87F00000; force a0=0/a1=0x87F00000 after reset deassert.
- `+sim_timeout=N` — overrides 2 M-cycle outer cap.
- `+plic_inject_source=N +plic_inject_at=cycles` — Plan F A4 hook: forces `DUT.plic_inst.gateway_pending` for one cycle to set `ip_reg[N]`.

---

## Next session — start here (2026-05-08)

Active TODO. Items in order; each blocks the next.

### 1. B-series (concurrent / ordering integration tests)

Stress LSU + interrupt + AMO together. Build on `plan_e/` pattern + `+plic_inject_*` TB hook.

**B1 — `concurrent_irq_test.S`**
- Setup: PLIC source 1 enabled (priority=1, threshold=0). MTIMECMP set to fire at known cycle. `mie` enables MEIE+MTIE; `mstatus.MIE=1`.
- TB: `+plic_inject_at=N` so PLIC IRQ arrives same cycle as MTIP rises.
- Expected: trap fires once, mcause = M-ext (11) per Privileged spec §3.1.9 (M-ext > M-timer = 7). Other latches in mip; on iret M-timer fires.
- Pass: gp=1 if both handled in order; gp=2 wrong priority; gp=3 second never delivered.

**B2 — `irq_during_amo_test.S`**
- Setup: enable MEIE; tight loop of `amoadd.w` to a known DRAM address.
- TB: inject PLIC IRQ mid-AMO (LR or SC phase).
- Expected: AMO atomic THEN trap. Companion check for the AMO-FSM flush guard at `lsu_controller.sv` — verifies it doesn't fire on legit interrupts.
- Pass: gp=1 if memory shows full AMO update; gp=2 if AMO never completes; gp=3 if trap fired before AMO retired (LR/SC torn).

**B3 — `mmio_during_irq_test.S`**
- Setup: enable MEIE; spin issuing back-to-back uncached `sw` to a CLINT scratch register.
- TB: inject PLIC IRQ mid-stream.
- Expected: trap takes; MMIO writes complete or are squashed; no SLVERR; LSU not wedged. Stresses the `uc_done_q` rob_id-aware gate AND `load_unit` selective flush together.
- Pass: gp=1 if test resumes cleanly; gp=2 if MMIO returned SLVERR; gp=3 if pipeline never resumed.

After each B test: re-run riscv-dv 7/7 to ensure no regression.

### 2. C2 — behavioral AXI memory model (sim-only, gated)

Goal: replace MIG protocol model with a behavioral AXI slave so boot sims hit ≥1 K cyc/sec. Critical: SIM-ONLY — synthesis/FPGA must keep the real MIG.

**Conditional-compilation contract:**
- Add `+define+BEHAVIORAL_DDR` (sim-only).
- Wrap MIG instantiation in `` `ifdef BEHAVIORAL_DDR `` … `` `else `` (real MIG) `` `endif `` in `tb_mig_top.sv` (or new `tb/axi_behavioral_mem.sv`). Behavioral module exposes the SAME ports as the MIG wrapper.
- Synthesis filelists (`filelist.f`, `verilator.f`) MUST NOT pass `+define+BEHAVIORAL_DDR`. The behavioral file itself lives under `src/tb/`.
- Guard in `nexys_a7_fpga_top.sv`: `` `ifdef BEHAVIORAL_DDR `` → `$fatal("BEHAVIORAL_DDR is sim-only");` `` `endif ``.

**Behavioral model sketch:**
```sv
// src/tb/axi_behavioral_mem.sv
module axi_behavioral_mem #(parameter ADDR_W=32, parameter DATA_W=64) (
  input clk, rst_n,
  // AXI slave port: same as MIG's user-side AXI (ar/r/aw/w/b)
  output init_calib_complete  // assert ~50 cycles after reset
);
  logic [DATA_W-1:0] mem [longint];   // sparse storage
  // AR → R: 1-cycle latency, return mem[ar.addr] (or '0 for unmapped)
  // AW + W → B: 1-cycle latency, mem[aw.addr] = w.data; resp=00
endmodule
```

**Acceptance:**
- Plan E + Plan F (A1–A6) PASS with `+define+BEHAVIORAL_DDR`.
- riscv-dv 7/7 PASS with `+define+BEHAVIORAL_DDR`.
- C1 smoke: `+boot_image_dir=… +sim_timeout=200000000 +define+BEHAVIORAL_DDR` should reach OpenSBI banner. Estimated 200 M cyc / 1000 cyc/s ≈ 3 min walltime.
- Vivado FPGA build still clean WITHOUT `BEHAVIORAL_DDR` → real MIG.

**Risk knobs:** AXI ID width and burst handshakes (get AR/AW exactly right or hangs on first read); `init_calib_complete` deassert long enough for SoC reset chain (~50–100 cyc); `preload_file()` writes into the assoc array directly (TB-side `force` or, cleaner, expose a `tb_init_mem(byte_base, file)` task on the behavioral module).

### 3. After C2 lands

- Run C1 boot smoke end-to-end. Watch UART monitor (`[UART]` prefix) for OpenSBI banner.
- If banner shows but boot stalls: most likely `mideleg[5]` timer demux edge case in OpenSBI's MTIP→STIP promotion software flow.
- If banner missing: check UART16550 init sequence in OpenSBI vs our UART (TB-side trap on UART LCR/IER writes to print config).

---

## What NOT to do

- Do NOT add Sv48/sv57 to SATP WARL legal set without extending HPTW/TLB/vm64check/params.
- Do NOT revert load_unit's CAM + `last_pop_*` scheme back to a stateful `last_enq_rob_id` register. See Common Issue #13.
- Do NOT enable ASID-selective TLB flush (Issue 7 deferred).
- Do NOT re-merge `m_external_irq`/`s_external_irq` back into a single port; do NOT restore the `mideleg[11]`-based demux.
- Do NOT change CLINT's ACLINT params back to legacy `0x20000Cxx`.
- Do NOT regress the ECALL trap-wait drain at `tb_mig_top.sv:907-933` (2000-cycle `drain_cap` + wait-for-`DATA_PATH.trap`). See Common Issue #14.
- Do NOT "fix" `div_unit.sv` `start_ff` carry-over with a clear-on-`ready_o`. Original logic is correct (back-to-back divs latch at the right cycle because EXE register stalls during `div_conflict`). The "back-to-back div hangs" symptom was the ECALL premature-exit bug, not div_unit.
- Do NOT revert `wb_intercon.sv:202-214` comment block to the pre-Phase-2 layout (CLINT @ `0x20000c00`).
- Do NOT "fix" RTL_CHANGES_REQUIRED.md Issues 4 (HPTW sv57) or 7 (ASID) per the doc — Issue 4 is correctly mitigated by the SATP WARL clamp (no L4_ADR exists), and Issue 7's premise is wrong (TLB CAM at `tlbcamline.sv:60-77` already has `Key_ASID`/`MatchASID`).
- Do NOT revert AXI MMIO routing: `axi_intercon.sv` `en_default_mst_port_i` MUST be `3'b111` and `default_mst_port_i` MUST be `'0` (IO slave). And do NOT re-add the IO-port tie-off block to `axi_intercon.vh` — it conflicts with `axi2wb_bridge`'s drivers. Without these, every uncached MMIO from the LSU lands in `axi_err_slv` (`CA11AB1EBADCAB1E` + SLVERR). See Common Issue #16.
- Do NOT revert `uc_done_q` to the simple `~uc_raw_rd_req & ~uc_raw_wr_req` clear — it deadlocks back-to-back uncached MMIO ops when MEM has the next load/store ready (no bubble). The third clear branch `(rob_id_mem != uc_busy_rob_id_q)` is load-bearing. See Common Issue #17.
- Do NOT revert `load_unit.sv`'s selective flush block — entries enqueued speculatively must be cleared on branch mispredict / trap, mirroring `store_unit.sv:556-569`. See Common Issue #18.
- Do NOT revert `csr_file.sv:450` to `mip_reg[5] = irq_s_timer_ff` (without the `|| mip_STIP` OR-in). M-mode software writes to mip[5] (STIP) would be silently dropped; OpenSBI's standard MTIP→STIP promotion via `csrw mip` would have no effect. See Common Issue #19.
- Do NOT remove `tb_mig_top.sv`'s boot-mode plusargs (`+boot_image_dir`, `+sim_timeout`) — they're additive (no-op when not set). The a0/a1 force is also required (mirrors `boot.resc`'s `SetRegister 10/11`).
- Do NOT shrink the AXI `AddrMap` RAM-rule end_addr below `0x88000000` — OpenSBI uses PA `0x80040008+` for hartid spinlock and other scratch; with the rule at the legacy `0x80040000` those land in the IO slave (axi2wb_bridge) which has no decode. See Common Issue #20.
- Do NOT change `csr_file.sv` `ADDR_MENVCFG` from `12'h30A`. RV64 `menvcfg` lives at 0x30A; 0x31A is `menvcfgh` (RV32-only). See Common Issue #21.
- Do NOT drop `+define+MAX_MEM_ASSOC` for boot runs — DDR2 model's default sparse path overflows on a 37 MB kernel image. (Conversely, do NOT require it for riscv-dv regression — its tests fit in the legacy 256 KB and the assoc array slows walltime.)
- Do NOT shrink `axi_mem_slave_inst.MEM_BYTES` below 256KB in `soc_top.sv` (Common Issue #22) or remove the `mstatus[35:32]` SXL/UXL OR-in at `csr_file.sv:940` (Common Issue #23).
- Do NOT re-gate `l2_cache.sv`'s `mem_out_*` ports behind `USE_MIG_DDR2`. `data_path.sv` always uses them and instantiates the external `l2_cache_outport` for both flows.
- Do NOT enable pyflow generation in the Verilator regression flow without `timeout 60` on Spike — pyflow can produce non-terminating assembly that fills disk with multi-GB trace logs (Common Issue #24).
- Do NOT delete `rvgen-patches/` — `bash rvgen-patches/setup.sh` produces a non-functional rvgen without it. The patch fixing `LrScInstrStream` `dest != base` distinctness is essential (Common Issue #25).
- Do NOT pass `+define+BEHAVIORAL_DDR` to FPGA synthesis. It's sim-only — `axi_behavioral_mem.sv` uses SystemVerilog associative arrays and unbounded `longint` keys that don't synthesize. `src/soc_top_synth_wrapper.sv` (the synth top per `run_synthesis.tcl:21`) has a `` `error `` guard that hard-fails the build if `BEHAVIORAL_DDR` is defined; do NOT remove it. Use `make simv` (real MIG) for VCS regression and FPGA synth, `make simv_fast` (behavioral) only for boot-image sims that are wallclock-limited by MIG protocol overhead. See Common Issue #26.
- Do NOT revert the CLINT mtime prescaler in `clint_wb.sv:41-49` from ÷2 back to ÷5 unless retargeting the core clock back to 50 MHz. The DTS-advertised `timebase-frequency=10000000` is fixed; the prescaler scales the core clock down to that 10 MHz mtime tick. At 20 MHz core ÷2 = 10 MHz ✓; at 50 MHz core ÷5 = 10 MHz ✓. Both clock targets carry their own scripts (`*_50mhz.tcl` / `*_20mhz.tcl`); the RTL prescaler must match the active script's clock. See Common Issue #28.
- Do NOT remove the `set_property SEVERITY {Warning} [get_drc_checks PDRC-34]` line from the 20 MHz impl scripts. The downstream MIG MMCM's IP-customization-time `CLKFBOUT_MULT_F` was sized for 81 MHz CLKINx; constraining CLKINx to 50 ns (20 MHz) makes Vivado compute VCO=280 MHz (out of [600,1200] MHz range) and abort `route_design`. `create_generated_clock` is STA-only — physical MMCM still operates at IP defaults — so the silicon is unaffected. See Common Issue #28.
- Do NOT drop the `set_clock_groups -asynchronous {tck_clk_pin} {clk_pll_i}` line from the 20 MHz impl scripts. JTAG↔core paths are real async-handshake (synchronizers in DTM/DM RTL); analyzing them as synchronous setup/hold pulled ~7 ns of false WNS into the design rollup at 20 MHz. Same constraint is appropriate (but was less critical) at 50 MHz. See Common Issue #28.
- Do NOT use `regen_mig_100t.tcl` — it preserves the broken auto-assigned DDR2 pinout that conflicts with the Nexys A7-100T board's UART/SW/SD/CLK100MHZ pins. The replacement is `regen_mig_a7_100t_board.tcl`, which rebuilds MIG against Vivado's stock `nexys-a7-100t` board preset (correct DDR2 pinout). The old script can stay in the tree for reference but never run it. See Common Issue #29.
- Do NOT revert `src/soc/mig_7series_0/mig_7series_0/mig.prj` to `<SystemClock>Differential</SystemClock>` or `<ReferenceClock>Differential</ReferenceClock>` — the Nexys A7-100T board provides single-ended CLK100MHZ on E3 only; there is no differential clock pair and no external 200 MHz reference. The current prj `<SystemClock>Single-Ended</SystemClock>` + `<ReferenceClock>Use System Clock</ReferenceClock>` matches the board.
- Do NOT revert `mig.prj`'s `<UIExtraClocks>` from `0` back to `1` without understanding the consequence. With `1`, MIG instantiates a second MMCM (`gen_ui_extra_clocks.mmcm_i`) that mirrors the `gen_mmcm.mmcm_i` VCO-floor problem on its own outputs (ui_addn_clk_0..4). With `0`, only the unavoidable `gen_mmcm.mmcm_i` exists. See Common Issue #30.
- Do NOT try to push `pll_clk3_out` below ~43 MHz on this MIG. The downstream `gen_mmcm.mmcm_i` MMCM in the MIG infrastructure has `CLKFBOUT_MULT_F=14, DIVCLK_DIVIDE=1` fixed in the generated RTL → VCO requires CLKIN1 in [42.9, 85.7] MHz. The post-regen patch in `regen_mig_a7_100t_board.tcl` that sets `CLKOUT3_DIVIDE=65` (giving real 20 MHz silicon) lands the MMCM at VCO=280 MHz < 600 MHz floor → MMCM won't lock → SoC reset never deasserts. The 20 MHz bitstream we generated has this flaw; it programs but the core never starts. To run at 20 MHz, take Y2 (separate core clock domain + AXI CDC), not the constraint-only retarget. See Common Issue #30.
- Do NOT delete `src/soc/mig_7series_0.custom_pinout.bak/` until 50 MHz / Y2 work is stable. It's the prior (broken-pinout) MIG tree, kept as a rollback safety net. The directory is gitignored (`**/*.bak` pattern), so it's already excluded from commits.

---

## Debug History — Lessons (DO NOT REGRESS)

### Store-commit deadlock — RESOLVED
Original cause: `lsu_rob_id_o` was a shared mux. Fix: split into `lsu_st_rob_id_o = st_rob_id_o` (always comp_q head) vs `lsu_rob_id_o` (load completion path). **Never merge these.** Additional fixes: ghost-store gate (`st_in_rob = ({1'b0,st_rob_dist} < rob_n_i)`), age-ordered forwarding (`fwd_rob_id_i` w/ `bk_live & bk_older`), `already_in_comp_q` live-range check, `STORE_QUEUE_DEPTH` 4→8, `rob_n` propagation chain, `rob_head_is_store_o`. In `rob.sv`, `commit_store` output is NOT gated by `~lsu_rob_stall`; the advance signal is. Store path is correctly gated by `!comm_full` in `store_unit.sv`.

### I-Cache deadlock after ROB_FLUSH — MISDIAGNOSIS, DROPPED
Symptom (amo/ebreak hangs) was a sim-timeout artifact, not RTL. The 100T-shrink commit had shortened `tb_mig_top.sv` timeout ~16× (cycle counter → 1500us hard cap). Restored `repeat(2000000) @(posedge ui_clk)` at `tb_mig_top.sv:840`. **Do NOT change `ic_state_q == IC_IDLE` to `ic_state_d` based on the dropped narrative.** A defensive AMO-FSM flush guard was kept anyway: in `lsu_controller.sv`, on flush rising edge with `!amo_at_head_i && amo_state != IDLE`, reset `amo_state` and clear `store_in_progress`/`load_in_progress` — correct for preventing phantom AMOs holding the LSU after a flush.

### load_unit duplicate tracking across ROB wrap-around — RESOLVED 2026-05-06
Original `last_enq_rob_id` latch only cleared on flush or different incoming `rob_id`. After 32 ROB allocations the same numeric `rob_id` recurred for a fresh load, but the stale latch matched and dropped it → ROB head wedged → IF stalled → permanent deadlock. **Fix** (`load_unit.sv`): CAM scan over `ld_q[*].valid && ld_q[*].rob_id == ld_rob_id_i` PLUS a 1-cycle `last_pop_*` shadow latch (set on `do_deq`, cleared on gap or different `rob_id`). `is_duplicate = is_duplicate_cam || (last_pop_valid && (ld_rob_id_i == last_pop_rob_id))`. **Do NOT** clear `last_pop_valid` on `!ld_valid_i` alone without keeping the CAM check — during AMO `ld_valid_i = mem_read_i & ~amo_active = 0`, and a too-aggressive clear lets the AMO re-enqueue itself and infinite-loop.

### ECALL premature-exit causing div false-fail — RESOLVED 2026-05-07
Symptom: at ITER=10, `riscv_jump_stress_test` iters 1/2 reported `FAILED N matched, 1 mismatch` on a `divw`/`remu` with "5 instructions left in trace spike". Root cause: `tb_mig_top.sv` broke the wait loop the moment `ecall_mem` pulsed (ecall reaching MEM), with no wait for retire. A divu_int mid-compute (~32 cycles) was cut off, ROB head wedged on the unfinished div, ecall (younger in ROB) never retired. **Fix** (`tb_mig_top.sv:907-933`): after `ecall_mem`, enter `fork`/`join_any` waiting for `DATA_PATH.trap` (the actual retire signal) with 2000-cycle `drain_cap` safety net. Outer `sim_timeout` (2M cycles) catches genuine hangs. **Do NOT revert** to bare `if (ecall_mem) break;` then `$finish`. **Do NOT** "fix" `div_unit.sv` for this — the hardware was always correct.

### AXI crossbar — MMIO unreachable (CA11AB1EBADCAB1E) — RESOLVED 2026-05-07
Symptom: any uncached load/store from LSU's UC_AXI master to MMIO returned `0xCA11AB1EBADCAB1E` data with `resp=2'b11` (SLVERR). Latent because no riscv-dv test pokes MMIO; first surfaced on Plan E. Two stacked bugs in `src/soc/AxiInterconnect/`:
1. `axi_intercon.sv`'s `AddrMap` had only one rule (RAM stub @ 0x80000000–0x80040000), and `en_default_mst_port_i = 3'd0` disabled the default-master fallback. Unmapped → `axi_err_slv`. **Fix:** `en_default_mst_port_i = 3'b111`, `default_mst_port_i = '0` (route unmapped from any of the 3 master ports to IO slave idx 0 → `axi2wb_bridge` → wb_intercon).
2. `axi_intercon.vh` had a "Tie-off unused IO slave port" block that double-drove the same wires `axi2wb_bridge` was already driving in `soc_top.sv:899-963`. Stayed latent because the IO port was never selected (rule 1). **Fix:** removed the tie-off block — bridge is now sole driver.
**Do NOT revert** either change. The `// THIS FILE IS AUTOGENERATED` banner in axi_intercon.{sv,vh} is misleading: the regen flow is broken without these manual edits.

### LSU `uc_done_q` deadlock on back-to-back uncached MMIO — RESOLVED 2026-05-07
Symptom: with the AXI fix in place, MMIO completed individually but the pipeline wedged on the *second* uncached op when MEM was tightly packed. Repro: `clint_mtime_bne` (3 lwu's + backward bne); ROB stuck with two never-completing loads. Root cause in `data_path.sv` `uc_done_q`: clear was `~uc_raw_rd_req & ~uc_raw_wr_req`, requiring MEM-stage `core_mem_read`/`mem_write_mem` to drop. Drops naturally between ops in light tests, but back-to-back uncached loads with no bubble keep `core_mem_read=1` continuously → `uc_done_q` clamps to 1 → next UC fire never happens → deadlock. **Fix:** latch `uc_busy_rob_id_q <= rob_id_mem` on `uc_fire_now` (UC_IDLE → fire), then add a third clear branch: `uc_done_q && (rob_id_mem != uc_busy_rob_id_q) → uc_done_q <= 0`. MEM advancing to a new rob_id releases the gate even with `core_mem_read` still high.
**Do NOT** consolidate the rob_id latch into the FSM block (`uc_state_q == UC_IDLE` case) — creates a multi-driver. Latch in the same `always_ff` as `uc_done_q`. **Do NOT** revert to the simple two-branch clear.

### `mip_reg[5]` (STIP) software-write was dead code — RESOLVED 2026-05-07
Surfaced by writing `mideleg5_timer_smode_test`. `csr_file.sv:381` declared `mip_STIP` as a software-writable storage updated by `csrrw/s/c mip`, but `mip_reg[5]` was hardwired only to `irq_s_timer_ff` (CLINT-driven, demuxed via `mideleg[5]`). Software writes to mip[5] from M-mode therefore had no observable effect — OpenSBI's MTIP→STIP promotion (clear MTIP via mtimecmp, set STIP via mip-write) wouldn't deliver the S-timer interrupt. **Fix:** mirror `mip_reg[9]` (SEIP): `mip_reg[5] = irq_s_timer_ff || mip_STIP`. A1 still passes either way (mtime ticks at reset, MTIMECMP=0 makes MTIP=1 from cycle 1, mideleg[5]=1 demuxes); the fix matters for software-only STIP (OpenSBI flow). regression 7/7 PASS after.

### load_unit asymmetric flush handling — RESOLVED 2026-05-07
`load_unit.sv`'s `flush_i` handler only reset `last_pop_rob_id`/`last_pop_valid`; `head_ptr`/`tail_ptr`/`count`/`ld_q[*].valid` were untouched. `store_unit` had had selective comp_q flush since the comp_q rework, so the mismatch was a known-correctness gap that no riscv-dv test exercised. **Fix:** mirror the store_unit pattern — added `flush_rob_id_i` + `rob_head_i` ports, computed `ld_flush_mask` (entries with `(rob_id - rob_head_i) > (flush_rob_id_i - rob_head_i)` are younger than the flush point), gated `do_enq` with `~flush_i`, applied mask + count/`tail_ptr` rollback in a flush block AFTER the case statement (last-write-wins). **Bisected:** this fix alone did NOT unblock `clint_mtime_bne` — the actual hang was the `uc_done_q` issue. Keep the flush fix anyway for correctness on speculation-heavy code (boot, where MMIO + branches mix). **Do NOT** revert the gating of `do_enq` with `~flush_i` (without it, a wrong-path load slips into the queue the same cycle as the flush).

### `STALE_*_BLOCKED` debug-print width-promotion bug — FIXED in `dcc2505`
At `tb_mig_top.sv:871-895`, the print recomputed `(rob_id - head) < num_entries` inline; Verilog widened to the comparison's max width (6b from `num_entries`), wrapping differently than the rtl guard at `rob.sv:295-299` (explicit 5b `*_rob_dist` wires). Result: print fired on every normal completion where `rob_id < head` numerically (post-wrap). Fix references `rob_inst.{mul,div}_rob_dist` directly. **Do NOT revert** to inline subtraction.

### Verilator regression brought up — RESOLVED 2026-05-07 (branch `verilator_fix`)
Three independent bugs hidden behind each other gated the Verilator path; all now fixed.

(1) **Build broken silently:** `data_path.sv` was refactored to instantiate `l2_cache_outport` externally and unconditionally wire `l2_cache.mem_out_*`, but `l2_cache.sv` only exposed those ports under `USE_MIG_DDR2`. VCS regression (always defines `USE_MIG_DDR2`) was unaffected; Verilator (no MIG) couldn't build. Fix: drop the `USE_MIG_DDR2` ifdef in `l2_cache.sv` — `mem_out_*` always exposed, internal `l2_cache_outport` instance removed (now lives in `data_path.sv` for both paths). Plus `verilator.f` was missing 7 axi2wb_bridge files and `l2_cache_core_vipt.sv` (the latter excluded with a stale "not used by 32-bit I-cache" comment, but `l2_cache.sv` instantiates it for D-cache).

(2) **Test executes but registers stay 0 / no trace emitted:** `axi_mem_slave_inst` in `soc_top.sv` was 64KB. riscv-dv's `link.ld` puts `.text @ 0x80000000` and `.data @ 0x80020000` — under 16-bit address mask both map to offset 0. Data writes corrupt instructions; PC advances through garbage, ROB never allocates valid entries, no commits, no `trace_core_*.log` produced. Fix: `MEM_BYTES = 1<<18` (256KB) so `0x80000000` → 0 and `0x80020000` → `0x20000` are distinct. See Common Issue #16.

(3) **`riscv_ebreak_test` fails 4/10 with `mstatus` SXL/UXL mismatch:** Spike returns `mstatus[35:32] = 4'b1010` on RV64 (SXL=2, UXL=2 per spec — XLEN=64 markers); `csr_file.sv` had no SXL/UXL bits in `mstatus_reg`, returning 0. Fix: OR-in `64'h0000_000a_0000_0000` on the mstatus read path. Same RTL gap was always present in VCS path too — older test seeds (`out_2026-04-16`) just didn't `csrr mstatus` enough to expose it. See Common Issue #17.

Result: 7 tests × 10 iters = 70/70 PASS, end-to-end ~90s with VCS-generated `.S` files. Pyflow self-generation was attempted (multiple try/except fallbacks for pyvsc 0.9.4 compat) but abandoned — the constraint relaxations can produce infinite-loop assembly that hangs Spike (saw 100+ GB trace dumps before disk fill). Use VCS-generated `.S` files; see Common Issue #18.

### Synthesis (Nexys A7-100T, branch `lsu_amo_issue`)
ROB_DEPTH 64→32; LSU queue depths 4 (defaults still 8 — change `LOAD_QUEUE_DEPTH`/`STORE_QUEUE_DEPTH` if needed); `ZIHPM_SUPPORTED=0`, `COUNTERS=12'd4`; crypto/PQC disabled in `filelist.f`/`verilator.f` (but `crypto_bitmanip_lib.sv` kept — `alu.sv` needs it unconditionally); `+define+crypto`/`+define+pqc` commented out. PMP_ENTRIES still at 64 in main branch — reducing to 16 needs `csr_file.sv` array edits (see `synthesis_100t.md` and the `fpga_test` workstream below).

---

## FPGA 50 MHz Timing Closure — `fpga_test` workstream

**Goal:** close 50 MHz core clock on Nexys A7-100T (XC7A100T-CSG324-1). Uses MIG DDR2 + AXI64 + ID=6 + ROUND_ROBIN.

### Scripts at repo root
- `run_synthesis.tcl` — non-project synth (Vivado 2018.2, MIG 4.1).
- `regen_mig_100t.tcl` — headless MIG regeneration. Patches `mig.prj`'s `<TargetFPGA>` to `xc7a100t-csg324/-1`, then `create_ip mig_7series` with `XML_INPUT_FILE` = patched prj. Backup of original 50T tree at `src/soc/mig_7series_0.50t.bak/`. Run-time ~18 s.
- `run_impl_50mhz.tcl` — opens synth dcp, applies 50 MHz override (see below), runs opt → place → phys_opt → route.
- `run_synth_then_impl_50mhz.tcl` — full flow in one Vivado call (sources `run_synthesis.tcl`, then impl tail).
- `retime_50mhz.tcl` — STA-only override on existing dcp (no impl).

### Diagnostic helpers in `tcl_scripts/`
Open synth dcp + introspect; not on the impl flow path — kept for future part-bring-up debugging:
- `probe_clocks.tcl` — list all clock objects + every property on the first one. Used to discover that 2018.2's clock object exposes `SOURCE_PINS` (plural), not `SOURCE_PIN`.
- `probe_sites.tcl` — list every valid `PHASER_OUT_PHY` / `PHASER_IN_PHY` / `PHY_CONTROL` / `PHASER_REF` site on the part. Use this when a placer error says "is not a valid site name" to find what's actually available.
- `probe_phaser.tcl` — list every Phaser cell instance + its current LOC. Reveals which 4lanes_X cells failed to bind.
- `probe_ddr2_banks.tcl` — DDR2 port → IOBANK mapping. Shows which bank (34/35) each `ddr2_dq*`/`ddr2_dqs_*`/`ddr2_addr*` lands in, so you can correlate to PHASER X-column.
- `probe_post_xdc.tcl` — open synth dcp, `read_xdc` the MIG XDC, then re-check LOC bindings. Used to confirm that re-reading XDC against an already-synthesized netlist binds the previously-failed LOCs.
- `probe_post_opt.tcl` — same as above but also runs `opt_design` to confirm LOC properties survive optimization.

### MIG was generated for 50T silicon
`mig.prj:11 TargetFPGA = xc7a50ti-csg324/-1L`. Same package, but PHASER/PHY_CONTROL site coords differ between 50T and 100T silicon. The original synth flow accepted invalid sites silently because synth doesn't validate sites; place_design errored with `[Place 30-370] An unconstrained Phaser instance has been found`. Fix = run `regen_mig_100t.tcl`. New XDC produces valid `X1Y7..Y11` sites (was `X1Y0..Y7`). **Do NOT regress** — regenerate any time the part target changes.

### 50 MHz override
`run_impl_50mhz.tcl:61-71`: MIG PLLE2 CLKOUT3 natively gives `ui_clk` ≈ 81 MHz (CLKOUT3_DIVIDE=16, sys_clk_p=325 MHz). Override the master clock `pll_clk3_out` via `create_generated_clock -multiply_by 2 -divide_by 13` from `sys_clk_p` (325 × 2/13 = 50 MHz). The auto-derived `clk_pll_i` inherits 20 ns. Note: `set_property PERIOD` is read-only on auto-derived clocks; this is the only working workaround in 2018.2.

`opt_design -directive Default` hangs in Power Optimization Task ("Vector-less Activity Propagation" → "ODC optimizations" never returns; observed 30+ min stuck). Use `-directive RuntimeOptimized` to skip Pwropt. Logical opt itself is ~25 s.

### LUT/timing reductions applied (2026-05-08)

| Change | File | Impact |
|---|---|---|
| `LOAD_QUEUE_DEPTH=8 → 4` | `src/soc/core/lsu/lsu.sv:5` | n/a (was already 4) |
| `STORE_QUEUE_DEPTH=8 → 4` | `src/soc/core/lsu/lsu.sv:6` | −3,766 LUTs (89.7% → 83.8% post-synth) |
| `PMP_ENTRIES=64 → 16` | `src/soc/core/rv64gc/config.vh:139` + `csr_file.sv` array sizes (`pmpaddr_read_view`, `pmpaddr_reg`, `PMPnCFG` all `[0:15]`) and loop bounds (`< 64` → `< 16`, `< 63` → `< 15`); `pmpcfg_reg`/`pmpcfg_wr_mask` kept at `[0:7]` (CSR addressing decodes PMPCFG0..14); `pmpaddr_n` kept 6-bit, gated `< 16` and explicit `[3:0]` slice on array indexing | further LUT reduction |
| Synth directive `AreaOptimized_high` → `default -retiming` | `run_synthesis.tcl:393-403` | Halved logic depth on critical path (53.3 ns → 38.2 ns, 51 → 45 levels). Synth ran 5× faster (820 s vs ~5640 s on AreaOptimized) due to less aggressive area exploration. |

### Result trajectory @ 50 MHz target

| Run | Synth dir | LSU depth | PMP | Post-route WNS | LUT util | Total flow |
|---|---|---|---|---|---|---|
| baseline | AreaOpt_high | 4/8 | 64 | placer failed (slice deficit) | 89.7% | n/a |
| (2) | AreaOpt_high | 4/4 | 64 | **−33.457 ns** | 81.5% | 232 min |
| (3) | default+retiming | 4/4 | **16** | **−18.579 ns** | **73.1%** | **41 min** |

Each step ~5 ns of slack improvement. **Achievable Fmax** post-route on (3) ≈ 1/38.2 ns ≈ 26 MHz. BRAM stuck at 134/135 across all runs (cache structure unchanged). Reducing L2 cache ways further needs cache-config changes.

### Worst path (post-route, run 3)
45 logic levels, 38.2 ns delay (6.7 ns logic + 31.5 ns route). The chain crosses **5 module boundaries in one cycle**: `load_unit` → `lsu_controller` → `hptw` → `dmmu/tlb` → `rob`. Origin is `head_ptr_reg[0]_replica/Q` (load_unit head_ptr fans out 104+ nets), endpoint is `rob_entries_reg[8][pc][56]/CE` — the wrong-path-flush enable in `rob.sv:249` driven by `(pc_sel_mem | sfencevmaM | fenceiM | exception_mem | trap_mret_mem | trap_sret_mem) && !trap_flush_prev`. Structural bottleneck: MMU/TLB exception encode → ROB writes the whole entry on flush.

### Architectural fix plan (next workstream)

**Goal:** insert 1 pipeline-register stage in the LSU→HPTW→TLB→ROB chain. Target: post-route WNS ≥ −5 ns at 50 MHz, so subsequent place/route directive tuning closes timing.

**Cut location: `lsu_controller` → `hptw` interface.** Register the request signals going from LSU into the MMU/HPTW so HPTW state-update and TLB lookup happen 1 cycle later. This breaks the ~half-way point of the 45-level chain.

**Files to touch (in order):**
1. `lsu/lsu_controller.sv` — wrap `inport_wr_m_q` / `core_mem_write` / `mem_addr_m_q` / `inport_paddr_m_q` outputs to MMU in flopen/flopr registers gated by `mem_valid`-class enable. Add 1-cycle delay between LSU controller decision and HPTW seeing it.
2. `data_path.sv` ~line 1455 (LSU↔MMU connection) — optionally hoist the new pipeline regs to data_path level if inserting them inside lsu_controller breaks too many internal users.
3. `mmu/hptw.sv:152` (`PTEReg`) and `:278` (`WalkerStateReg`) — verify the FSM tolerates inputs arriving 1 cycle later; `IDLE` → `L0_ADR` transition shouldn't depend on a same-cycle handshake.
4. `lsu/load_unit.sv:109-119` — convert the `always_comb` muxing `ld_q[head_ptr]` to outputs into a registered "head_view" struct that captures `ld_q[head_ptr]` 1 cycle behind. Downstream consumers stay the same.
5. `rob/rob.sv:249-265` — wrong-path-flush write-enable. ROB will allocate a few extra wrong-path entries before the flush arrives; verify `exception_inflight` (`data_path.sv:2457`) still suppresses CSR writes correctly with the extra cycle.

**Regression test plan (after each step):** Verilator sanity (`make -f verilator.mk`) → riscv-dv 7/7 ITER=1 → riscv_mmu_stress_test (most likely regression vector — exercises HPTW + TLB heavily). Confirm AMO + exception causes (0,2,3,4,5,6,7,11) still trigger correctly.

**Risks / DO NOT do:**
- Do NOT register ROB-internal signals — `rob.sv` is already commit-ordered.
- Do NOT register anything that breaks EXE → MEM forwarding paths (multi-stage mul, ROB-rs1/rs2 forwarding) — those are intentionally combinational.
- Do NOT restructure HPTW into a different FSM topology — only add an input-register stage.
- The `head_ptr` register itself must NOT be re-pipelined in load_unit (breaks duplicate-detection — see Common Issue #13).

**Stop conditions:** if post-route WNS lands worse than −10 ns after registering the LSU→HPTW interface, the second cut should be at the **TLB → exception_encoder** output (register `exception_mem` and the TLB pa output with one cycle delay). Don't do both cuts speculatively — measure first.

---

## Build and Simulation

### VCS (primary)
```bash
cd src && make            # build + run
make simv                 # build only
make run_simv             # run existing simv
make simv_synth           # post-synthesis sim
make kill                 # kill running sims
```

### Verilator
```bash
cd src && make -f verilator.mk           # build + run (just Vtb_top, no test)
make -f verilator.mk build_verilator_sim
make -f verilator.mk run
make -f verilator.mk clean
```

**Verilator full regression — 70/70 PASS at ITER=10** (branch `verilator_fix`).

**Default path: rvgen** — pure-Python generator, ~52s end-to-end, no constraint
solver, no infinite-loop assembly. One-shot setup, then a single `make all`:
```bash
# 0) One-time: clone + venv + apply our patches.
bash rvgen-patches/setup.sh
# 1) Build Vtb_top (needed once per RTL change).
cd src && make -f verilator.mk build_verilator_sim
# 2) Run regression. RVGEN=1 is the default when VERILATOR=1.
cd ../riscv-dv && make all VERILATOR=1 ITER=10 OUT_DIR=$(pwd)/out_$(date +%F)
```

**Fallback path: VCS-staged `.S` files** — older approach, ~90s, used if rvgen
is unavailable. Stage `.S` files from a VCS regression and run from
`compile_tests` onward:
```bash
cd src && make -f verilator.mk build_verilator_sim
cd ../riscv-dv && rm -rf out_2026-MM-DD && \
  for t in riscv_arithmetic_basic_test riscv_jump_stress_test riscv_loop_test \
           riscv_rand_jump_test riscv_mmu_stress_test riscv_ebreak_test riscv_amo_test; do
    mkdir -p out_2026-MM-DD/$t/asm_test
    cp /mnt/storage/hammad/Concordia-2/riscv-dv/out_2026-04-16/$t/asm_test/${t}_*.S \
       out_2026-MM-DD/$t/asm_test/
  done
make compile_tests spike_gen build_sim sim trace format_csvs compare summarize \
     VERILATOR=1 ITER=10 OUT_DIR=$(pwd)/out_2026-MM-DD \
     TEST_LIST="riscv_arithmetic_basic_test riscv_jump_stress_test riscv_loop_test \
                riscv_rand_jump_test riscv_mmu_stress_test riscv_ebreak_test riscv_amo_test"
```

**Pyflow path (`VERILATOR=1 RVGEN=0`)** — kept for reference but NOT recommended
(see Common Issue #18 — pyvsc 0.9.4 produces non-terminating assembly).

Tooling: `~/local/bin/verilator` (5.028), `/opt/riscv/bin/spike`,
`/opt/riscv/bin/riscv64-unknown-linux-gnu-gcc`, `riscv-dv/.venv` (pyvsc, pandas,
bitstring — symlink to other worktree's venv); `rvgen/.venv` is python 3.11
bootstrapped by `rvgen-patches/setup.sh` via `uv`.

### riscv-dv full regression
```bash
cd riscv-dv
make all                                  # dv_gen → build_simv → sim → trace → compare → summarize
make all CUSTOM=1 ASM_TEST=path/to/test.S
make asm_to_hex ASM_TEST=...
make run_hex ASM_TEST=...                 # ASM → hex → VCS (no Spike)
make only_compare
make resim                                # rebuild simv + re-run existing tests
```

Configurable in `riscv-dv/Makefile`: `TEST_LIST`, `ITER`, `SEED`, `SIM_DEBUG` (default 0), `DUMP_VCD` (default 0; ~3-5x runtime), `ISS_TIMEOUT` (default 300s), `POST_SYNTH=1`/`POST_ROUTE=1`.

**Parallel sim flow** (`a537a3a`): each `(test,iter)` gets `$(OUT_DIR)/<test>/sim_scratch_<i>/` with symlinks to `simv`+`simv.daidir` plus per-test hex. All sims `&` then `wait`; 70 simvs at ITER=10 ≈ 32 min on 72-core. daidir is symlinked (safe under current flag set; if `-debug_all`/`-kdb`/`-cm` re-added, daidir becomes writable → need per-test copies). Hardened against stale CSV poisoning.

**Triage one failing seed without nuking regression:**
```bash
make all CUSTOM=1 ASM_TEST=custom_tests/failed_tests/<test>.S OUT_DIR=$(pwd)/out_<unique>
```
The `clean` inside `make all` only wipes `$(OUT_DIR)`.

### Lightweight regression (`src/c2.mk`)
```bash
cd src && make -f c2.mk all
make -f c2.mk only_compare
make -f c2.mk summarize
```

### JTAG
```bash
cd src
make simv          # T1
make openocd       # T2
make run_gdb       # T3 (edit GDB_ELF in Makefile)
```

### Plan E/F runner
`riscv-dv/custom_tests/plan_e/run_test.sh <name> [+plusargs...]` — compiles ASM → hex via `riscv64-unknown-linux-gnu-gcc`, copies to `src/tb/{inst,data}_formatted.hex`, runs `./simv` directly (no make-driven simv rebuild), greps `reg_file[03]` for gp. Output to `riscv-dv/out_plan_e/<name>.simlog`. Pass = `gp=1`.

---

## Architecture

### Core Pipeline (`src/soc/core/`)
5-stage with OOO: IF (fetch via MMU) → ID (decode, ROB alloc, regfile read) → EXE (ALU, branch, mul/div) → MEM (LSU via MMU/cache) → WB (in-order ROB commit).

Key files: `rv64imac_top.sv`, `data_path.sv` (~1500 lines, central wiring hub), `control_unit.sv`, `pipeline_controller.sv`, `forwarding_unit.sv`, `hazard_controller.sv`.

### ROB (`src/soc/core/rob/`)
Default 64 entries. Tracks completion/exceptions/redirects. Operand forwarding via `rob_rs1_data`/`rob_rs2_data`. `rst.sv` = Register Status Table.

### LSU (`src/soc/core/lsu/`)
Queue-based OOO: Load Queue (8) + Store Queue (8). Store-to-load forwarding (`st_fwd_hit`). `amo_unit.sv` for LR/SC + AMO ALU. AMO FSM in `lsu_controller.sv`: IDLE → AMO_DRAIN → AMO_LOAD → AMO_COMPUTE → AMO_STORE_WRITE → AMO_COMPLETE.

### MMU/TLB (`src/soc/core/mmu/`)
`mmu.sv` (top), `hptw.sv` (Sv39/Sv48 walker), `tlb/tlb.sv` (LRU), `pmpchecker.sv`/`pmachecker.sv`. Generic library in `src/soc/core/generic/`.

### Cache
`l2_cache.sv`/`l2_cache_axi.sv`, `l2_cache_core.sv`/`l2_cache_core_vipt.sv`, `data_mem_cache.sv`. 32-bit variants exist for legacy.

### Forwarding/hazards
EXE→EXE, MEM→EXE, WB→EXE, ROB-based, multi-stage mul (`mul_rd_stage2/3/4`), LSU store-to-load. Stalls: load-use, ROB full, LSU queue full, mul/div busy, `div_hazard`.

### Mul/Div
`mul_unit.sv` multi-cycle w/ stage forwarding; `div_unit.sv` iterative w/ busy/ready handshake. Both signal ROB.

### SoC (`src/soc/`)
- `soc_top.sv` (~1000 lines), `nexys_a7_fpga_top.sv` (FPGA wrapper), `io_mux.sv`.
- Interconnect: `WishboneInterconnect/wb_intercon.sv`, `AxiInterconnect/axi_intercon.sv` (PULP crossbar), `axi2wb_bridge`.
- Peripherals (`uncore/`): GPIO, UART, SPI+flash, I2C, CLINT, PLIC, PTC.

### Debug (`src/soc/debug/`)
RISC-V Debug Module + JTAG: `dtm.sv` → `dm.sv` → core; `core_dbg_fsm.sv`. OpenOCD via SimJTAG.

### Crypto (optional, `+define+crypto`/`+define+pqc`)
`crypto/crypto_unit.sv` (AES, bitmanip), `pqc/pqc_top.sv` (Montgomery mul).

---

## Testbench

- **`src/tb/tb_mig_top.sv`** — actual sim top (used by `make resim`/VCS). All `SIM_DEBUG` `$display`s live here.
- `src/tb_top.sv` — legacy, NOT used by riscv-dv flow.
- `tb/core_logger.sv`, `tb/tracer.sv` (`+define+tracer`), `tb/SimJTAG.sv/cc`.

### Trace verification
Sim → `trace_core_00000001.log` → `scripts/core_log_to_trace_csv.py` → CSV; Spike → `scripts/spike_log_to_trace_csv.py`; `scripts/instr_trace_compare.py` compares; `scripts/regression_summary.py` summary.

### Active SIM_DEBUG prints in `tb_mig_top.sv`
- `ROB_FULL_STUCK[0..3]` + `LSU_FULL` — `rob_inst.num_entries == 32`.
- `MEM_STAGE` — full MEM-stage gating dump on ROB full.
- `LOST_OP` — in-MEM load/store with `mem_read_i=mem_write_i=0` and no exception.
- `ROB16_MEM` — instance-targeted trace.
- `STALE_DIV_BLOCKED`/`STALE_MUL_BLOCKED` — uses `rob_inst.{mul,div}_rob_dist` directly.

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
| `MAX_MEM_ASSOC` | DDR2 model uses SystemVerilog associative-array sparse storage (boot sims) |
| `MAX_MEM` | DDR2 model uses flat 256 MB reg array (slow on long workloads) |
| `BEHAVIORAL_DDR` | (Plan F C2, sim-only) replace MIG with behavioral AXI memory |
| `POST_SYNTH`/`POST_ROUTE` | Post-syn/route sim |

---

## Common Issues and Gotchas

1. **64-bit transition** — core was RV32 → RV64. Some legacy 32-bit comments may exist.
2. **ROB integration** — OOO complete, in-order commit. Always check ROB state.
3. **LSU queue depths** — 8/8 default. Adjust `LOAD_QUEUE_DEPTH`/`STORE_QUEUE_DEPTH`.
4. **Forwarding paths** — ROB-based, multi-stage mul, LSU store-to-load. Check all when debugging.
5. **Memory alignment** — handled by `load_bsel_decoder.sv` and `store_unit.sv`.
6. **Cache data timing** — `inport_data_rd_o` is combinational, NOT stable post-ack. Latch on ack cycle.
7. **`dummy_ack` in `data_path.sv`** — bridges LSU↔cache (not direct `mem_ack_mem`).
8. **Wishbone timing** — peripherals may take multiple cycles; check `mem_ack`/`stall_pipl`.
9. **Store unit queues** — `comp_q` (speculative) flushed on pipeline flush; `comm_q` (committed) NOT flushed.
10. **AMO stores** — bypass store queue via direct memory write (`amo_store_issue_o`); NOT through comp_q.
11. **`lsu_rob_id_o` vs `lsu_st_rob_id_o`** — keep separate. `lsu_rob_id_o` = load/AMO completion; `lsu_st_rob_id_o = comp_q[head].rob_id` (commit_store check). **Never merge.**
12. **`commit_store` requires `lsu_st_comp_valid`** — `= !comp_empty`. Empty comp_q with store at ROB head → deadlock. AMOs complete via `complete` bit (NOT `commit_store`); they need `is_store=0` OR `complete=1`.
13. **load_unit duplicate detection** (`load_unit.sv`) — CAM over `ld_q[*].valid && ld_q[*].rob_id == ld_rob_id_i` PLUS `last_pop_*` shadow latch. **Do NOT** revert to stateful `last_enq_rob_id` (suppresses fresh loads after ROB wrap-around). **Do NOT** clear `last_pop_valid` on `!ld_valid_i` alone without keeping the CAM (during AMO `ld_valid_i=0` and a too-aggressive clear lets the AMO re-enqueue and infinite-loop).
14. **Test-end detection requires waiting for trap, not just `ecall_mem`** (`tb_mig_top.sv:907-933`) — `ecall_mem` pulses when ecall reaches MEM, NOT when it retires. After breaking on `ecall_mem`, enter `fork`/`join_any` waiting for `DATA_PATH.trap` with 2000-cycle cap. **Do NOT revert** to bare `if (ecall_mem) break;` then `$finish` — cuts off in-flight multi-cycle ops (esp. div_unit ~64 iter on signed 64-bit), wedges ROB, ecall never retires → phantom FAILED with "5 instructions left in trace spike".
15. **`STALE_*_BLOCKED` width-promotion** (`tb_mig_top.sv:871-895`) — print uses `rob_inst.{mul,div}_rob_dist` directly to mirror rtl guard at `rob.sv:295-299`. **Do NOT revert** to inline `(rob_id - head) < num_entries` (Verilog widens to 6b, wrapping differently).
16. **AXI crossbar default-master must be ON for MMIO** (`axi_intercon.sv` xbar instance + `axi_intercon.vh`) — `en_default_mst_port_i=3'b111`, `default_mst_port_i='0`, AND the IO-port tie-off block in the .vh is removed. Without all three, uncached MMIO returns `0xCA11AB1EBADCAB1E` + SLVERR from `axi_err_slv`.
17. **Uncached LSU re-fire gate is rob_id-aware** (`data_path.sv` UC FSM) — `uc_done_q` clears on (a) no-MMIO-in-MEM OR (b) `rob_id_mem != uc_busy_rob_id_q`. The rob_id latch must live in the same `always_ff` as `uc_done_q` (gated on `uc_fire_now`); placing it in the FSM `case` block creates a multi-driver. Without this, back-to-back uncached ops deadlock when MEM stays packed.
18. **load_unit selective flush mirrors store_unit** — `flush_rob_id_i`+`rob_head_i` plumbed in, `ld_flush_mask` computed by age, `do_enq` gated with `~flush_i`, count/tail_ptr rolled back AFTER the enq/deq case (last-write-wins). Mirrors `store_unit.sv:556-569`. **Do NOT** drop the `~flush_i` gate on `do_enq` — without it, a wrong-path load slips into the queue the same cycle as the flush.
19. **`mip[5]` (STIP) takes both CLINT-driven AND software-set** — `csr_file.sv:450` is `mip_reg[5] = irq_s_timer_ff || mip_STIP`. Software write to mip[5] from M-mode (CSR addr 0x344) updates the `mip_STIP` flop, which OR's into mip_reg[5]. Mirrors mip_reg[9] (SEIP). **Do NOT** revert to `irq_s_timer_ff` only — OpenSBI's MTIP→STIP promotion path needs the software-set bit.
20. **AXI RAM rule covers full DRAM** — `axi_intercon.sv` `AddrMap` is `start=0x80000000, end=0x88000000` (128 MB). Uncached LSU accesses to DRAM (rare in regression but standard for OpenSBI scratch/stack/spinlocks) route to the MIG slave through the RAM rule. **Do NOT** narrow back to `0x80040000` — OpenSBI's hartid spinlock at PA `0x80040008` immediately faults.
21. **MENVCFG CSR address is 0x30A in RV64** — `csr_file.sv:179` `ADDR_MENVCFG = 12'h30A`. Privileged spec puts `menvcfg` at 0x30A (RV64) and `menvcfgh` at 0x31A (RV32 high-half). Assemblers emit `csrs menvcfg, …` as csrs 0x30A — using 0x31A turns every menvcfg access into illegal-instruction. **Do NOT** revert to `12'h31A`.
22. **`axi_mem_slave_inst` size in non-MIG path** (`soc/soc_top.sv:671`) — `MEM_BYTES = 1<<18` (256KB), NOT 64KB. riscv-dv `link.ld` puts `.text @ 0x80000000` and `.data @ 0x80020000`. Under a 16-bit address mask (64KB mem) both alias to offset 0 — data writes corrupt instructions, sim runs to cycle cap with empty registers and no trace. Only affects Verilator/non-MIG path; VCS uses MIG DDR2 model, unaffected. **Do NOT shrink** below 256KB.
23. **`mstatus[35:32]` SXL/UXL hardwire** (`csr_file.sv:940`) — RV64 hardwires SXL[33:32]=2 and UXL[35:34]=2. `mstatus_reg` itself doesn't track these; OR-in `64'h0000_000a_0000_0000` on the `ADDR_MSTATUS` read path so Spike-vs-core compare matches. **Do NOT remove** — without it `riscv_ebreak_test` fails 4/10 with `mstatus` mismatches on `csrr` reads.
24. **Pyflow generation is NOT self-sufficient under pyvsc 0.9.4** (`riscv-dv/pygen/`). Multiple constraint-solver compat issues; `riscv-dv/pygen/pygen_src/{riscv_amo_instr_lib,riscv_callstack_gen,riscv_instr_stream,riscv_asm_program_gen}.py` and `test/riscv_instr_base_test.py` carry try/except fallbacks + recursion-limit bump (50k). Even with those, **pyflow constraint relaxations can produce semantically-broken assembly** — infinite loops in pyflow-generated tests have hung Spike for 1+ hours each, dumping 100+ GB trace logs. **Workflow:** prefer rvgen (`RVGEN=1`, default — see #25); fallback to VCS-staged `.S`. If you DO use pyflow, wrap Spike with `timeout 60`.
25. **rvgen is the default Verilator generator** (`riscv-dv/Makefile`, `RVGEN=1` when `VERILATOR=1`). Pure-Python (PyYAML only), needs Python 3.11+ — `rvgen-patches/setup.sh` bootstraps via `uv`. Two patches under `rvgen-patches/`: (a) `rv64imac.yaml` user target (rvgen ships `rv32imac` + `rv64imc`/`rv64imcb` separately but no `rv64imac` — supplied as a YAML user target with `support_unaligned_load_store: true` matching the core); (b) `0001-amo-streams-distinct-base-dest.patch` — `LrScInstrStream.build()` allowed `dest == base`, letting the LR clobber its own address register; the following SC then took a misalign/access fault on the loaded data used as an address. Confirmed on `riscv_amo_test_0` ITER=10 — fixed by drawing `dest`/`status` from `pool \ {base}`. **Do NOT** drop the patch or remove the rv64imac yaml; the upstream `rvgen` repo has neither.
26. **`+define+BEHAVIORAL_DDR` is SIM-ONLY** (Plan F C2). Build with `make simv_fast` (VCS) or rebuild Verilator (`tb_mig_top` is now the unified top); the SoC's MIG branch swaps `mig_7series_0` for `axi_behavioral_mem` (sparse assoc-array storage, fake clocks, calib counter). FPGA synthesis MUST use real MIG. The three flow tops: VCS → `tb_mig_top`; Verilator → `tb_mig_top` (unified, with `+define+USE_MIG_DDR2 +define+BEHAVIORAL_DDR` in `verilator.f`); FPGA synth → `soc_top_synth_wrapper`. The `` `ifdef BEHAVIORAL_DDR → `error `` guard lives at file scope in `soc_top_synth_wrapper.sv`. The `axi_mig_id_adapter` masks AXI addresses with `0x07FFFFFF` before they reach the MIG/behavioral mem — preload at offset 0x0 (not 0x80000000) when writing `DUT.u_behavioral_mem.mem` from the TB.
27. **Verilator + tb_mig_top unification — known scheduler quirks** (sim-only, gated by BEHAVIORAL_DDR). Verilator's `--timing` scheduler has several rough edges that surface only when the testbench has rich timing constructs:
    - **`always @(*) sig <= #(N) ...` with N=0** codegens to `while(1) { co_await delay(0); ... }` — tight-loops at t=0, sim never advances. Manifests as Vtb_mig_top running at 100% CPU with no output. The PCB-trace-delay `always @(*)` blocks at `tb_mig_top.sv:233-254` are gated `\`ifndef BEHAVIORAL_DDR` because their delays evaluate to 0 (only matter for the real DDR2 timing model). Same gate covers the `ddr2_model` instance + `WireDelay` instances + `preload_ddr2`/`preload_file` task bodies (those reference hierarchical `mem_rnk[].mem.gen_mem[].u_comp_ddr2` scopes that don't exist under BEHAVIORAL_DDR).
    - **`disable fork` and `disable <fork_label>` both broken.** `disable fork` codegens as a tight `while(1) { call_inner(); }` outer wrapper. `disable <begin_label>` where the label is on a fork-spawned begin is rejected at elab as "isn't underneath a begin with name". **Workaround:** rewrite `fork ... join_any; disable fork;` as a single polling loop with explicit timeout counters (see `calib_phase` and `test_end_phase` in `tb_mig_top.sv`).
    - **X-init in poll predicates:** `init_calib_complete` is X at t=0; `!X = X` is treated as false → `while (!sig && cnt > 0)` exits immediately. **Use `sig !== 1'b1`** (4-state comparison) instead of `!sig` in any poll waiting for an asserted signal under Verilator.
    - **`force` on unpacked array elements** (`force reg_file[N] = ...`) codegens `VlUnpacked &/~` ops that don't C++-compile. Boot-mode a0/a1 register force at `tb_mig_top.sv:580` is gated `\`ifndef VERILATOR`.
    - **`SIM_DEBUG` block has bitwise ops on unpacked `rob_entries` array** — same VlUnpacked codegen failure. Disabled in `verilator.f` (`# +define+SIM_DEBUG` commented out).
    - **`automatic int idx = expr;` inside fork-nested for loop** triggers Verilator V3Task internal error. Hoist the declaration: `int idx; for (...) idx = expr;`.
    - **`repeat(N) @(posedge clk)` inside fork branches** triggers a LIFETIME warning on the implicit `__Vrepeat` counter. Replace with explicit `while (cnt > 0) begin @(posedge clk); cnt--; end`.
    - Calibration completes in ~50 cycles under BEHAVIORAL_DDR vs MIG's ~32k cycles → tests with hardcoded `+plic_inject_at=N` tuned for MIG timing may need a smaller N under BEHAVIORAL_DDR (saw `plic_irq_inject_test` claim returning 0 with the original 6000).
28. **20 MHz FPGA retarget — STA closes but silicon doesn't run** (2026-05-11). Spec: `RTL_CHANGES_REQUIRED_20MHZ.md`. The retarget _looks_ closed (post-route WNS positive) but the bitstream does **not** function on hardware — see Common Issue #30 for why. Below is the lessons-from-trying list; the actual working path is Y2 (separate core clock + CDC at the AXI bridge), not the constraint-only retarget documented here.
    - **PLL ratio**: `create_generated_clock` for `pll_clk3_out` is mult=4 div=65 from `sys_clk_p` (325 MHz × 4/65 = 20 MHz, period 50 ns; VCO = 1300 MHz in [800, 1600]). The 50 MHz target's mult=2 div=13 doesn't scale.
    - **CLINT prescaler** (`clint_wb.sv:41-49`): hardcoded ÷5 for 50 MHz core needs to be ÷2 for 20 MHz core (10 MHz mtime is invariant — set by DTS `timebase-frequency`). Option-B (parameterise via `CORE_CLK_HZ`) deferred — only two clock targets exist, threading the param through `nexys_a7_fpga_top → soc_top → clint_top → clint_wb` adds surface area without payback.
    - **PDRC-34 downstream MMCM** (`gen_mmcm.mmcm_i` inside MIG infrastructure): customized at IP-gen time for 81 MHz CLKINx with hardcoded `CLKFBOUT_MULT_F`. When `create_generated_clock` retargets pll_clk3_out to 50 ns (20 MHz), Vivado computes the MMCM VCO at MULT_F × 1000 / (50 × DIVCLK_DIVIDE) = 280 MHz — outside the [600, 1200] MHz range — and `route_design` aborts. **Solution:** `set_property SEVERITY {Warning} [get_drc_checks PDRC-34]` before route. `create_generated_clock` is STA-only; the physical MMCM still operates at IP defaults, so the silicon is unaffected. The 50 MHz target didn't trigger this because the same MMCM at 20 ns CLKINx computes VCO=700 MHz (in range).
    - **JTAG async clock groups** — at 50 ns budget the 242 `tck_clk_pin → clk_pll_i` cross-domain endpoints became the dominant WNS violator (~−6.8 ns) and masked the actual core slack. Real RTL synchronizers exist in DTM/DM; the paths are async-handshake by design. **Solution:** `set_clock_groups -asynchronous -group [get_clocks tck_clk_pin] -group [get_clocks clk_pll_i]` before route. Headline WNS jumps from −6.8 ns to +1.284 ns. Same constraint is appropriate (but was less critical) at 50 MHz.
    - **Synth-time `CORE_PERIOD_NS=20.000` in `run_synthesis.tcl:414` is a misnomer (means 50 MHz period in ns).** For the 20 MHz flow, the synth-time `set_property PERIOD` on the auto-derived `clk_pll_i` runs first (tight 20 ns target → over-pipelined retiming, helpful) and the post-source `create_generated_clock` on `pll_clk3_out` (the master) re-derives `clk_pll_i` at 50 ns for opt/place/route. The over-pipelined synth output costs LUTs but pays off in margin at 50 ns — no need to edit `run_synthesis.tcl` for the 20 MHz flow.
29. **The original MIG IP was customized for the wrong board** (discovered 2026-05-11 when first `write_bitstream` was attempted). Whoever ran the MIG wizard initially configured it manually (differential `sys_clk_p/n`, separate `clk_ref_p/n`, auto-assigned DDR2 pins on the CSG324 package) instead of selecting Vivado's `nexys-a7-100t` board target preset. The auto-assigned DDR2 pins overlapped with the actual Nexys A7-100T board's UART (C4, D4), SW[12] (H6), SD card (A1, B1, etc.), and CLK100MHZ (E3) — all silently dropped at `place_design` time as Critical Warnings (`Terminal X cannot be placed on Y because the pad is already occupied by terminal Z`), then surfaced as `BIVC-1`/`NSTD-1`/`UCIO-1` ERRORs at `write_bitstream`. The prior `fpga_test` merge's `regen_mig_100t.tcl` only patched `<TargetFPGA>` and preserved the bad pinout; nobody had ever tried to actually generate a bitstream. **Fix**: `regen_mig_a7_100t_board.tcl` rebuilds the MIG using `/opt/Xilinx/2018.2/.../board_files/nexys-a7-100t/D.0/1.3/mig.prj` as the base (correct DDR2 pinout, single-ended sys_clk_i on E3 LVCMOS33) merged with the project's AXI params (ROUND_ROBIN, 64b data, 6b ID). Backup of the old (broken-pinout) tree is at `src/soc/mig_7series_0.custom_pinout.bak/` (gitignored). The `regen_mig_100t.tcl` script is now obsolete; `regen_mig_a7_100t_board.tcl` supersedes it.
    - **Sub-finding**: Vivado's stock Nexys A7-100T board preset sets `IOSTANDARD LVCMOS25` on `sys_clk_i` (E3), but the board actually supplies 3.3V to bank 35 VCCO (per the Digilent master XDC: `CLK100MHZ` is `LVCMOS33`). The mismatch fires `BIVC-1` at place. **Workaround**: `set_property IOSTANDARD LVCMOS33 [get_ports sys_clk_i]` post-open_checkpoint in the impl scripts (already wired into `run_impl_20mhz.tcl` / `run_synth_then_impl_20mhz.tcl`).
    - **Top-level RTL impact**: `soc_top_synth_wrapper.sv`, `soc_top.sv`, `tb_mig_top.sv` drop `sys_clk_n`, `clk_ref_p`, `clk_ref_n` from their port lists (the new MIG is single-ended with no separate reference clock).
30. **MIG ui_clk has a frequency floor — designs slower than ~43 MHz cannot use this MIG without architectural changes** (discovered 2026-05-11 while attempting Y1 = X1 = the constraint-only 20 MHz retarget). Inside the MIG infrastructure (`mig_7series_v4_1_infrastructure.v`), a second MMCM (`gen_mmcm.mmcm_i` when `UI_EXTRA_CLOCKS=FALSE`, or `gen_ui_extra_clocks.mmcm_i` when `UI_EXTRA_CLOCKS=TRUE`) takes `pll_clk3` as CLKIN1 and produces phase-shiftable system + extra clocks. Its `CLKFBOUT_MULT_F` is **fixed at 14 in the generated RTL** with `DIVCLK_DIVIDE=1`. For its VCO to stay in the Artix-7 -1 speed-grade range [600, 1200] MHz, CLKIN1_PERIOD must be in [11.67, 23.33] ns → CLKIN1 frequency in **[42.9, 85.7] MHz**. The PLLE2's `pll_clk3_out` is determined by `CLKOUT3_DIVIDE` (default 16 → 81.25 MHz from VCO=1300 MHz). Patching `CLKOUT3_DIVIDE = 65` makes `pll_clk3_out` = 20 MHz physically, but the downstream MMCM's VCO drops to 14×1000/50 = 280 MHz, below the 600 MHz minimum → **MMCM never locks → `mmcm_locked=0` → SoC reset never deasserts → core never boots**. The patched build at `src/vivado_synth_output_a7100t/soc_top_20mhz.bit` exhibits this on hardware (programs but stays in reset). The core's own Fmax (~26 MHz post-route per the prior 50 MHz workstream) is *below* this MIG floor, so the two clock requirements don't intersect. **Resolutions**: (a) bring core Fmax up to ≥ 43 MHz (LSU→HPTW pipelining) and run at the MIG's natural ui_clk, OR (b) Y2 = add a soft clock divider in `soc_top.sv` for the core domain + async-FIFO CDC at the AXI bridge between core and MIG. Y2 is recommended; 50 MHz target (next-session focus) doesn't need it since 50 MHz is inside the MIG's natural range.
    - **Related MIG changes when investigating**: prj's `ReferenceClock` was switched from `No Buffer` (which exposes `clk_ref_i` as a 200 MHz IDELAYCTRL ref input the user must drive) to `Use System Clock` (MIG self-generates the ref internally from sys_clk_i). `UIExtraClocks` was switched from `1` to `0` (drops the `gen_ui_extra_clocks.mmcm_i` MMCM that mirrors the same VCO issue but on its own outputs). These changes are correct regardless of the clock target and stay in the new prj. The `gen_mmcm.mmcm_i` block (the "system clock" MMCM for phase shift) cannot be disabled — it's needed for MIG calibration's dynamic phase shift on the read clock.

---

## Plan E/F skeleton

Self-contained M-mode unit tests bypassing Spike. Result in `gp` (x3): `gp=1` PASS. Skeleton expected by the runner (no Spike, no riscv-dv prologue, no `user_init.s`):

```asm
.section .text
.globl _start
_start:
    la t0, mtvec_handler ; csrw mtvec, t0
    li t0, 0x1800        ; csrw mstatus, t0   # MPP=M (add 0x80 for MPIE if mret needs IRQs enabled)
    la t0, main          ; csrw mepc, t0
    mret
main:
    # ... test body ...
    li gp, 1             # PASS
    j done
done:
    ecall                # trap → mtvec_handler spin → tb_mig_top finishes
.align 2
mtvec_handler: j mtvec_handler
```

Test-writing gotcha (mostly fixed but still cheaper to avoid): with the LSU OOO + `uc_done_q` rob_id gate, MMIO sequences are robust to back-to-back loads/stores and to backward branches mixed with MMIO. But for tests intended to debug RTL, prefer simple shapes (no backward `bne` on hot MMIO paths) so a hang implicates RTL not the test.

---

## File Organization

```
src/
├── soc/
│   ├── core/              # Processor core
│   │   ├── lsu/           # LSU + AMO
│   │   ├── rob/           # ROB + RST
│   │   ├── mmu/           # MMU, PMP, PMA
│   │   │   └── tlb/
│   │   ├── generic/       # Adders, muxes, flops, counters
│   │   ├── crypto/        # AES, bitmanip
│   │   ├── pqc/           # Post-quantum crypto
│   │   ├── l2_cache*.sv
│   │   └── data_path.sv
│   ├── uncore/            # gpio/uart/spi/i2c/clint/plic/ptc
│   ├── debug/             # JTAG DM
│   ├── WishboneInterconnect/
│   ├── AxiInterconnect/
│   ├── axi2wb_bridge/
│   ├── mig_7series_0/     # Xilinx MIG DDR2
│   └── soc_top.sv
├── tb/                    # Testbenches/tests/data
├── scripts/               # Python verification
├── tb_top.sv              # Legacy (not used)
├── Makefile               # VCS
├── c2.mk                  # Lightweight regression
├── verilator.mk
├── filelist.f
└── verilator.f

riscv-dv/                  # Google riscv-dv + regression Makefile
└── custom_tests/plan_e/   # Plan E + Plan F unit tests + run_test.sh
```
