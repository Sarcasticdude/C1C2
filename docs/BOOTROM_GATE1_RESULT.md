# Boot ROM — gate 1 result: the ROM is architecturally unreachable

**Date:** 2026-09-29
**Verdict:** FAILED on first run, **FIXED and PASSING as of 2026-09-29**. Two independent
blockers were found and both are fixed; the boot ROM now executes. See "Resolution" at the end.
**Blocks:** every later gate in `SD_BOOT_PLAN.md`. Nothing can boot from the ROM until this is fixed.

---

## What was run

| | |
|---|---|
| Sim | `src/obj_dir_bootrom/Vtb_bootrom`, built from `src/verilator_bootrom.f` (`filelist_ver.f` + `BOOT_FROM_ROM`) |
| Reset PC | `0xFFFFF000` — confirmed applied, see below |
| ROM contents | 8-instruction smoke test (markers, one store to RGPIO_OUT, `ecall`), assembled `norvc` |
| Command | `./obj_dir_bootrom/Vtb_bootrom +sim_timeout=20000` |

`rom.mem` loaded cleanly — no `$readmem file not found` warning for it. (Verilator resolves the
bare `$readmemh("rom.mem", ...)` against the **run directory**, not the source directory as
Vivado does, so `src/rom.mem` is a symlink to `soc/core/rom.mem`. Without it the array stays
all-zero and the failure looks identical to this one. Check that warning first, always.)

## What happened

The very first instruction fetch faults:

```
CSR_DBG: trap! mepc <= 00000000fffff000  (cinst_pc=00000000fffff000)
         exception_i=1 trap_priv=11 e_code=1 trap_cause=1 mtval=00000000fffff000
```

`trap_cause=1` is **Instruction Access Fault**, `mtval` is the boot ROM base. The core then
vectors to `mtvec=0`, finds zeros (`c.unimp`), and re-traps forever — the trace is an endless
loop at PC `0x00000004`.

Two things this proves immediately:

- **The reset vector works.** `mepc` is exactly `0xFFFFF000`, so `BOOT_FROM_ROM` took effect and
  the core really did start at the boot ROM base. That part of the plan is confirmed.
- **The fetch never reached the ROM.** It was rejected before any ROM data could be returned.

## Root cause: TWO independent blockers, and the first one is a one-line bug

`C2_IAF_WITNESS` is on in `filelist_ver.f`, and it names the faulting term exactly:

```
MMU_DBG[I]: InstrAccessFault VA=0xfffff000 PA=0xfffff000  PMA=1  PMP=0  TLBMiss=0
```

**`PMA=1`, `PMP=0`.** The fault comes from the core's **Physical Memory Attribute** checker, not
from PMP and not from a bus error. It fires *before* any bus transaction: the core decides
`0xFFFFF000` is not executable memory and refuses the fetch outright.

### Blocker A — the PMA map puts the boot ROM at the wrong address

`soc/core/rv64gc/config.vh:171-173`:

```systemverilog
localparam logic        BOOTROM_SUPPORTED = 1;
localparam logic [63:0] BOOTROM_BASE      = 64'h00001000;   // <-- stock CVW default
localparam logic [63:0] BOOTROM_RANGE     = 64'h00000FFF;   // 4 KB, correct
```

The region is enabled and its 4 KB size already matches `soc_top`'s decoder and the widened
`rom.sv` exactly. Only the **base** is wrong: it is the upstream CVW/wally default `0x00001000`,
never retargeted to Concordia-2's `0xFFFFF000`. No PMA region covers the reset PC, so every
fetch there is rejected.

Fix is one constant:

```systemverilog
localparam logic [63:0] BOOTROM_BASE = 64'hFFFFF000;
```

Worth noting: the rest of that table is stock CVW defaults too (`UART_BASE 0x10000000`,
`GPIO_BASE 0x10060000`, `SPI_BASE 0x10040000`, `CLINT_BASE 0x02000000`,
`PLIC_BASE 0x0C000000`) and none match this SoC's real map (UART1 `0x20000000`, GPIO
`0x20000100`, SPI2 `0x20000280`, CLINT `0x20010000`, PLIC `0x21000000`). Normal operation
survives because `UNCORE_RAM_BASE/RANGE` covers `0x80000000`-`0x87FFFFFF`, which is all Linux
fetches from. **That table deserves an audit of its own** — out of scope here, but it is a
latent trap.

### Blocker B — the core does not read the boot ROM port

Fixing Blocker A alone is not enough. `soc_top.sv` builds a complete boot-ROM path:

```
rom_instance (soc_top.sv:1974) -> rom_inst_reg -> mux2x1 -> inst -> core
                                                   sel_boot_rom_ff
```

