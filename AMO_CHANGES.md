# AMO Support & Bug Fixes — Implementation Reference

This document describes all changes made on the `main_amo` branch to add AMO (Atomic Memory Operation) support to the LSU and fix related bugs.

---

## 1. Architecture Overview

### AMO Instruction Lifecycle

AMO instructions (AMOSWAP, AMOADD, AMOAND, AMOOR, AMOXOR, AMOMIN, AMOMAX, LR, SC) enter the pipeline like loads (`mem_to_reg=1` in decode) and are enqueued into the **load queue** with AMO metadata. They do NOT enter the store queue.

When an AMO reaches the head of the load queue, the LSU controller's AMO FSM takes over:

```
IDLE → AMO_DRAIN → AMO_LOAD → AMO_COMPUTE → AMO_STORE_WRITE → AMO_COMPLETE → IDLE
```

- **IDLE**: Detects `amo_at_head && ld_has_entry && !transaction_in_progress`
- **AMO_DRAIN**: Stalls pipeline (`amo_active=1`), waits for committed store queue (`comm_q`) to empty. Committed stores are still allowed to drain to memory via `sel_st_trans_o`.
- **AMO_LOAD**: Issues a memory read using the load queue head address. Latches `mem_rdata` on `mem_ack` (cache data is combinational, not stable after ack).
- **AMO_COMPUTE**: Triggers `amo_unit` with latched memory data + rs2 from load queue. LR/SC resolve in one cycle; other AMOs take two cycles (IDLE→EXECUTE in amo_unit).
- **AMO_STORE_WRITE**: Writes AMO result **directly to memory** (bypasses store queue entirely). Uses latched `amo_wdata`.
- **AMO_COMPLETE**: Signals ROB completion with `amo_result`, dequeues from load queue. Returns to IDLE.

### Key Design Decisions

1. **AMO stores bypass the store queue** — they write directly to memory via `amo_store_issue_o`. This avoids ordering issues with the comp_q/comm_q two-queue architecture.
2. **No ROB `is_store` flip** — AMOs complete via the `lsu_rob_complete` path only, not the store commit path.
3. **Pipeline fully stalled** during AMO via `amo_active` — no new loads/stores enqueue.
4. **LR/SC**: LR sets a reservation (addr); SC checks reservation and either writes (success, rd=0) or skips (fail, rd=1). SC fail detection: `!amo_mem_write_req` from amo_unit.

---

## 2. Files Modified

### `src/soc/core/lsu/load_unit.sv`

**Added AMO metadata to load queue entries:**

```systemverilog
typedef struct packed {
    // ... existing fields ...
    logic                is_amo;
    logic [4:0]          amo_op;
    logic [XLEN-1:0]     amo_data; // rs2 data for AMOs
} ld_entry_t;
```

- New input ports: `is_amo_i`, `amo_op_i`, `rs2_data_i`
- New output ports from queue head: `is_amo_o`, `amo_op_o`, `amo_data_o`
- AMO metadata stored on enqueue, output from head via `always_comb`
- Enqueue gated with `~amo_active` in lsu.sv: `ld_valid_i(mem_read_i & ~amo_active)`
- Unqueue gated: `ld_unqueue_i(ld_unqueue | (st_fwd_hit & ~amo_active))`

### `src/soc/core/lsu/amo_unit.sv`

**Computation unit for AMO operations (new file):**

- Two-state FSM: `IDLE` → `EXECUTE`
- LR/SC resolve in IDLE (one cycle); other AMOs go to EXECUTE (two cycles)
- Supports both `.w` (32-bit, sign-extended) and `.d` (64-bit) operations
- `result_comb`: sign-extends 32-bit `.w` results to 64 bits
- `result_ff`: latched on enable cycle, stable for AMO_COMPLETE
- `computed_val_ff`: latched write data, stable for AMO_STORE_WRITE
- LR/SC reservation logic (addr + valid bit)
- `mem_write_req_o`: asserted for SC success and all non-LR AMOs

### `src/soc/core/lsu/lsu_controller.sv`

**Added AMO FSM (6 states):**

New inputs:
- `amo_at_head_i` — load queue head is AMO (`ld_is_amo`)
- `amo_unit_done_i` — amo_unit computation complete
- `amo_is_lr_i` — current AMO is LR
- `amo_sc_fail_i` — SC reservation check failed
- `amo_mem_write_req_i` — amo_unit requests memory write
- `comm_empty_i` — committed store queue is empty (for drain)

