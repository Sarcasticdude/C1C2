# Exception Handling via ROB Commit — Progress Report

**Branch:** `imac_virt_exc`
**Date:** 2026-03-17
**Goal:** Get exception handling (illegal instructions, ebreak) working correctly with the ROB-based commit architecture so that riscv-dv tests (`riscv_illegal_instr_test`, `riscv_ebreak_test`) pass.

---

## Background

The core was upgraded to use ROB-based exception handling: exceptions are recorded in ROB entries and only take effect at commit time (in-order). Previously, `exception_mem` directly triggered traps from the MEM stage. Now, the flow is:

1. MEM stage detects exception → sets `exception` flag on the ROB entry
2. ROB commits the entry at head → `commit_exception` fires
3. CSR file sees `exception_i = commit_exception` → generates `trap` signal
4. Pipeline flushes, PC redirects to mtvec handler

---

## Completed Fixes (Working)

### Fix 1: ROB `trap_flush` — Full ROB reset on trap

**File:** `src/soc/core/rob/rob.sv`

Added `trap_flush` input port and logic to fully clear the ROB when a trap fires from commit:

```systemverilog
input logic trap_flush,

// In always_ff:
end else if (trap_flush) begin
  tail <= '0;
  num_entries <= '0;
  head <= '0;
  for (int i = 0; i < DEPTH; i++) begin
    rob_entries[i] <= '0;
  end
end else begin
  // ... normal ROB logic
```

**Why:** Without this, after a trap the ROB retained stale entries. New instructions couldn't allocate because of ghost entries.

### Fix 2: RST `trap_flush` — Full RST reset on trap

**File:** `src/soc/core/rob/rst.sv`

Added `trap_flush` input port and logic to reset all RST entries to `valid=1`:

```systemverilog
input logic trap_flush,

// In always_ff:
end else if (trap_flush) begin
    for (i = 1; i < 32; i = i + 1) begin
        rst_entries[i].valid <= 1'b1;
    end
end else begin
```

**Why:** RST tracks which registers have pending writes in the ROB. After trap_flush clears the ROB, RST had stale `valid=0` entries pointing to now-cleared ROB entries. This caused `rob_read_stall` — new instructions thought registers were still pending in ROB, so the pipeline stalled permanently.

### Fix 3: Wiring `trap_flush` in data_path.sv

**File:** `src/soc/core/data_path.sv`

Connected `trap` signal to both ROB and RST:
- Line ~860: `.trap_flush(trap),` (RST instance)
- Line ~2265: `.trap_flush(trap),` (ROB instance)

### Fix 4: ROB `commit` condition includes `exception`

**File:** `src/soc/core/rob/rob.sv`

The ROB `commit` signal now also fires when the head entry has an exception:

```systemverilog
assign commit = num_entries > 0
    && rob_entries[head].valid
    && (rob_entries[head].complete | rob_entries[head].exception | ...)
    && ~lsu_rob_stall;
```

### Fix 5: Suppress `reg_write` on exception commit

**File:** `src/soc/core/rob/rob.sv`

```systemverilog
commit_reg = rob_entries[head].reg_write & ~rob_entries[head].exception;
```

**Why:** An instruction that faulted should not write its result to the register file.

### Fix 6: ROB flush clears ALL younger entries (not just one)

**File:** `src/soc/core/rob/rob.sv`

On branch mispredict/exception in MEM stage, the ROB now clears all entries younger than `rob_id_mem`:

```systemverilog
for (int i = 0; i < DEPTH; i++) begin
  if ((i[PTR_WIDTH-1:0] - head) > (rob_id_mem - head))
    rob_entries[i] <= '0;
end
tail <= (rob_id_mem + 1) % DEPTH;
num_entries <= (rob_id_mem - head + 1);
```

### Fix 7: Guard ROB count logic with `trap_flush`

**File:** `src/soc/core/rob/rob.sv`

The count logic at the bottom of the `always_ff` was overriding `trap_flush`'s `num_entries <= 0` because it was a separate `if` block (last NBA wins):

```systemverilog
// BEFORE (bug):
if(!(pc_sel_mem | exception_mem | trap_mret_mem | trap_sret_mem)) begin

// AFTER (fixed):
if(!(pc_sel_mem | exception_mem | trap_mret_mem | trap_sret_mem | trap_flush)) begin
```

**Why:** When trap fires from ROB commit, `commit` is true. The count logic's `num_entries <= num_entries - 1` was a separate NBA in the same cycle as `trap_flush`'s `num_entries <= 0`. The last NBA wins, corrupting `num_entries`. Adding `trap_flush` to the guard prevents the count logic from running during trap.

