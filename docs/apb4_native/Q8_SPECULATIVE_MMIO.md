# Q8: Does the Core Read a Peripheral Twice?

Status: **verified in simulation and fixed (F11)**, 2026-11-26.

An interrupt taken while an uncached load was waiting for, or finishing, its bus read squashed the load after the read had already reached the peripheral. The load then ran again: the read side effect happened twice. Stores are not affected.

A first reading of the RTL suggested that wrong-path (speculative) loads issue reads. Simulation shows that is **not** how it happens. Branches resolve in MEM, before a younger load can issue. The real mechanism is interrupt replay, described in §2.

## 1. Tests

All tests are in `tests/directed/perif/`.

| Test | What it does | Before F11 | After F11 |
|---|---|---|---|
| `q8_uart_csr_replay.S` | UART1 loopback holds bytes A, B. `msip` is pending with MIE = 0. Then `divu` ; `csrsi mstatus,MIE` ; `lwu RBR`. Case 2 replaces the `csrsi` with a plain CSR write; case 3 is a control | **case 1: 8/8 A lost** (returns B); cases 2 and 3 clean | 0/8 lost |
| `q8_plic_csr_replay.S` | The same with the PLIC claim register (UART1 RDA pending as source 6) | **8/8 claims lost** (returns 0); 16 claim reads on the bus for 8 retired loads | 0/8 lost |
| `q8_uart_irq_replay.S`, `q8_plic_claim_replay.S` | `msip` raised, then a 0..63-iteration delay sweep before one RBR / claim read | clean (the `msip` store occupies the same uncached FSM, so the interrupt is always pending before the load can issue) | clean |
| `q8_exc_replay.S` (BL-03) | `divu` ; older exception (misaligned load / illegal instruction / PSLVERR fault) ; `lwu RBR`, handler skips the faulting instruction | **8/8 lost in each exception case** | 0/8 (with fix 4) |
| `q8_exc_plic_replay.S` (BL-03) | `divu` ; illegal instruction ; `lwu CLAIM` | **1/8 claims lost** | 0/8 (with fix 4) |
| `*_div.S` variants | As above with a `divu` before the load | clean (64 reads issued before the load was the ROB head, but no interrupt landed in the window) | clean |

The deterministic tests are in the perif suite. The sweep variants are not (`make -C tests/directed/perif q8`).

Simulators used:
- the regression's `PERIF_TEST` build;
- a build with the **115 Linux-bitstream defines** (`docs/BITSTREAM_DEFINES.md`, minus three board-only clock/JTAG defines), with and without the fix.

Monitor: `src/tb/q8/q8_uc_mon.sv`, a TB-only bind under `+define+Q8_MON`. It logs every uncached read the core puts on AXI, with ROB head and id. With `+q8_cyc` it also prints a per-cycle trace.

## 2. Mechanism (from the per-cycle trace)

```
c=71123  trap=1 take_int=1 commit=1  uc rdreq=1 (RBR load waiting in MEM/LSU)
c=71124  trap=0                      ROB already reset (head=0); LSU still presents the load: rdreq=1
c=71125  AR handshake -> RBR read on the APB bus   <- the squashed load pops byte A
...      handler, mret, the load is re-executed -> reads byte B
```

Two gaps in the existing guard (`int_boundary_ok` in `data_path.sv`, which blocked interrupts only while `uc_state_q != IDLE & ~uc_ack_q`):

1. **Stale request after a trap.** The LSU does not cancel an in-progress load when a trap resets the ROB, and keeps presenting it. The uncached FSM launched it one cycle after the trap.
2. **Uncovered windows.** The launch cycle itself, and the time between `uc_ack_q` and the load's retirement, were not covered. In those windows an interrupt taken at an older instruction's commit squashes a load whose read is already done. This is reachable when the load issues before it is the ROB head, e.g. behind a `divu` (seen 64 times in the `_div` runs).

Stores are safe: they reach the bus only from the committed-store queue (`data_path.sv` UC FSM comment).

## 3. Fix (F11, `UC_RD_INT_GUARD`, `src/soc/core/data_path.sv`)

1. The uncached FSM does not launch a read in a trap cycle (`uc_rd_fire_ok = ~trap`).
2. A read request still pending when a trap is taken is marked stale (`uc_rd_stale_q`). The FSM completes it **without a bus access** (dummy `uc_ack_q`, data 0), so the LSU's in-flight state clears exactly as before. The data is discarded by the LSU's stale-completion logic.
3. From launch until that load retires (`uc_rd_live_q`), interrupts are held off (`int_committed_busy`). A trap (synchronous exception) clears the guard. A sim-only `$error` fires if the guard is ever held for 200 000 cycles.

On by default. `+define+NO_UC_RD_INT_GUARD` restores the old behaviour for comparison. No new combinational loops: the Verilator UNOPTFLAT list is identical before and after.

Residual case (BL-03), found reachable and fixed on 2026-12-04: a *synchronous exception* of an older instruction squashed a younger uncached read that had already issued. The estimate above ("late faults only") was wrong: exceptions are recorded in MEM but taken at commit, and younger instructions keep flowing, so any exception behind a slow older instruction reached it (`q8_exc_replay`: misaligned load, illegal instruction and PSLVERR fault, 8/8 bytes lost each; `q8_exc_plic_replay`: claims lost). Fix 4 below.

4. **`UC_RD_HEAD_ONLY` (BL-03):** an uncached read is launched only when its load is the ROB head, so every older instruction has committed and none can trap afterwards. Interrupts at the load's own boundary stay covered by points 1-3. `+define+NO_UC_RD_HEAD_ONLY` restores the old behaviour.

## 4. Effect on peripherals (before the fix)

| Register (read side effect) | Effect of a replayed read |
|---|---|
| PLIC claim | Source claimed by the squashed read, never completed: **wedged until reset**; the replay returns 0 |
| UART RBR | Byte lost |
| UART LSR / IIR / MSR | Error bits, THRE interrupt or modem deltas cleared before software sees them |
| SPI SPDR / SPI2 burst | RX byte, or 8 SD bytes, lost |
| GPIO, I2C, PTC | No read side effects: unaffected |

Its likely appearance on silicon is a rare lost console character or a dead interrupt source. **No silicon defect has been tied to it.**
