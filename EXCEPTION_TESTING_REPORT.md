# RISC-V Exception Coverage Testing Report

## Test Date: 2026-04-01
## Simulator: Verilator (custom_tests/exceptions/ directory)

---

## Summary Table

| Cause | Exception Type | Status | Notes |
|-------|---------------|--------|-------|
| 0 | Instruction address misaligned | **BUG** | Wrong mcause (1 instead of 0); pipeline hangs on handler |
| 1 | Instruction access fault | N/A | Only fires via Cause-0 bug (misidentification) |
| 2 | Illegal instruction | **PASS** | Existing test `riscv_illegal_instr_test_0.S` passes |
| 3 | Breakpoint (ebreak) | **PASS** | Existing test `riscv_ebreak_test_0.S` passes |
| 4 | Load address misaligned | **NO TRAP** | Hardware handles transparently; no exception generated |
| 5 | Load access fault | **DEADLOCK** | PMA fault not killing AXI tx; pipeline deadlocks on unmapped load |
| 6 | Store/AMO address misaligned | **NO TRAP** | Hardware handles transparently; no exception generated |
| 7 | Store/AMO access fault | **NO TRAP** | Posted write early-ack ignores PMA fault; store silently completes |
| 8 | Ecall from U-mode | Not tested | Requires U-mode setup (MMU/priv) — deferred |
| 9 | Ecall from S-mode | Not tested | Requires S-mode setup (MMU/priv) — deferred |
| 11 | Ecall from M-mode | **PASS** | Works correctly; terminates simulation via tohost |
| 12 | Instruction page fault | Not tested | Requires MMU/virtual memory — deferred |
| 13 | Load page fault | Not tested | Requires MMU/virtual memory — deferred |
| 15 | Store/AMO page fault | Not tested | Requires MMU/virtual memory — deferred |

---

## Detailed Findings

### PASS: Cause 2 — Illegal Instruction
- Existing test `custom_tests/riscv_illegal_instr_test_0.S`
- Multiple illegal opcodes (0x6B, 0x4B, 0xFFFF002B, 0xFFFFFFFF) tested
- Handler correctly identifies mcause=2, skips +4, mrets
- **Result: Correct**

### PASS: Cause 3 — Breakpoint (ebreak)
- Existing test `custom_tests/riscv_ebreak_test_0.S`
- Tested with ebreak+csrrwi combinations
- Handler correctly identifies mcause=3, skips +4, mrets
- **Result: Correct**

### PASS: Cause 11 — Ecall from M-mode
- Test: `custom_tests/exceptions/ecall_mmode_test.S`
- Two ecalls fired; first skipped (mepc+4, mret), second terminates simulation
- **Result: Correct**

---

### NO TRAP: Cause 4 — Load Address Misaligned
- Test: `custom_tests/exceptions/load_misaligned_test.S`
- Attempted: `lw` to addr+1, addr+2; `ld` to addr+4 (not 8-byte aligned); `lh` to addr+1
- **All loads executed without trapping**; data returned correctly (hardware transparent misaligned)
- This is valid RISC-V behavior (implementations may handle misaligned in hardware)
- BUT: means the core does NOT support software-emulation path via exception
- **Result: Hardware transparent (no trap) — implementation choice, not a spec violation**

### NO TRAP: Cause 6 — Store Address Misaligned
- Test: `custom_tests/exceptions/store_misaligned_test.S`
- Attempted: `sw` to addr+1, addr+2; `sd` to addr+4; `sh` to addr+1
- **All stores executed without trapping**; simulation ended normally via ecall
- Same hardware-transparent behavior as load misaligned
- **Result: Hardware transparent (no trap) — implementation choice, not a spec violation**

---

### BUG: Cause 0 — Instruction Address Misaligned
- Test: `custom_tests/exceptions/instr_misaligned_test.S`
- Jump via `jalr x0, t0, 0` to `target_misaligned_1` (address 0x80000072, at +2 from 4-byte boundary)
- **Expected:** mcause=0 (instruction address misaligned)
- **Observed:** mcause=1 (instruction access fault) — wrong cause code!
- Additionally: the exception is tagged to PC=0x8000004c (instruction AFTER the jalr) — potentially wrong mepc
- **Root cause:** The IFU detects the misaligned fetch as an access fault rather than a misalignment fault
- **Impact:** Trap handler dispatches wrong path; "instruction misaligned" software handler never runs
- **Severity: Medium** (compliance bug; trap still fires, wrong cause)