`inst` is still a declared port on the core (`rv64imac_top.sv:26`), so `soc_top`'s `.*`
connection binds it silently and no tool warns. **But nothing inside the core reads it:**

```systemverilog
// rv64imac_top.sv:274
// assign inst_if = inst;   //Changed when inst cache was moved inside core, ...
```

`inst_if` is driven entirely from `icache_rdata` (`rv64imac_top.sv:874-882`). The `inst` port is
a dangling input. So even with PMA fixed, the fetch would go through `cvw_icache_wrap` to AXI,
which decodes exactly one range (`axi_intercon.sv:278`, `0x80000000`-`0x88000000`) — and
`0xFFFFF000` is undecoded.

This is the same pattern as earlier defects in this SoC: **correct logic that was never
connected.** The ROM, decoder and mux are all right; the wire into the core was removed when the
I-cache moved inside, and no flow fetched from the ROM so nobody noticed.

## Expected on silicon (UNVERIFIED — worth 5 minutes to confirm)

`wrap_c2fix12.tcl:73` sets `::CVW_ICACHE 1`, and `config.vh` is not define-gated, so the
shipping bitstream should behave identically: instruction access fault at `0xFFFFF000` on every
power-on, then a trap loop at `mtvec=0`.

**This is an inference from simulation, not a measurement.** The FPGA define set differs from
`filelist_ver.f`. To convert it to a measurement: halt the board immediately after power-on,
*before* OpenOCD sets `pc`, and read `mcause` (expect 1) and `mepc` (expect `0xFFFFF000`).

Nobody would have seen this in normal use: OpenOCD halts the core, writes DRAM, sets
`pc=0x80000000` and resumes, overriding the reset vector entirely. A board idling in a trap loop
before the debugger attaches looks exactly like a board idling.

This corrects `SD_BOOT_PLAN.md` §5.1: the boot ROM has not merely "never executed a real
program" — it has never successfully executed *anything*, including the 5-instruction atomics
probe checked into `rom.mem`.

## What has to change

Blocker A is mandatory either way. For Blocker B, two options:

1. **Make the ROM an AXI slave** and add a decode rule for `0xFFFFF000`-`0xFFFFFFFF`
   (`axi_intercon.sv:278`). Reuses the existing fetch protocol untouched, leaves the fetch
   critical path alone, and boot fetches become cacheable. Costs an AXI port. **Recommended.**
2. **Restore the port into the fetch mux** — select `inst` over `icache_rdata` when
   `sel_boot_rom_ff` is high. Sounds like one line, but `inst_if` is a register-backed hold
   gated on `icache_ack && !redirect_active && !span_stale_ack`, and the comments there
   reference a silicon PC/icache desync this machinery exists to fix. A ROM bypass skips the
   ack/stale-address protocol entirely, so `icache_stall` and the IADU handshake have to behave
   for a fetch that never acks. The real cost is protocol integration, not timing.

Moving the reset vector into DRAM was considered and rejected: DRAM contents are undefined at
power-on, which is exactly what a boot ROM exists to solve.

A decision here is needed before any bootloader code is worth writing.

## Gates that were NOT reached

3, 4, 5, 6, 7 — all blocked. Note also that `tb_mig_top` instantiates `soc_top`, **not**
`soc_top_synth_wrapper`, so the `sd_*` ports, GPIO[1]=MISO and `sd_reset` on GPIO[9] do not
exist in this harness. SPI/card gates will need TB-level wiring or the real board regardless.

## Reproducing

```bash
cd /home/ali/yocto_ACT/Concordia-2/src
ln -sfn soc/core/rom.mem rom.mem          # $readmemh resolves against CWD under Verilator
./obj_dir_bootrom/Vtb_bootrom +sim_timeout=20000 2>&1 | grep "CSR_DBG: trap!" | head -1
```

Rebuild: `verilator --timing --binary -f verilator_bootrom.f --top-module tb_mig_top --Mdir obj_dir_bootrom -o Vtb_bootrom` (~25 s).

Test source: `src/soc/core/rom_gate1.S` (build recipe in its trailer). `rom.mem` currently holds
the gate-1 program so the test can be re-run after a fix; the original atomics probe is preserved
at `src/soc/core/rom.mem.bak_atomicsprobe`.

**Do not commit `src/rom.mem` as a regular file.** It is a symlink that exists only because
Verilator resolves `$readmemh` against the run directory. A `git add -A` that turns it into a
real copy creates a stale second ROM image that silently shadows `soc/core/rom.mem`.


---

# Resolution — 2026-09-29