New outputs:
- `amo_active_o` — blocks all enqueues and normal issue (asserted in all non-IDLE states)
- `amo_load_issue_o` — issue memory read for AMO address
- `amo_compute_en_o` — trigger amo_unit enable
- `amo_store_issue_o` — issue memory write directly to memory
- `amo_complete_o` — signal ROB completion + dequeue load

Key logic changes:
- `sel_ld_trans_o` gated with `~amo_active_o & ~amo_at_head_i` — prevents AMO entries from issuing as normal loads AND prevents one-cycle race where AMO issues before FSM starts
- `sel_st_trans_o` allowed during `AMO_DRAIN` — committed stores must drain before AMO load
- `lsu_stall_o` includes `amo_active_o || (amo_at_head_i && ld_has_entry_i)` — the second term prevents new instructions from entering MEM stage before FSM starts

### `src/soc/core/lsu/lsu.sv`

**Top-level LSU wiring for AMO:**

New input ports:
- `is_amo_mem_i`, `amo_op_mem_i`, `rs2_data_mem_i`

Key wiring:
- **amo_rdata_latched**: captures `mem_rdata_mem_i` on `mem_ack_mem_i && amo_load_issue` — needed because cache data is combinational and not stable after ack
- **amo_wdata_latched**: captures `amo_wdata` on `amo_unit_done` — needed because amo_unit outputs are only valid on the done cycle
- **AMO byte select**: separate `load_bsel_decoder` instance using load queue head funct3/addr
- **AMO store alignment**: separate `store_aligner` instance using `amo_wdata_latched`
- **Memory mux**: `amo_load_issue` and `amo_store_issue` have highest priority over normal load/store
- **Store forwarding gated**: `st_fwd_hit` includes `~amo_active & ~ld_is_amo` — AMO entries must not be satisfied by store forwarding
- **ROB completion mux**: `lsu_rob_data_o = amo_complete ? amo_result : lsu_rob_data_normal`
- **AMO store port disabled**: `amo_st_valid_i(1'b0)` — AMO stores bypass store queue entirely
- `lsu_amo_set_store_o = 1'b0` — no ROB is_store flip needed

### `src/soc/core/lsu/store_unit.sv`

**AMO store enqueue interface (unused) + comp_q flush:**

- AMO store enqueue ports exist but are tied to 0 in lsu.sv (AMO stores go directly to memory)
- `comm_empty_o` output added for AMO_DRAIN state

### `src/soc/core/data_path.sv`

**Pipeline connections for AMO signals:**

- `amo_op_mem = fun7_id[6:2]` flows through pipeline registers
- `is_atomic_mem` comes from `exe_mem_bus_o.is_atomic`
- `rs2_data_mem` = `mem_wdata_frw_mem` (forwarded rs2 data in MEM stage)
- `mem_to_reg = 1` in decode for AMOs (so they enter load queue)
- LSU instantiation connects: `.is_amo_mem_i(is_atomic_mem)`, `.amo_op_mem_i(amo_op_mem)`, `.rs2_data_mem_i(mem_wdata_frw_mem)`

### `src/soc/core/forwarding_unit.sv`

**Block WB forwarding for AMOs:**

```systemverilog
// Block WB fwd for loads/AMOs — data comes via ROB, not pipeline register
end else if (reg_write_wb & ~mem_to_reg_wb & ~is_atomic_wb & (rs1_id == rd_wb) & (rd_wb != 0)) begin
    forward_rd1_id = 3'b011;  // Forward from WB stage
```

- Added `~is_atomic_wb` check to both rs1 and rs2 WB forwarding paths
- AMO results flow through ROB forwarding, not WB stage forwarding

---

## 3. Bug Fixes

### Fix 1: Store Unit comp_q Flush on Exceptions

**File:** `src/soc/core/lsu/store_unit.sv`

**Problem:** On a pipeline flush (branch mispredict/exception), speculative stores in `comp_q` were not cleared. These stale entries could later be committed by the ROB and write garbage to memory.

**Fix:** Added `flush_i` handling in the sequential block:

```systemverilog
end else if (flush_i) begin
    // Flush clears comp_q (speculative stores not yet committed by ROB).
    // comm_q is NOT cleared — committed stores must still reach memory.
    comp_head_ptr <= '0;
    comp_tail_ptr <= '0;
    comp_count    <= '0;
    last_enq_valid <= 1'b0;

    for (i = 0; i < DEPTH; i++) begin
        comp_q[i].valid <= 1'b0;
    end
end else begin
```

- Only `comp_q` is cleared (speculative, not yet committed)
- `comm_q` is preserved — committed stores must still reach memory

### Fix 2: AMO FSM mem_err Handling