---

### MAJOR BUG: Cause 5 — Load Access Fault (DEADLOCK)
- Test: `custom_tests/exceptions/load_access_fault_test.S`
- Attempted: `lw` from 0x40000000 (unmapped; SelRegions[0]=1 in adrdecs)
- **Expected:** PMA checker fires PMALoadAccessFaultM → mcause=5 → trap handler
- **Observed:** Pipeline deadlocks permanently
  - `exception_inflight=1, rob_stall_id=1` — ROB head instruction is stuck
  - The load is issued to the AXI bus (arvalid asserts) but arready never asserts
  - No slave is connected at 0x40000000 in the simulation memory model
  - Pipeline stalls indefinitely; watchdog fires at 3ms simulation time
- **Root cause:** PMALoadAccessFaultM signal is not aborting the AXI transaction. The load bypasses the PMA fault and proceeds to issue on the AXI bus. When no slave responds, arready is never seen, and the L2 cache outport stays in read_active state indefinitely.
- **Severity: CRITICAL** — any load to an unmapped address deadlocks the entire pipeline permanently

---

### NO TRAP: Cause 7 — Store Access Fault
- Test: `custom_tests/exceptions/store_access_fault_test.S`
- Attempted: `sw`/`sd`/`sb` to 0x40000000, 0x50000000, 0x60000000 (all unmapped)
- **Expected:** PMA checker fires PMAStoreAmoAccessFaultM → mcause=7 → trap handler
- **Observed:** All stores completed silently, simulation ended normally via ecall
- **Root cause:** The `l2_cache_outport_32` module issues an early write ack (`early_wr_ack_q`) when the write burst STARTS, before any AXI response. PMA fault does not prevent the AW/W transaction from being issued. The store's early ack satisfies the pipeline before the AXI error (if any) arrives.
- **Severity: HIGH** — stores to unmapped regions silently succeed; no exception generated; potential data corruption and silent fault masking
  - Note: Unlike loads, this doesn't DEADLOCK because the posted write is immediately acked

---

## Files Created

| File | Purpose |
|------|---------|
| `custom_tests/exceptions/load_misaligned_test.S` | Tests causes 4 (load misaligned) |
| `custom_tests/exceptions/store_misaligned_test.S` | Tests cause 6 (store misaligned) |
| `custom_tests/exceptions/ecall_mmode_test.S` | Tests cause 11 (ecall M-mode) |
| `custom_tests/exceptions/instr_misaligned_test.S` | Tests cause 0 (instr misaligned) |
| `custom_tests/exceptions/load_access_fault_test.S` | Tests cause 5 (load access fault) |
| `custom_tests/exceptions/store_access_fault_test.S` | Tests cause 7 (store access fault) |

---

## Key Defects to Prioritize

1. **[CRITICAL] Cause 5: Load access fault → pipeline deadlock**
   - Any `ld/lw/lh/lb` to an unmapped physical address permanently stalls the pipeline
   - Fix needed in: LSU/MMU integration — `PMALoadAccessFaultM` must kill the AXI AR transaction

2. **[HIGH] Cause 7: Store access fault → silent success**
   - Stores to unmapped addresses silently succeed without exception
   - Fix needed in: LSU → PMA fault must prevent AW/W transaction and signal exception before early-ack

3. **[MEDIUM] Cause 0: Instruction misaligned → wrong mcause (1 instead of 0)**
   - The IFU generates access fault instead of address-misaligned for misaligned jump targets
   - Fix needed in: IFU fetch exception classification

---

## Deferred

Page fault testing (causes 12, 13, 15) and U/S-mode ecalls (causes 8, 9) require:
- Virtual memory enabled (satp programmed, page tables set up)
- Privilege level switching
These are deferred for a dedicated MMU/privilege testing phase.