Both blockers fixed. **Gate 1 PASSES: the boot ROM executes for the first time.**

## Confirmation sequence

Each fix was confirmed independently, so a pass cannot be an accident of two changes landing
together:

| Step | Change | Result |
|---|---|---|
| 0 | baseline | `trap_cause=1` (access fault), `PMA=1` at `0xFFFFF000` |
| 1 | `config.vh BOOTROM_BASE` alone | **no change** — proved `BOOTROM_BASE` is dead config |
| 2 | + `adrdecs.sv` bootromdec | `PMA=1` count → **0**; fault moved to `trap_cause=2` (illegal instruction) — Blocker A fixed, Blocker B isolated |
| 3 | + ROM as AXI slave | **0 traps, all markers correct** |

Step 1 is the important one: editing `BOOTROM_BASE` changed nothing, which is how the *real*
Blocker A was found — the stock CVW `bootromdec` in `adrdecs.sv` is commented out, so no decoder
read that constant at all.

## Gate 1 output

```
reg_file[18] = 0x0000000000000111   marker 1: fetched from ROM
reg_file[19] = 0x0000000000000222   marker 2: sequential fetch
reg_file[20] = 0x0000000020000104   lui+addi computed RGPIO_OUT
reg_file[21] = 0x0000000000008000   1<<15
reg_file[22] = 0x0000000000000333   marker 3: survived the store
[COSIM] retired instructions traced = 7      (8th is the terminating ecall)
[GUARDCNT] cycles=96
0 traps
```

## Changes made

| File | Change |
|---|---|
| `soc/core/rv64gc/config.vh` | `BOOTROM_BASE` `0x00001000` → `0xFFFFF000` |
| `soc/core/mmu/adrdecs.sv` | `SelRegions` `[11:0]`→`[12:0]`; new `bootromdec` on `[12]` (AccessRX) |
| `soc/core/mmu/pmachecker.sv` | `SelRegions` widened; ROM added to `IdempotentRegion` only |
| `soc/AxiInterconnect/axi_intercon.sv` | `NoSlaves` 2→3, `NoAddrRules` 1→2, AddrMap idx 2, `slaves_req/resp[2:0]`, `o_rom_*`/`i_rom_*` ports + assigns |
| `soc/AxiInterconnect/axi_intercon.vh` | `rom_*` wires + port connections |
| `soc/soc_top.sv` | boot ROM is now `axi_mem_slave` on xbar port 2; removed `rom_instance`, `rom_inst_reg`, `sel_boot_rom_ff`, `rom_imem_inst_sel_mux`; `inst` tied to NOP |

The three facts that must agree now do:

```
reset PC     data_path.sv  PC_inst RESET_VALUE  = 0xFFFFF000
PMA execute  adrdecs.sv    bootromdec           = BOOTROM_BASE/RANGE (config.vh)
bus decode   axi_intercon  AddrMap idx 2        = 0xFFFFF000..0xFFFFFFFF
```

## Deliberate design choices

- **ROM is executable but NOT cacheable.** It is absent from `pmachecker.sv`'s `CacheableRegion`,
  so boot fetches issue as uncached reads straight to the slave. Same as CVA6, whose boot ROM is
  in `ExecuteRegion` but not `CachedRegion`.
- **ROM is idempotent.** Added to `IdempotentRegion` so the fetch path may read it speculatively
  and redundantly. A read-only ROM has no side effects.
- **Writes are blocked upstream.** `bootromdec` uses `AccessRX`, so a store to `0xFFFFF000` takes
  a `PMAStoreAmoAccessFault` at the PMA check and never reaches the bus. `axi_mem_slave` being
  writable is therefore unreachable — the ROM-ness is enforced by PMA, not by the memory.
- **`end_addr` is `0xFFFFFFFF`, not a wrap to zero.** `addr_decode.sv:129` asserts
  `start_addr < end_addr`, so the natural range cannot be expressed. The cost is one byte: a beat
  whose address is exactly `0xFFFFFFFF` does not decode. Fetch is always ≥4-byte aligned and the
  decoder only inspects the beat's start address, so an aligned 8-byte fetch at `0xFFFFFFF8`
  still matches. **Do not copy this pattern to a data region.**
- **`sel_boot_rom` was kept**, because `soc_top.sv:1853` still uses it to steer `imem_addr` away
  from the legacy wishbone imem when the PC is in the ROM window. Only the instruction-mux side
  door was removed.
- **The dangling `inst` port on `rv64imac_top` was NOT removed.** It is tied to a NOP instead.
  The core is instantiated with `.*`, and dropping a port from a `.*` instantiation is exactly
  how connections have been silently lost in this codebase before. Port removal is a separate
  change that should be gated by `check_pins.sh`.

