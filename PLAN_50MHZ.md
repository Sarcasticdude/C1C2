# 50 MHz Timing Closure Plan — Next Session

**Goal:** post-route WNS ≥ 0 ns at 50 MHz on Nexys A7-100T (XC7A100T-CSG324-1).

**Starting state (this session's baseline):**
- Plan A applied (LSU→HPTW pipeline cut + DMMU bypass mux). Commit `5e22e03`.
- Verilator 70/70 PASS @ ITER=10.
- Post-route WNS = **−14.541 ns** @ 50 MHz (vs pre-cut −18.579 ns).
- Achievable Fmax ≈ 29 MHz.

**Two failed attempts in the prior session — do NOT repeat as-is:**
1. **Plan C v1** (register MEM-stage flush signals at ROB boundary alone): broke `riscv_ebreak_test` — delayed exception lets wrong-path instructions advance one more pipeline stage with side effects.
2. **Cut B1 v1** (drop the DMMU bypass mux from Plan A): broke `riscv_amo_test` (30/70 PASS) — the +1 cycle on DMMU/cache breaks LR/SC reservation + AMO load/store sequencing in a single-MEM-stage pipeline.

Both failures share a root cause: this core's MEM stage is **monolithic** (TLB + PMP + cache request in one cycle), and the LSU's AMO/forwarding FSMs assume single-cycle MEM-stage timing. To safely register signals between TLB and cache, the LSU FSMs must be aware of the new latency.

---

## Critical path to break (post-Plan-A, 40 LUTs / 34 ns / 81% routing)

```
load_unit/head_ptr_reg[1]_rep/Q    (fanout 108, replicated)
  → ld_funct3_o[0] / head_ld_bsel[6]
  → core_mem_write_q_i_8 → core_mem_write_q_i_5
  → st_fwd_hit
  → core_mem_write_q_i_3
  → lsu_controller/store_in_progress_reg_0
  → lsu_controller/q[19]_i_4__1 → q[19]_i_3__2
  → hptw_vaddr_stable_reg[0]                 [crosses LSU→HPTW boundary]
  → hptw/WalkerStateReg/comm_q_reg[1][addr][63][29]
  → hptw/WalkerStateReg/q[33]_i_1__1 → q[13]_i_24__0
  → CARRY4 q_reg[13]_i_13__0
  → dmmu/tlb/tlbram[13]/pteflop          [TLB CAM/RAM compare ~5 LUTs]
  → dmmu/tlb/tlbcam[13]/pagetypeflop
  → dmmu/tlb/tlbram[10]/pteflop/Matches[2]
  → dmmu/tlb/tlbram[22..1]/pteflop/PTEAccessBits
  → tlbram[22]/pteflop/TLBPAdr[15]
  → csr_file/satp_reg_reg[63]_48         [csr_file PMP CARRY4 chain ~6 stages]
  → CARRY4 q_reg[3]_i_1677/CO[3]
  → CARRY4 q_reg[3]_i_1532/CO[3]
  → CARRY4 q_reg[3]_i_1301/CO[3]
  → CARRY4 q_reg[3]_i_891/CO[3]
  → CARRY4 q_reg[3]_i_466/CO[3]
  → CARRY4 q_reg[3]_i_204/CO[2]
  → pmp.pmpadrdecs[2]/PAltPMPAdr
  → pmp.pmpchecker/Match[2]
  → pmpchecker/q[3]_i_67 → FirstMatch[8]
  → pmpchecker/q[3]_i_45 → q[3]_i_42 → q[3]_i_21 → q[3]_i_9
  → tlb/tlbcam[20]/pagetypeflop/PMPStoreAmoAccessFaultM
  → hptw/WalkerStateReg/satp_reg_reg[63]_4
  → hptw/WalkerStateReg/q[3]_i_2__2 → q[3]_i_6__2 → q[0]_i_3__2 → q[0]_i_2__2
  → q[63]_i_3/O → q[63]_i_1/O
  → hptw/PTEReg/E[0]                         [PRegEn — the CE input]
  → hptw/PTEReg/q_reg[28]/CE                 [DESTINATION]
```

The path's three big segments:
- **Front (~12 LUTs):** head_ptr → forwarding compare → lsu_controller → LSU→HPTW boundary
- **Middle (~16 LUTs):** HPTW WalkerStateReg cone → DMMU TLB CAM/RAM compare → PMP CARRY4 chain → pmpchecker Match/FirstMatch
- **Back (~12 LUTs):** PMP fault → HPTW WalkerStateReg NextWalkerState → PTEReg CE

84% of delay is routing — the path crosses 5 module boundaries (lsu → hptw → dmmu/tlb → csr_file → pmpchecker → hptw → PTEReg). Single registered cut anywhere on this chain has high leverage.

---

## Plan: Add MEM2 pipeline stage (CVA6-style decoupled LSU)

Rationale: this core's MEM stage is currently monolithic (TLB+PMP+cache in 1 cycle). CVA6 / BOOM / Rocket all use a dedicated cache-access stage AFTER address translation. Splitting MEM into MEM (translation + PMP) and MEM2 (cache request) cleanly breaks the path AT the TLB output and gives every downstream consumer a stable 1-cycle window.

This is the documented "Cut B1" but properly coordinated — the prior B1 failure was because we registered DMMU outputs without updating LSU's transaction tracking, so the LSU FSM raced with the registered cache request.

### Reference: CVA6 LSU pipeline (https://github.com/openhwgroup/cva6/tree/master/core/load_store_unit.sv)

CVA6 LSU stages, oversimplified:
1. **Address generation (AGU):** compute effective addr from rs1+imm
2. **TLB lookup:** virt → phys; cacheable check
3. **D-cache request:** issue read/write on phys addr
4. **D-cache response:** receive data; signal complete

CVA6's cache req issues 1 cycle after TLB lookup completes. The LSU's `lsu_ctrl_t` struct travels through the stages with valid bits. AMO FSM has explicit states for each.

We don't need full CVA6 LSU restructuring. We need ONE register stage between current MEM and the cache, with LSU/AMO FSM updates to account for the new latency.

### Architecture change

**Before (current state with Plan A):**
```
EXE → MEM[
        DMMU TLB lookup (combinational)
      + PMP check (combinational)
      + Cache request mux (combinational)
      + LSU controller stall decision (combinational)
      ]
    → cache_ack triggers WB
```

**After:**
```
EXE → MEM[
        DMMU TLB lookup (combinational) → mem_addr_mem, is_dcacheable
      + PMP check (combinational)        → access_fault flags
      ]
    → MEM2[
        Cache request fire (registered from MEM outputs)
      + UC FSM trigger (registered)
      ]
    → cache_ack at MEM2 → WB
```

**MEM2 captures these signals from MEM at clock-edge:**
- `mem_addr_mem` (PA from DMMU)
- `is_dcacheable` (from pmachecker)
- `core_mem_read_for_cache`, `core_mem_write_for_cache` (registered LSU outputs)
- `mem_wdata_mem_for_cache` (store data)
- `mem_wsel_mem_for_cache` (byte select)
- `mem_op_mem_for_cache` (funct3)
- `rob_id_mem2` (ROB id of the instruction in MEM2)
- `is_amo_mem2`, `amo_op_mem2`, `is_lr_sc_mem2` (AMO control)
- `DTLBMissM_for_cache`
- `MEM2_valid` (single bit — is there a memory op in MEM2 right now)
- `MEM2_exception_squash` (single bit — set when MEM had an exception, so MEM2 must drop the data)

### Files to touch + estimated edits

1. **`src/soc/core/data_path.sv`** (~150 lines added)
   - Add `MEM2_*` register block (always_ff with clear/enable logic)
   - Re-wire `dcache_addr_muxed`, `dcache_rd_gated`, `dcache_wr_gated`, `dcache_wstb` to use MEM2 signals (not MEM)
   - Re-wire UC FSM's `uncached_rd_req`/`uncached_wr_req` to use MEM2 signals
   - Re-wire `mem_ack_mem_i` (back to LSU) to come from cache via MEM2 (i.e., mem_ack indicates the MEM2 op acked, not the MEM op)
   - Add a new stall `mem2_busy_stall = MEM2_valid && ~cache_ack_for_mem2` that gates the EXE→MEM pipeline register
   - Add MEM2 squash on trap (`MEM2_valid <= 0` on trap_flush)

2. **`src/soc/core/pipeline_controller.sv`** (~5 lines)
   - Add `mem2_busy_stall` input
   - OR it into `id_exe_reg_en`, `exe_mem_reg_en` (stalls when MEM2 has a pending op)
   - `mem_wb_reg_en` stays gated on `~mem2_busy_stall` since MEM2→WB advances on ack

3. **`src/soc/core/lsu/lsu_controller.sv`** (~30 lines, AMO FSM)
   - **AMO_LOAD → AMO_COMPUTE transition:** previously gated by `mem_ack_i`. With MEM2, `mem_ack_i` arrives 1 cycle later. No change needed if `mem_ack_i` is correctly wired to MEM2's cache ack.
   - **AMO_STORE_WRITE → AMO_COMPLETE transition:** same — wait for MEM2 ack.
   - **AMO_DRAIN exit condition:** currently `comm_empty && !transaction_in_progress`. Add `&& !MEM2_valid` to ensure MEM2 is empty before starting AMO_LOAD. (Otherwise an in-flight non-AMO load could race with AMO_LOAD.)
   - **`store_in_progress` / `load_in_progress` flops:** these should now latch on MEM-stage `sel_*_trans`, clear on MEM2-stage `mem_ack`. The "in progress" lifetime extends from MEM start through MEM2 ack — 2 cycles minimum.

4. **`src/soc/core/lsu/store_unit.sv`** (~10 lines)
   - `comp_q` enqueue happens at MEM stage (no change).
   - `comp_q` commit → `comm_q` happens on `commit_store` from ROB. With MEM2 stage, this is unchanged — ROB commit fires when MEM2 acks the store.
   - **MEM2 store-pending tracking:** if a store is in MEM2 and the next instruction in MEM is also a store, we must not over-issue. The `store_in_progress` flag in lsu_controller handles this — verify it stays set until MEM2 acks.

5. **`src/soc/core/rob/rob.sv`** (no change expected)
   - ROB tracks completion via `lsu_complete`. With MEM2, `lsu_complete` fires 1 cycle later (on MEM2 ack). ROB sees it 1 cycle later — same logic, just delayed.

6. **`src/soc/core/csr_file.sv`** (no change expected)
   - CSR writes happen at MEM (current design). MEM2 is for memory ops only. CSR writes don't go through MEM2.

7. **AFTER B1 lands and is verified:** consider Plan C v3 (Cut B2) for any residual gap.

### Plan C v3 (Cut B2) — only if needed after B1

If post-route WNS after B1 is still negative (e.g., −3 to −5 ns), apply Plan C v3:

1. Register MEM-stage flush signals (`pc_sel_mem`, `exception_mem`, `trap_mret_mem`, `trap_sret_mem`, `sfencevmaM`, `fenceiM`, `rob_id_mem`, `next_pc_mem`, `e_code_mem`, `mtval`) at the ROB + RST input boundary in data_path.sv.
2. **Critical addition** (this is what Plan C v1 missed): OR the UNREGISTERED flush-event signal into `atomic_unit_stall`:
   ```sv
   wire flush_event_now = pc_sel_mem | exception_mem | sfencevmaM | fenceiM
                       | trap_mret_mem | trap_sret_mem;
   assign atomic_unit_stall = hptw_stall | hptw_pipeline_stall | uncached_stall
                            | flush_event_now;
   ```
   This ensures the pipeline stalls IMMEDIATELY when a flush event fires, even though the registered version at ROB lags by 1 cycle. With B1's MEM2 stage already in place, the previously-vulnerable instruction (K+1 in MEM2) is correctly squashed via `MEM2_exception_squash`.

3. The `atomic_unit_stall` extension adds 1 LUT to its computation but `flush_event_now` is computed near MEM stage already — short routing. Shouldn't add to its arrival time meaningfully.

### Expected timing gains

After **Cut B1 alone:**
- Front chain: head_ptr → MEM2 reg D. ~20 LUTs.
- Back chain: MEM2 reg Q → cache request + DMMU outputs + PMP feedback + HPTW WalkerState → PTEReg CE. ~25 LUTs.
- Each ≤ ~22 ns logic + routing. Post-route WNS estimate: **−2 to +2 ns**.

After **Cut B1 + Cut B2:**
- Front chain: head_ptr → MEM2 reg D. ~20 LUTs.
- Middle chain: MEM2 reg Q → PMP/HPTW → MEM2-trap-signal reg. ~18 LUTs.
- Back chain: registered flush → ROB CE. ~8 LUTs.
- Post-route WNS estimate: **+2 to +5 ns** — closed with margin.

### Performance impact

- **Loads/stores:** +1 cycle latency per memory op (MEM→MEM2→ack). Throughput maintained at 1 op/cycle (MEM2 is a 1-cycle pipeline stage).
- **AMOs:** +2 cycles per AMO (load and store both delayed). AMOs are rare in typical code.
- **TLB miss:** +1 cycle setup (Plan A's existing tax). Walk timing same.
- **Branch redirect / trap:** B1 adds 0 cycles. B2 adds +1 cycle on flush — only matters for branches taken or trap recovery, both already costly (5+ pipeline cycles for flush+refill).
- **Estimated overall CPI hit:** 25% memory ops × 1 cycle + ~5% branches × 1 cycle (if B2 lands) ≈ **+25–30% CPI**. Significant but within tolerance for closing 50 MHz target.

---

## Implementation order + testing checkpoints

### Phase 1: MEM2 stage skeleton (B1 part 1)

1. Edit `data_path.sv`:
   - Declare MEM2 registers (block ~50 lines)
   - Wire DMMU outputs (`mem_addr_mem`, `is_dcacheable`, `DTLBMissM`) into MEM2 reg D
   - Wire LSU outputs (`core_mem_read`, `core_mem_write`, etc.) into MEM2 reg D
   - Add `MEM2_valid` flop with clear on trap_flush

2. Edit `pipeline_controller.sv`:
   - Add `mem2_busy_stall` input
   - Gate `exe_mem_reg_en` and `id_exe_reg_en`

3. Build Verilator. Compile errors expected — fix until clean.

4. **First test:** `riscv_arithmetic_basic_test` ITER=1 (no memory ops worth caring about). Should pass.

### Phase 2: cache + UC FSM rewire (B1 part 2)

1. Replace `mem_addr_mem` with `MEM2_addr` in cache instantiation (line 1951 area).
2. Replace `dcache_rd_gated`/`dcache_wr_gated` computation to use MEM2 signals.
3. Replace UC FSM's `uc_addr_q` latching to use MEM2 signals.
4. `mem_ack_mem_i` to LSU = (`MEM2_valid && dcache_ack_o`) or similar — needs careful wiring.

5. **Second test:** `riscv_arithmetic_basic_test` + `riscv_loop_test` ITER=1. Verify simple loads/stores work.

### Phase 3: LSU controller + AMO FSM update

1. Edit `lsu/lsu_controller.sv`:
   - Add `MEM2_valid` input or `mem2_op_in_flight` signal
   - AMO_DRAIN exit: `comm_empty && !transaction_in_progress && !mem2_op_in_flight`
   - Verify `store_in_progress` / `load_in_progress` clear on MEM2 ack (not MEM ack)

2. **Third test:** `riscv_amo_test` ITER=1 — the canary that broke in prior B1 attempt. Must pass.

### Phase 4: Exception path + squash

1. Add `MEM2_exception_squash` logic in data_path.sv:
   - On `trap_flush` or `exception_mem_taken_at_commit`: clear `MEM2_valid`, drop cache request
2. Verify ROB sees correct `lsu_complete` (only from non-squashed MEM2 ops)

3. **Fourth test:** `riscv_ebreak_test` ITER=1 — the canary that broke in prior Plan C attempt. Must pass.

### Phase 5: Full regression

1. Verilator full ITER=10 (70/70 required).
2. `riscv_mmu_stress_test` extra runs — the MMU+TLB stress is the highest-risk test for MEM2 stage bugs.

### Phase 6: Synth + impl @ 50 MHz

1. Run `run_synth_then_impl_50mhz.tcl` (~100 min).
2. Parse `timing_summary_routed_50mhz.rpt` for WNS.
3. If WNS ≥ 0: **done.** Generate bitstream, verify on HW.
4. If WNS < 0 (e.g., −3 ns): apply Cut B2 (Plan C v3), repeat from Phase 5.

### Phase 7: Final functional + HW verify

1. VCS regression at ITER=10 (after re-running with `+sim_timeout=50000000` to accommodate the slow MIG model; or skip VCS and rely on Verilator).
2. Generate bitstream, program FPGA, run a basic boot ROM smoke test on hardware.

---

## What NOT to do (lessons from prior failed attempts)

1. **DO NOT drop the DMMU bypass mux without also adding MEM2 stage + AMO FSM update.** The bare-bypass-drop broke AMOs (30/70 PASS).

2. **DO NOT register `exception_mem` for ROB without also adding `flush_event_now` to `atomic_unit_stall`.** Plan C v1 broke ebreak (0/10 PASS) because wrong-path instructions advanced during the trap-delay cycle.

3. **DO NOT change `PMP_ENTRIES` without coordinating `csr_file.sv` outputs.** `csr_file` has hardcoded `[15:0]` for PMP arrays; `data_path` declares `[PMP_ENTRIES-1:0]`. Mismatch causes Verilog dimension errors. Either parameterize csr_file fully or leave PMP_ENTRIES=16.

4. **DO NOT register `atomic_unit_stall` directly.** Registering it makes stall arrive 1 cycle late → wrong-path advancement.

5. **DO NOT register `mem_addr_mem` alone without also registering `is_dcacheable`, `core_mem_read`, `core_mem_write`, etc.** They must all advance together as a coordinated MEM→MEM2 transition; partial registration creates timing inconsistencies (cache fires with stale gating but current address, etc.).

6. **DO NOT touch the existing Plan A registers (`core_mem_read_q`, `core_mem_write_q`, `mem_addr_mem_virt_q`) or the bypass mux.** Plan A is the verified baseline; MEM2 builds on top of it. The bypass mux specifically protects DMMU from Plan A's HPTW-input registration.

7. **DO NOT register signals going to `pipeline_controller`'s clear set (`if_id_reg_clr`/`id_exe_reg_clr`/`exe_mem_reg_clr`/`mem_wb_reg_clr`).** These must propagate combinationally for the pipeline to flush in the cycle the redirect/trap fires.

---

## Reference timing report (post-Plan-A)

Routed timing report at `src/vivado_synth_output_a7100t/timing_worst_setup_routed_50mhz.rpt`. WNS = −14.541 ns.

Read this report first when starting the next session — it shows the exact critical path to attack.

---

## Estimated session time

- Phase 1–4 (MEM2 implementation + LSU/AMO update + ebreak/AMO canary passing): **2–3 hours**
- Phase 5 (Verilator regression): **5 min**
- Phase 6 (synth + impl): **100 min**
- Phase 7 (Cut B2 if needed + re-synth): **+100 min**

Total: **~4–6 hours** of focused work.

---

## Quick reference: things already done (don't redo)

Per `CLAUDE.md` and committed in `5e22e03`:

- ✅ LSU→HPTW pipeline cut (Plan A) — `core_mem_read_q`/`core_mem_write_q`/`mem_addr_mem_virt_q` registered with bypass mux
- ✅ `STORE_QUEUE_DEPTH=4`
- ✅ `PMP_ENTRIES=16` (was 64; further reduction blocked by `csr_file.sv` array hardcoding)
- ✅ Synth directive `default -retiming`
- ✅ MIG IP regenerated for stock Nexys A7-100T board preset (commit `00d2090`)
- ✅ 50 MHz impl scripts refreshed: mult=1 div=2 from 100 MHz, JTAG async clock-groups, LVCMOS33
- ✅ `tb_mig_top.sv` CLKIN_PERIOD = 10000 ps (commit `cf76ead`)
