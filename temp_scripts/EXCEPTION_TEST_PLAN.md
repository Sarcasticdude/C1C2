# Exception Test Plan — Linux Boot Target
# Concordia-2 RV64IMAC

Linux on RISC-V requires correct handling of virtually every exception and
interrupt type. This document lists all tests that should pass before
attempting a Linux boot, grouped by priority.

---

## Status Legend
- ✅ PASS — implemented and verified
- ❌ FAIL — known broken, not yet fixed
- ⬜ UNTESTED — not yet tested
- 🔴 CRITICAL — Linux will not boot without this
- 🟡 IMPORTANT — Linux will likely crash or misbehave
- 🟢 NICE — quality/robustness, not strictly required for first boot

---

## Synchronous Exceptions

### Already Verified ✅

| Cause | Name | Priority | Notes |
|-------|------|----------|-------|
| 0 | Instruction address misaligned | 🟡 | Fixed: detect via `pc_sel_mem & \|pc_jump_mem[1:0]` |
| 4 | Load address misaligned | 🟡 | Fixed: detect from `fun3_mem + mem_addr` at MEM stage |
| 5 | Load access fault | 🔴 | Fixed: MEM-stage pmachecker gates LSU enqueue |
| 6 | Store/AMO address misaligned | 🟡 | Fixed: same as cause 4 |
| 7 | Store/AMO access fault | 🔴 | Fixed: MEM-stage pmachecker gates LSU enqueue |
| 11 | Environment call from M-mode | 🔴 | Working (used to terminate tests via tohost) |

---

### Needs Testing ⬜

#### Cause 1 — Instruction Access Fault
- **Priority:** 🟡
- **What Linux needs:** kernel handles bad instruction fetches; also fires if
  PMP blocks S/U-mode code execution
- **Test:** jump to a physical address outside all mapped regions
  (e.g. 0x40000000); verify mcause=1, mepc=jump instruction
- **Test:** configure PMP to block U-mode execution of a region, attempt fetch

#### Cause 2 — Illegal Instruction
- **Priority:** 🔴
- **What Linux needs:** the kernel emulates certain instructions (e.g. FPU ops
  if FPU absent, misaligned atomics). Linux's `do_trap_insn_illegal` must fire
- **Tests:**
  - `0x00000000` (all-zeros) → mcause=2
  - Invalid opcode (e.g. `0xFFFFFFFF`) → mcause=2
  - Privileged instruction in U-mode (e.g. `mret` from U-mode) → mcause=2
  - CSR access with insufficient privilege → mcause=2

#### Cause 3 — Breakpoint (ebreak)
- **Priority:** 🟢
- **What Linux needs:** used by debuggers and BUG() macro
- **Test:** `ebreak` in M-mode, S-mode, U-mode; verify mcause=3, mepc=ebreak

---

## Privilege Mode Transitions

#### Cause 8 — Environment Call from U-mode
- **Priority:** 🔴
- **What Linux needs:** ALL Linux system calls (read, write, mmap, fork…) use
  `ecall` from U-mode. Without this, no userspace program runs
- **Test:** mret to U-mode (`mstatus.MPP=0`), execute `ecall`; verify mcause=8
- **Test:** handler mrets back to U-mode (sret or mret with MPP=0)
- **Test:** scause=8 when delegated via `medeleg`

#### Cause 9 — Environment Call from S-mode
- **Priority:** 🔴
- **What Linux needs:** Linux communicates with M-mode firmware (OpenSBI) via
  S-mode ecall for timer setup, IPI, RFENCE, etc.
- **Test:** mret to S-mode (`mstatus.MPP=1`), execute `ecall`; verify mcause=9

---

## Virtual Memory / Page Faults

These require Sv39 page table setup. All are critical for Linux:

#### Cause 12 — Instruction Page Fault
- **Priority:** 🔴
- **What Linux needs:** demand paging of executable mappings, exec(2)
- **Test:** enable Sv39 (set SATP), create PTE with no valid mapping, jump to
  that virtual address; verify mcause=12, stval=faulting VA
- **Test:** PTE with valid=0 triggers fault
- **Test:** PTE with X=0 (no-execute) triggers fault on fetch

#### Cause 13 — Load Page Fault
- **Priority:** 🔴
- **What Linux needs:** demand paging, copy-on-write forks, memory-mapped files
- **Test:** enable Sv39, load from unmapped VA → mcause=13, stval=faulting VA
- **Test:** PTE with R=0 (no-read) → mcause=13
- **Test:** U-mode access to supervisor-only page (U=0) → mcause=13