### Fix 8: LSU flush on trap

**File:** `src/soc/core/data_path.sv`

```systemverilog
// BEFORE:
.rob_flush_i(flush_rst),

// AFTER:
.rob_flush_i(flush_rst | trap),
```

**Why:** `flush_rst = pc_sel_mem | trap_mret_mem | trap_sret_mem` — it does NOT include trap from ROB commit. Without this, the LSU load/store queues retained stale entries after a trap, potentially conflicting with new handler instructions.

### Fix 9: `trap_pc_tmp` uses `commit_exception`

**File:** `src/soc/core/data_path.sv`

```systemverilog
assign trap_pc_tmp = (tvec[1:0] == 2'b01 && ~commit_exception)
    ? (trap_base_pc + (trap_cause << 2))
    : {1'b0, trap_base_pc};
```

### Fix 10: Tracer `unique casez` → `casez`

**File:** `src/tb/tracer.sv`

Changed `unique casez` to `casez` on the main instruction decode (line ~1063) and compressed instruction decode (line ~983). The `unique` qualifier caused Verilator to abort when illegal instruction encodings matched multiple case patterns (expected for illegal instruction tests).

### Fix 11: riscv-dv Makefile improvements

**File:** `riscv-dv/Makefile`

- Added `_zifencei` to `GCC_TARGET`: `rv64im_zicsr_zifencei` (fence.i instructions in test code)
- Added `-I$(DV_DIR)/user_extension` include path to `asm_to_hex` target (for `user_define.h` and `user_init.s`)

---

## Current Bug Being Debugged

### MEM-stage signals persist one cycle after `trap_flush`, corrupting ROB state

**Status:** Root cause identified, fix not yet implemented.

**Symptom:** After the 5th ebreak in the ebreak test, the ROB's `tail` and `num_entries` jump to incorrect values (e.g., tail=28, num_entries=28) one cycle after `trap_flush` resets them to 0.

**Root cause (from Verilator debug output):**

```
cyc=7516: COMMIT h=27 pc=80000f40 exc=1       ← exception commits, trap fires
cyc=7516: TRAP_FLUSH h=27 t=28 n=1            ← trap_flush clears ROB: h=0,t=0,n=0
cyc=7517: h=0 t=0 n=0                         ← correct! ROB is empty
cyc=7518: h=0 t=28 n=28                       ← BUG: tail/num_entries corrupted
```

The problem is the **MEM-stage flush logic** inside the `else` branch of `rob.sv`:

```systemverilog
end else begin  // This runs when trap_flush=0 (i.e., next cycle)
  if (pc_sel_mem | exception_mem | trap_mret_mem | trap_sret_mem) begin
    // ... sets tail and num_entries based on rob_id_mem
    tail <= (rob_id_mem + 1) % DEPTH;        // e.g., 28
    num_entries <= (rob_id_mem - head + 1);   // e.g., 28
  end
```

Timeline:
1. **Cycle N:** `trap_flush=1` (from `commit_exception`). The `else if (trap_flush)` branch runs: sets h=0, t=0, n=0 via NBA. Pipeline controller asserts `exe_mem_reg_clr` to clear MEM stage.
2. **Cycle N+1:** `trap_flush=0` (trap was one-cycle pulse). The `else` branch runs. BUT the MEM-stage pipeline register hasn't been cleared yet — `exe_mem_reg_clr` was asserted at cycle N, and the MEM register clears via NBA at cycle N+1. However, the old `exception_mem` value is still present during the combinational evaluation at cycle N+1, before the NBA takes effect.

Actually, the more precise issue: `exception_mem` comes from the EXE→MEM pipeline register. When `exe_mem_reg_clr` fires at cycle N, the register resets at the NEXT posedge (cycle N+1). But at cycle N+1's posedge, the `always_ff` reads the PRE-NBA value of `exception_mem` (which is still 1 from the old instruction). So the MEM-stage flush logic runs with stale data.

**Proposed fix options:**

1. **Add a `trap_flush_prev` register:** Gate the MEM-stage flush logic with `!trap_flush_prev` (a 1-cycle delayed version of `trap_flush`):
   ```systemverilog
   logic trap_flush_prev;
   always_ff @(posedge clk or negedge reset_n)
     if (!reset_n) trap_flush_prev <= 0;
     else trap_flush_prev <= trap_flush;

   // In the else block:
   if ((pc_sel_mem | exception_mem | ...) && !trap_flush_prev) begin
   ```