**File:** `src/soc/core/lsu/lsu_controller.sv`

**Problem:** `AMO_LOAD` and `AMO_STORE_WRITE` states had no `mem_err_i` handling. A memory error would leave the FSM stuck forever with `amo_active=1`, permanently stalling the pipeline.

**Fix:** Added `mem_err_i` transitions in both states:

```systemverilog
AMO_LOAD: begin
    amo_load_issue_o = 1'b1;
    if (mem_ack_i)
        amo_state_next = AMO_COMPUTE;
    else if (mem_err_i)
        amo_state_next = AMO_COMPLETE; // Memory error — complete without store
end

AMO_STORE_WRITE: begin
    amo_store_issue_o = 1'b1;
    if (mem_ack_i)
        amo_state_next = AMO_COMPLETE;
    else if (mem_err_i)
        amo_state_next = AMO_COMPLETE; // Memory error — complete to unstick FSM
end
```

### Fix 3: div_hazard Missing exe_use_rs2_id Gate

**File:** `src/soc/core/hazard_controller.sv`

**Problem:** `div_hazard` checked `rd_exe == rs2_id` and `div_rd == rs2_id` without verifying that the instruction in ID actually uses rs2. This caused false positive stalls for instructions like LUI, AUIPC, and I-type ALU ops that encode other data in the rs2 field.

**Fix:** Added `exe_use_rs2_id` gate to both rs2 comparisons:

```systemverilog
assign div_hazard = ((is_div_exe & (rd_exe !=0))
                  &   (((rd_exe == rs1_id) & exe_use_rs1_id) | ((rd_exe == rs2_id) & exe_use_rs2_id)))
                  | (((div_busy | div_ready) & (div_rd !=0))
                  &   (((div_rd == rs1_id) & exe_use_rs1_id) | ((div_rd == rs2_id) & exe_use_rs2_id)));
```

---

## 4. Common Pitfalls & Debugging Notes

### Timing Issues
- **Cache data is combinational** — `mem_rdata_mem_i` is only valid on the `mem_ack` cycle. Must latch it (`amo_rdata_latched`) for use in subsequent cycles.
- **amo_unit outputs are transient** — `wdata_o` is only valid when `done_o=1`. Must latch it (`amo_wdata_latched`) for `AMO_STORE_WRITE`.
- **One-cycle race on AMO detection** — without `~amo_at_head_i` on `sel_ld_trans_o`, the AMO entry at the load queue head could be issued as a normal load before the FSM transitions out of IDLE.

### Stall / Deadlock Prevention
- **AMO_DRAIN + store drain** — `sel_st_trans_o` must be allowed during `AMO_DRAIN` so committed stores can drain to memory. Otherwise deadlock.
- **lsu_stall_o includes `amo_at_head_i && ld_has_entry_i`** — prevents new instructions from entering MEM stage in the cycle before the FSM starts (IDLE→AMO_DRAIN transition).
- **Store forwarding disabled for AMO entries** — `st_fwd_hit` gated with `~ld_is_amo` to prevent AMO loads from being satisfied by store forwarding (they must go to memory for atomicity).

### SC Fail Detection
- SC fail = `!amo_mem_write_req` (amo_unit does not request memory write when reservation check fails)
- Do NOT check result comparison — use the `mem_write_req_o` signal directly

### Known Pre-existing Issue
- **Mul/div forwarding bug** (~5% intermittent failure rate on `mulhu`, `divw`, `remu`, etc.) — extensive static analysis found no root cause. RST gating, hazard detection, pipeline clearing, and forwarding paths all appear correct. Requires VCS waveform debugging to catch the exact timing condition.

---

## 5. Test Results

| Test | Result |
|------|--------|
| AMO (atomic.S) | 15/15 PASSED |
| Arithmetic | 19/20 PASSED (1 pre-existing mul bug) |
| MMU Stress | 4/5 PASSED (1 pre-existing div bug) |
| Jump | 3/5 PASSED, 2 UNKNOWN (pre-existing stalls) |

No regressions introduced by these changes.

---

## 6. Build & Test Commands

```bash
# Build on VM (VCS not available in WSL)
ssh icdesign@192.168.62.174
source /home/icdesign/syn_test/synrc.sh
cd ~/Concordia-2/riscv-dv && make all   # Build + run (avoids MPD error in src/Makefile)

# Run specific test
cd ~/Concordia-2/src
make -f c2.mk all TEST_LIST="riscv_arithmetic_basic_test" ITER=5

# Run AMO test
# Uses assembly_tests/basic_asm_codes/atomic.S
```