#### Cause 15 — Store/AMO Page Fault
- **Priority:** 🔴
- **What Linux needs:** copy-on-write on fork (dirty bit), mmap(MAP_ANONYMOUS)
- **Test:** enable Sv39, store to unmapped VA → mcause=15
- **Test:** PTE with W=0 (read-only) → mcause=15
- **Test:** dirty-bit update (if SVADU not supported, SW dirty-bit emulation)
- **Test:** AMO to write-protected page → mcause=15

---

## Exception Delegation (medeleg/mideleg)

Linux runs in S-mode and expects most exceptions delegated to it via medeleg.

- **Priority:** 🔴
- **Tests:**
  - Set `medeleg` to delegate causes 8, 12, 13, 15 to S-mode
  - Trigger each → verify `scause` (not `mcause`), `sepc`, `stvec` used
  - Verify `medeleg` bits work independently (delegate some, not others)
  - Non-delegated exception in S-mode still goes to M-mode (mcause set)

---

## Interrupts

### Machine-level (before delegation)

#### Cause 0x80000007 — Machine Timer Interrupt (MTI)
- **Priority:** 🔴
- **What Linux needs:** Linux uses SBI timer (via S-mode ecall to M-mode) for
  the scheduler tick. M-mode firmware handles MTI and injects STI
- **Test:** write `mtimecmp` in CLINT to `mtime+N`; wait; verify MTI fires,
  `mcause=0x80000007`, handler clears by updating `mtimecmp`

#### Cause 0x80000003 — Machine Software Interrupt (MSI)
- **Priority:** 🟡
- **What Linux needs:** IPIs (inter-processor interrupts) on SMP systems
- **Test:** write `msip` register in CLINT; verify MSI fires

#### Cause 0x8000000B — Machine External Interrupt (MEI)
- **Priority:** 🟡
- **What Linux needs:** UART, storage device interrupts via PLIC
- **Test:** configure PLIC priority/enable, trigger a GPIO or UART interrupt,
  verify MEI fires and PLIC claim/complete cycle works

### Supervisor-level (delegated via mideleg)

#### Cause 0x80000005 — Supervisor Timer Interrupt (STI)
- **Priority:** 🔴
- **What Linux needs:** the primary timer interrupt seen by the Linux kernel
- **Test:** delegate MTI → STI via mideleg, set timecmp, verify STI fires in
  S-mode via `scause`

#### Cause 0x80000001 — Supervisor Software Interrupt (SSI)
- **Priority:** 🟡
- **What Linux needs:** SMP IPIs delivered to S-mode

#### Cause 0x80000009 — Supervisor External Interrupt (SEI)
- **Priority:** 🟡
- **What Linux needs:** device interrupts delegated to Linux

---

## Nested / Edge Cases

| Test | Priority | Description |
|------|----------|-------------|
| Exception in exception handler | 🟡 | Ensure mepc/mcause are saved on nested trap |
| mret to wrong privilege | 🟡 | mret with stale MPP — should not fault |
| Exception during page table walk (HPTW) | 🔴 | Access fault mid-walk → correct mcause |
| Misaligned access with ZICCLSM | 🟢 | If ZICCLSM supported: misaligned load/store transparent, no exception |
| AMO to misaligned address | 🟡 | Misaligned AMO → cause 6 (addr misaligned) |
| AMO to unmapped address | 🟡 | AMO to unmapped → cause 7 (access fault) |
| WFI in U-mode | 🟢 | Should trap as illegal instruction if TW=1 in mstatus |
| SFENCE.VMA | 🔴 | Must flush TLB; test that stale TLB entry is not used after remap |
| PMP violation in S-mode | 🟡 | PMP configured to block S-mode → cause 1/5/7 |

---

## Recommended Test Order

1. Cause 2 (illegal instruction) — needed before privilege switching tests
2. Cause 8/9 (U/S-mode ecalls) — needed before any S-mode work
3. Exception delegation (medeleg) — needed before page fault tests
4. Cause 12/13/15 (page faults) — requires Sv39 page table in assembly
5. Timer interrupt (MTI → STI delegation) — needed for scheduler
6. SFENCE.VMA — needed for any TLB-coherent virtual memory test
7. Nested exceptions, PMP, edge cases

---

## Infrastructure Needed

- **Sv39 page table builder**: ~40-line assembly stub that populates a
  2-level page table for a small VA range and sets SATP
- **S-mode harness**: _start that drops to S-mode via mret before the test
- **Privilege stack**: tests that exercise M→S→U→ecall→S→ecall→M chains