## Two init files, do not confuse them

| File | Format | Consumer |
|---|---|---|
| `soc/core/rom.mem` | 32-bit words, bare hex | `rom.sv` (now unused by the fetch path) |
| `src/rom_bytes.mem` | **one hex byte per line** | `axi_mem_slave` `byte mem[]` — this is the live one |

Both are generated from `soc/core/rom_gate1.S`. `rom.sv` is still compiled but no longer in the
fetch path; removing it is follow-up cleanup.

## Still to do

- **Measure on silicon.** Everything here is simulation. A bitstream build plus a power-on halt
  reading `mcause`/`mepc` would confirm the fix on the board.
- **`check_pins.sh src/filelist_ver.f 14`** — the dropped-connection gate, not yet run against
  these edits.
- **Audit the rest of the PMA table.** `UART_BASE 0x10000000`, `GPIO_BASE 0x10060000`,
  `SPI_BASE 0x10040000`, `CLINT 0x02000000`, `PLIC 0x0C000000` in `config.vh` are all stock CVW
  defaults that match nothing in this SoC. They are dead like `BOOTROM_BASE` was — `adrdecs.sv`
  uses `*_BASE_ADDRESS` names instead — but the dead constants invite exactly the wrong edit.

---

# CONFIRMED ON SILICON — 2026-09-29

Gate 1 passes on the board. **The boot ROM has executed for the first time in this SoC's history.**

| | |
|---|---|
| Bitstream | `src/out_bootrom/soc_top_synth_wrapper_y2.bit`, md5 `479f4255…`, 3 825 906 B |
| Board | Nexys A7-100T, serial 210292BFA3E3 |
| Test | `./test_bootrom_silicon.sh <bit>` |
| ROM payload | 256 distinct instructions (`soc/core/rom_fill256.S`) |

```
pc     = 0000000000000000
x18    = 0000000000000111   marker 1: fetched from ROM            <- want 111
x19    = 0000000000000222   marker 2: sequential fetch            <- want 222
x22    = 0000000000000333   marker 3: survived the store          <- want 333
x23    = 00000000000007ab   marker 4: reached word 254            <- want 7ab
mcause = 0000000000000001
mepc   = 0000000000000004
```

**All four markers correct.** `x23 = 0x7AB` is set at word 254, so every one of the 256 ROM
words was fetched, decoded and retired on silicon.

`mcause=1` at `mepc=4` is the **expected** end state, not a failure: the test program terminates
with `ecall`, there is no handler, `mtvec` is 0, so the core traps to 0, executes zeros and
faults. The markers survive because an illegal instruction faults before touching any register.

That end state is also why the register file — not the PC — is the discriminator here. A core
that never executed the ROM would sit in the *same* trap loop with the same `pc`/`mcause`/`mepc`.
Only the markers separate the two cases.

## Bitstream quality vs the shipped build

| | c2fix12 (shipped, boots Linux) | out_bootrom |
|---|---|---|
| Slice LUTs | 57 209 (90.24%) | 58 295 (91.95%) |
| LUT as Memory | 974 (5.13%) | **974 (5.13%)** — unchanged |
| Slice Registers | 44 764 (35.30%) | 45 158 (35.61%) |
| WNS / TNS | 1.316 / 0.000 | 0.958 / 0.000 |
| WHS (guard-adjusted) | −0.041 → **+0.259** | −0.041 → **+0.259** |
| DRC LUTLP-1 | 0 | **0** |
| ERRORs | 0 | **0** |

Setup slack fell from 1.316 to 0.958 ns across the six hold-fix iterations — the loop trades
setup for hold attempts. At core_clk ≈ 10.156 MHz (98.4 ns period) that is still ~1% of the
period in hand, and `TNS = 0.000` means no path violates. Not a concern.

**The ROM contents are nearly free.** 256 real, distinct instructions cost **+51 LUTs** over a
ROM holding 8 instructions and 1016 zeros (run 1: 58 244). The +1 086 over baseline is almost
entirely the third AXI crossbar slave port and its FSM, and that cost is fixed regardless of what
the ROM holds. `LUT as Memory` did not move at all — Vivado built the ROM as logic, not
distributed RAM.

Consequence for stage 0: **ROM size is not a constraint.** 256 words is comfortable, and going
back to 512 or 1024 would be cheap if the bootloader outgrows it.

## Status

Blocker 5.0 is closed. Every gate in the boot ROM path is green in simulation *and* on silicon.
`SD_BOOT_PLAN.md` gates 1 and 2 are done; the bootloader work is unblocked.