2. **Move MEM-stage flush outside the if-else chain** and gate it with both `!trap_flush` and `!trap_flush_prev`.

3. **Use `exe_mem_reg_clr` to gate:** If the MEM stage is being cleared, don't let its signals update the ROB:
   ```systemverilog
   if ((pc_sel_mem | exception_mem | ...) && !exe_mem_reg_clr) begin
   ```
   But this requires bringing `exe_mem_reg_clr` into the ROB module.

**Recommendation:** Option 1 is cleanest — a simple 1-cycle `trap_flush_prev` flag that suppresses MEM-stage updates for one extra cycle after trap.

---

## Test Results Summary

| Test | Before fixes | After fixes (current) |
|------|-------------|----------------------|
| ebreak_test_0 | 240 instrs (stall after first exception) | 984 traced instrs, 1351 total commits (stalls after 5th ebreak) |
| illegal_instr_test_0 | 240 instrs | 142 traced instrs (stalls in setup loop — may be mul/div related) |
| Spike ebreak_test_0 | — | 3550 instrs expected |

---

## Local Verilator Workflow

Tests can be generated on the VM and run locally on Verilator for faster iteration:

1. Generate tests on VM: `ssh icdesign@192.168.62.177 "cd ~/Concordia-2/riscv-dv && make dv_gen ..."`
2. Copy .S files: `scp icdesign@192.168.62.177:/path/to/test.S /tmp/`
3. Compile locally: `cd riscv-dv && make asm_to_hex ASM_TEST=/tmp/test.S`
4. Copy hex: `cp riscv-dv/out_*/inst_conv.hex src/tb/inst_formatted.hex && cp riscv-dv/out_*/data_conv.hex src/tb/data_formatted.hex`
5. Build Verilator: `cd src && make -f verilator.mk build_verilator_sim`
6. Run: `cd src && chmod +x obj_dir/Vtb_top && ./obj_dir/Vtb_top`

**Note:** Verilator build takes ~3-4 minutes. The Verilator binary uses `VIVADO_SIM` and `tracer` defines.

---

## Debug Instrumentation (temporary — remove after fix)

### rob.sv debug counter and prints
- `integer dbg_cyc = 0;` declared near line 137
- Debug `$display` block near line 248 (prints ROB state in a configurable cycle window)
- `TRAP_FLUSH` print near line 259

### tracer.sv
- `unique casez` → `casez` at line ~1063 and ~983 (keep this change — it's correct)

### csr_file.sv
- `$display("CSR_DBG: ...")` inside the `always_ff` trap handler — remove after debugging

### tb_top.sv
- Debug `$display` prints for `exception_mem`, `commit_exception`, `trap`, and POST-TRAP ROB state — these only fire under `ifdef tracer` in the VCS path (lines 268-302)

---

## Files Modified (from baseline `main` branch)

| File | Changes |
|------|---------|
| `src/soc/core/rob/rob.sv` | trap_flush logic, commit condition, flush-all-younger, count guard, debug prints |
| `src/soc/core/rob/rst.sv` | trap_flush logic (reset all entries to valid) |
| `src/soc/core/data_path.sv` | Wire trap_flush to ROB+RST, trap_pc uses commit_exception, LSU flush includes trap, invalid_encoding_id logic, CSR enable gating |
| `src/soc/core/csr_file.sv` | ADDR_MENVCFG, illegal CSR access fix, debug $display (temporary) |
| `src/tb/tracer.sv` | unique casez → casez |
| `src/tb_top.sv` | Debug $display for exception monitoring (temporary) |
| `riscv-dv/Makefile` | GCC_TARGET += _zifencei, -I user_extension |
| `.gitignore` | Added src/obj_dir/ |

---

## Next Steps

1. **Implement the `trap_flush_prev` fix** in `rob.sv` to suppress MEM-stage flush logic for one cycle after trap
2. **Rebuild and test** with ebreak_test_0 on Verilator
3. **Test illegal_instr_test** (may have separate issues related to the pre-existing mul/div forwarding bug)
4. **Run full regression** on VM with VCS to confirm: `make all TEST_LIST="riscv_illegal_instr_test riscv_ebreak_test" ITER=3`
5. **Also run IMAC baseline tests** to check for regressions: `riscv_arithmetic_basic_test riscv_rand_jump_test riscv_jump_stress_test riscv_mmu_stress_test riscv_loop_test`
6. **Remove debug instrumentation** from rob.sv, csr_file.sv, tb_top.sv
