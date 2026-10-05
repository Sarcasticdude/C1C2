# SD boot on Concordia-2 — result, 2026-10-01/02

## Working on silicon

| Item | Evidence |
|---|---|
| SD card → stage 0 → stage 1 → OpenSBI → Linux | kernel log on the console |
| UART1 on AXI (`uart_axi.sv`, xbar slave 4) | `0042 SCR = a5`, `0003 LCR = 83`, `0004 uart_live = 1` |
| SPI2 on AXI + 8-byte burst read (`0x200002A0`) | `0007 = 20494645` ("EFI "), fold `563ce0dd` == byte-path fold |
| CRC-16 skip when the card sends `0x0000` | was 20.01 of 24.75 cycles/byte (81%) |
| CLINT + PLIC on AXI (`wb_axi_slave.sv`, slaves 5/6) | `0058 PLIC prio[1] = 7` (was 0); Linux past `local_irq_enable()` |

Final bitstream `987858cc327b2ee727b641b34ffd95da`.
Fallbacks: `.bit.eb58c88a.bak` (pre-CLINT/PLIC), `.bit.d1f1191f.bak` (pre-UART).
Card holds `stage1.bin` md5 `4e6fb13f6f7c45311241287c546e5c99`.

## Measured numbers that corrected earlier guesses

```
MMIO read   3.00 cycles/access      MMIO write 1.00     cached DRAM read 4.00
SD per block: token wait 0.07 cyc/byte | data 4.68 | CRC-16 20.01  = 24.75 total
```

Three throughput explanations were WRONG before this was measured: "730 cycles per
uncached access" (derived from wall-clock, actually 3), "the card withholds the data
token for ~109 ms" (double-counted the per-byte cost), and a 2.6-hour projection that
came from a boot the JTAG tooling had itself halted. **Derive timing from `mcycle`,
never from wall clock.**

## Open blocker: misaligned-store trap wedges the pipeline

Linux reaches **57 lines** (known-good boot: 138) and stops immediately before

    cpu0: Ratio of byte access time to unaligned word access is N.N

which is the RISC-V kernel's unaligned-access benchmark — it deliberately issues
misaligned accesses. State, sampled 5x with resume in between:

```
pc     = 0xffffffff80002570   PINNED, priv=3 (M-mode)   -> `lui a0,0x20`
mcause = 6                    Store/AMO address misaligned
mepc   = 0xffffffff80001d40                             -> `addi sp,sp,-16`
mtval  = 0xffffffd802d05f79   odd address, genuinely misaligned
```

Both addresses are inside OpenSBI. **Neither is a store**, so `mcause/mepc` describe a
real earlier trap, not the current stop — and a pinned PC on a `lui` means the pipeline
is wedged on an access that never completed, not looping in a handler. Same trap-vs-victim
distinction as the earlier ROB exception-stamp defect.

Ruled out:
- misaligned defines IDENTICAL to the working build
  (`ATOMIC_MISALIGHN_AF`, `L2_RDSEL_TXNALIGN`, `LDALIGN_HIWORD_FIX`, `LDALIGN_LATCH`)
- CLINT addressing: `wb_mux.v:125` is `wbs_adr_o = {num_slaves{wbm_adr_i}}`, i.e. the
  FULL byte address, which is what `wb_axi_slave` passes — so the migration matches
- PLIC path: proven working (`0058 = 7`)
- timing: WNS +1.316 ns, better than the previous build

### Eliminated (2026-10-02, by inspection and measurement)

- **misaligned defines** — byte-identical to the working build; in fact the ENTIRE
  define set (116 defines) is identical between `out_c2fix12` (Sep 26, booted to a
  shell) and today's build. No configuration difference exists.
- **CLINT addressing** — `wb_mux.v:125` is `wbs_adr_o = {num_slaves{wbm_adr_i}}`, the
  full byte address, which is exactly what `wb_axi_slave` passes.
- **PLIC path** — proven working (`0058 = 7`).
- **Timing** — WNS +1.316 ns, better than the previous build.
- **MPRV not honoured for M-mode data accesses.** This was the best theory: OpenSBI's
  misaligned emulation accesses the S-mode virtual address from `mtval` using MPRV, and
  with `C2_BUSERR_DRAMONLY=1` an untranslated access to `0xffffffd8...` would reach an
  undecoded address, raise no bus error, and never complete -- which matches a pinned
  PC exactly. But the core implements it correctly:
  `mmu.sv:83  EffectivePrivilegeModeW = IMMU ? PrivilegeModeW : (STATUS_MPRV ? STATUS_MPP : PrivilegeModeW)`
  with `dmmu` instantiated `.IMMU(0)` and fed `STATUS_MPRV`/`STATUS_MPP`, and
  `tlbcontrol.sv:67  Translate = (SATP_MODE != NO_TRANSLATE) & (EffectivePrivilegeModeW != M_MODE) & ...`
  So MPRV does enable translation for data accesses. Theory dead.

### Directed test: CLEAN (2026-10-02) -- a trustworthy negative

`scratchpad/dtest2/misalign_mprv.S`, run on `obj_dir_mis` (built from
`filelist_ver.f`, i.e. the CURRENT RTL incl. `wb_axi_slave`/`uart_axi`):

```
x18=9  x19=0x7d0  x20=0x7d0  x21=0  x22=0  x23=0xa11
```

2000 misaligned stores in S-mode with translation on, each trapping `mcause=6` to
M-mode, each emulated byte-wise at the faulting VIRTUAL address with `MPRV=1`/`MPP=S`,
every byte correct. So MPRV-translated M-mode data access works -- now measured, not
just inferred. Credible because the control arm (aligned store) passed first and
`x20 == x19` proves all 2000 traps actually fired.

**Conclusion: the hang is NOT reachable from architectural conditions alone.** This is
the sixth synthetic variant to come back clean on this core (five earlier ones for the
instruction-access-fault bug). The documented next step is **VCS capture-and-replay**
(`STATE_RESTORE` with `restore_pc/regs/csrs/mem`, or `+repro_dir` with
`preload_hexbytes_behavioral`) -- Verilator cannot do it, as it cannot codegen the
unpacked-regfile forces. Do not write a seventh directed test.

### The JTAG comparison is CONFOUNDED -- do not repeat it naively

Loading Linux by JTAG on today's bitstream produced **0 bytes** of console. Cause: the
JTAG path never runs stage 1, and **stage 1 is what initialises the UART divisor**. With
the divisor at 0 the baud timer never ticks, THRE never asserts
(`uart_regs.v: lsr5 = (tf_count==0 && thre_set_en)`), and OpenSBI spins in putchar. So
the JTAG path cannot be compared against the SD path without first initialising the UART
over JTAG. Two further tooling failures also invalidated that run:
- a stale `cat /dev/ttyUSB1` from the previous SD boot stole the console (0 bytes)
- `boot_board2_ttyusb1.sh:65` SIGKILLs openocd after resuming, leaving `haltreq`
  asserted; the core read back `halted due to debug-request` and never ran

### Cheapest next step

Program `130b5ddb` (`src/out_c2fix12`, the build whose Linux shell worked) and JTAG-boot
Linux the old way (`concordia-boot/boot_linux_c2fix8.sh`). **No new bitstream needed.**
- Gets past the benchmark → the core regressed between Sep 26 and now; bisect the RTL.
- Hangs the same way → the core never handled this and the Sep 26 success differed for
  another reason, which changes where to look entirely.

## Still on Wishbone, still unwritable

GPIO, I2C, PTC, UART2, SPI-flash — `0059 GPIO = 0` after writing `0x5A`. Writes reach the
register with ZERO DATA from both the core and the debug module, so the fault is in the
shared bridge path. Two root-cause attempts failed: the hw071 STB-hold block (the working
build HAS it) and a multi-driven/GND collapse of `bridge_wb_data_eff` (clearing that
warning changed nothing). Linux probes GPIO/I2C/PTC but none blocked the boot.

## Tooling traps hit today — all cost real time

- `read_trace.sh` halts the core and `pkill -9 openocd` leaves `haltreq` asserted, so the
  core never resumes. Made three boots look stalled. **Never read the trace during a boot
  now that the console works.**
- `boot_sd.sh` defaulted to `/dev/ttyUSB0` (which does not exist; console is channel B on
  USB iface `:1.1`) and used `stty min 0 time 10`, which makes `cat` treat an idle line as
  EOF. Every 0-byte `uart.log` was a dead capture, not a dead UART. Both fixed.
- The TB's `[UART]` monitor snooped `wb_s2m_uart1_ack`, which the AXI move ties to 0 — the
  console went silent in simulation while the boot was fine. Retargeted.
- A sim harness reused an 8-hour-old Verilator model; `0x200002A0` aliased onto SPCR and
  produced a fake failure. **Always rebuild the model.**
- `pkill -f <pattern>` and `until ! pgrep -f <pattern>` both match the issuing shell's own
  command line. Killed one heredoc mid-write and deadlocked a build launcher for 35 min.

## Handoff-state comparison (2026-10-02)

Captured with `STAGE1_HALT_BEFORE_JUMP=1`: stage 1 completes all three copies,
fences, prints `HALT_BEFORE_JUMP` and spins, so the handoff state can be read at
leisure.  `tools/dump_state.sh sdpath` vs `/tmp/dump_jtagref_clean/state.txt`:

```
IDENTICAL  all 20 CSRs -- mstatus=0x0a00000000, mtvec/mepc/mcause/mtval/mie/mip/
           medeleg/mideleg/satp/mscratch/menvcfg/mcounteren/pmpcfg0/pmpcfg2/
           pmpaddr0/pmpaddr1 all 0, misa=0x8000000000141105, mhartid=0.
           The diff output contains NO CSR lines.
IDENTICAL  pc/a0/a1 at the actual jump, by construction -- stage 1's last act is
           `mv a1,%1; li a0,0; jr %0` with %0=0x80000000, %1=0x87F00000.
           (The dump is taken one instruction earlier, in the spin loop, so it
           shows stage 1's own working values instead.)
DIFFER     29 GPR temporaries (sp=0x8017ffa0, fp, t0-t4, s1-s10, a2-a7).
           Does not matter: OpenSBI's `_start` in fw_base.S reads only a0 (hartid)
           and a1 (fdt) and clobbers every temp before use.
DIFFER     cache / memory-system state only.
```

mip=0 and mie=0 confirm stage 1 also leaves **no pending interrupt** behind, so
the SPI/CLINT/PLIC state it leaves is not a factor either.

**Conclusion: the architectural handoff is clean.** Registers, CSRs and DRAM
contents are all ruled out as the cause of the 57-line wedge.

## The comparison was confounded (2026-10-02)

Resolving the JTAG path's one piece of evidence:

```
mepc 0xffffffff8000726c  ->  sbi_ecall + 0x34   (arch/riscv/kernel/sbi.c)
```

`sbi_ecall` is the *generic* SBI wrapper -- the very first earlycon putchar goes
through it. So `mcause=9 @ sbi_ecall+0x34` proves only "Linux is running"; it does
NOT locate the JTAG path past the SD path's wedge. The claim "JTAG reaches S-mode
Linux, therefore the AXI migrations are logically fine" was never established.

Worse, the JTAG run's console capture is unusable: `jtag_boot_uart.log` is 5 bytes
containing `XYZ` -- my own UART probe string -- with mtime 11:19, *after* the
11:08 resume. A later probe clobbered the capture. The JTAG path's output is
unknown, not absent.

### What we actually have

| bitstream | load path | kernel lines | ends at |
|---|---|---|---|
| `out_clean1` md5 `27d26293ec26` (all-Wishbone, pre-AXI) | JTAG chunked | 138 | full userspace |
| `.bit.eb58c88a.bak` (UART+burst on AXI) | SD | 39 | -- |
| current `out_bootrom` md5 `987858cc32` (UART+CLINT+PLIC+SPI2 on AXI) | SD | 57 | `NET: Registered PF_NETLINK/PF_ROUTE` |
| current `out_bootrom` md5 `987858cc32` | SD (2nd run) | 57 | `NET: Registered PF_NETLINK/PF_ROUTE` |
| current `out_bootrom` md5 `987858cc32` | JTAG chunked | **unknown** (capture clobbered) | -- |

Two variables move together between the 138-line success and the 57-line wedge:
**bitstream** *and* **load path**. Nothing yet separates them.

Note also that the AXI work has been *improving* the SD path (39 -> 57 lines), so
it is not the obvious regression candidate.

### The wedge point is exact

In all three known-good logs the line immediately after `NET: Registered
PF_NETLINK/PF_ROUTE protocol family` is:

```
cpu0: Ratio of byte access time to unaligned word access is 0.02, unaligned accesses are slow
```

So the SD path dies inside `check_unaligned_access` (`ffffffff8000249c`, reached
via the `check_unaligned_access_boot_cpu` arch_initcall) -- the first code in boot
that *deliberately* issues misaligned accesses, which this core traps to M-mode
(`mcause=6`) for OpenSBI to emulate under `MPRV`.

### Decisive next experiment

Boot the **current** bitstream over JTAG with a console capture that cannot be
clobbered. That holds the bitstream fixed and varies only the load path:

* past 57 lines  -> the SD/stage-1 handoff is implicated after all
* wedges at 57   -> load path is irrelevant; it is a core/OpenSBI defect on the
                    misaligned-access + MPRV path, and the SD boot is *done*

### The wedge is deterministic, not flaky

`sdboot_20261001_234848` was first recorded as 102 kernel lines. That was a
counting error: the metric `sed -n '/Linux version/,$p' | grep -vc '^$'` runs to
EOF, and the board reset partway through the capture, so it summed run 1's kernel
lines with run 2's stage-1 trace output. Run 1 in that file in fact ends at

```
NET: Registered PF_NETLINK/PF_ROUTE protocol family
=== Concordia-2 stage 1 ===        <- board reset, run 2 begins
```

i.e. the **same** line as `sdboot_20261002_011255`. Two independent SD boots on
md5 `987858cc32` wedge at an identical point, so this is deterministic and a
repeatability sweep is not needed.

---

# ROOT CAUSE FOUND (2026-10-02 12:22) -- it was never the SD card

## 1. The load path is irrelevant

The current bitstream (md5 `987858cc32`) loaded over **JTAG**, with the same
`fw_jump.bin` / `Image-console.bin` / dtb, wedges at **57 kernel lines** on the
**same line** as the SD path. The 2x2 is now complete:

| bitstream | load path | kernel lines |
|---|---|---|
| `out_clean1` `27d26293ec26` | JTAG | **138 (userspace)** |
| `out_bootrom` `987858cc32` | JTAG | 57 |
| `out_bootrom` `987858cc32` | SD | 57 |
| `out_bootrom` `987858cc32` | SD (2nd run) | 57 |

**Bitstream is the variable, not the load path.** The first 57 kernel lines are
byte-identical between the known-good boot and the wedge. The SD boot path is
functionally complete.

(The define-count difference between the two builds -- 19 vs 114 -- is cosmetic:
`wrap_clean1.tcl` records that the RTL cleanup made 104 of them the source
default, proven byte-identical by preprocessing, and `grep` confirms 0 live
`ifdef`s remain for `LSU_QUEUELESS`, `LDALIGN_LATCH`, `ATOMIC_MISALIGN_AF`,
`DFAULT_ATTRIB_FIX`, `SRET_MPRV_CLR`, `COUNTEREN_TM`.)

## 2. It is not a misaligned-access fault -- it is a frozen timer

The shipped kernel's `check_unaligned_access`
(`arch/riscv/kernel/cpufeature.c:609`, reached via `arch_initcall`, which is why
it follows `core_initcall`'s `NET: Registered PF_NETLINK` exactly) contains:

```c
start_jiffies = jiffies;
while ((now = jiffies) == start_jiffies)
        cpu_relax();
```

an **unbounded spin waiting for `jiffies` to advance**, and `jiffies` only
advances on a timer interrupt. `Calibrating delay loop (skipped), value
calculated using timer frequency` means `calibrate_delay()` took the `lpj_fine`
path and never spun on jiffies -- so **this is the first unbounded jiffies wait in
the entire boot.** A dead timer is invisible until precisely here.

## 3. Measured on the wedged core

```
pc        ffffffff80002578  = check_unaligned_access + 0xdc   <- KERNEL, pinned
                               (identical before and after a 2 s resume)
mtime     00000000212dc614 -> 0000000021956922 across a 2 s resume
                               6791950 ticks / 2 s = 3.396 MHz  (DTB: 3.385 MHz)
                               -> the mtime COUNTER IS CORRECT
mtimecmp  ffffffff0376dd4b
            high32 = ffffffff  <- NEVER WRITTEN, still the reset value
            low32  = 0376dd4b
          -> mtimecmp is 3.3e10 x mtime, so MTIP can NEVER assert
mip       0000000000000000  <- no timer interrupt pending, as predicted
mie       00000000000002a8  <- MSIE/STIE/MTIE/SEIE all enabled
mideleg   0000000000000222  <- STIP correctly delegated to S-mode
```

**A 64-bit write to CLINT `mtimecmp` lands only its low 32 bits.** The high half
keeps its `0xffffffff` reset value, so `mtime >= mtimecmp` never becomes true,
MTIP never fires, `jiffies` never advances, and the kernel spins forever at
`cpufeature.c:610`.

The same 64-bit read path returns `mtime` correctly (high word `00000000`), so the
garbage high word of `mtimecmp` is a real stored value, not a read artifact.

### Corrections to the earlier record

* `mcause=6` was a **stale leftover** from the warmup misaligned copy a few lines
  above the spin loop -- not the cause. "PC pinned on a `lui` in OpenSBI" was
  likewise a bad sample; the PC is in kernel text and stays there.
* CLINT wiring is *not* at fault: `wb_s2m_clint_dat` has exactly one driver
  (only `wb_s2m_clint_ack` is tied off, correctly), `ADDR_BITS(32)` passes the
  full address so `0xBFF8` cannot alias, and `timer_irq`/`mtime_i`/`msip_out`
  all match `rv64imac_top`'s port names so `.*` binds them.

### Suspect

`wb_axi_slave.sv` (CLINT instance, `DW=64`) dropping the second W beat or
truncating `wstrb` when the core splits a 64-bit MMIO store into two beats.

## 4. Mechanism PROVEN on silicon, and the fix

Two writes to the same register, on the wedged core, over JTAG:

```
4-byte write to 0x20014004 (mtimecmp_hi)          -> DROPPED
    mtimecmp before ffffffff0376dd4b, after ffffffff0376dd4b
    kernel stayed wedged at 57 lines for 5 more minutes

8-byte write to 0x20014000 (mtimecmp, both halves) -> LANDED
    mtimecmp before ffffffff0376dd4b, after 0000000119561956
    kernel resumed INSTANTLY: 57 -> 87 -> 99 -> 126 lines, through
    check_unaligned_access, raid6, SCSI, io schedulers, GPIO, PTC PWM,
    "Freeing unused kernel image (initmem) memory: 20408K",
    "Run /sbin/init as init process", "INIT: version 3.04 booting"
```

So the `+0` path works and the `+4` path does not, single-beat, from the debug
module. That isolates it to lane placement, and `clint_wb.sv` shows exactly why:

```systemverilog
MTIMECMP_HIGH_ADDR: begin                  // 0x20014004
    if (sel_i[0]) mtimecmp_hi[7:0]   <= dat_i[7:0];
    ...                                    // ONLY sel_i[3:0] is tested
end
// "Upper lanes of an 8-byte store at the LOW address write the HIGH register.
//  (A 32-bit store to +4 arrives lane-swapped on sel[3:0] at the HIGH address.)"
```

The old Wishbone bridge performed that lane-swap. `wb_axi_slave.sv`'s `DW==64`
branch passed the AXI beat through unshifted, so a 4-byte access at `+4` arrived
on `wstrb[7:4]`/`wdata[63:32]` and matched nothing. (The `DW==32` branch *does*
swizzle by `addr[2]`, which is why the PLIC was fine.)

And OpenSBI's `aclint_mtimer` writes mtimecmp as
`writel(-1U, hi); writel(lo); writel(hi)` -- so the `0xffffffff` in the high half
was not the reset value but OpenSBI's own far-future guard, never replaced.

### Fix applied -- src/soc/core/wb_axi_slave.sv, `g_dw64`

```systemverilog
assign wb_dat_o = hi ? {32'b0, wdata_q[63:32]} : wdata_q;
assign wb_sel   = hi ? {4'b0,  wstrb_q[7:4]}   : wstrb_q;
assign rdata    = hi ? {rd_q[31:0], 32'b0}     : rd_q;   // reverse on reads
```

`hi` is `addr_q[2]`. An 8-byte access is 8-byte aligned so `addr[2]` is 0 and it
still passes through untouched; byte/halfword accesses above `+4` shift by the
same amount. Verilator lint clean; `read_verilog`'d at
`run_synthesis_y2.tcl:1750`, and it is unconditional RTL, so there is no wrap
define pass-through to drop.

### Caveat on the live board

The JTAG workaround holds only while `mtime`'s high word stays at its current
value (~21 minutes at 3.385 MHz): OpenSBI's re-arms keep landing the low word
while the high word stays frozen at what JTAG wrote. Once `mtime_hi`
increments past it, `mtimecmp < mtime` permanently and MTIP storms. The
bitstream fix is the real remedy.

## 5. Fix validated on silicon before the rebuild

With the JTAG workaround re-applied, the storm cleared and the system ran on:

```
mtime = 00000002edb844ca
cmp   = 00000002edbd61be   <- correctly armed above mtime
mip   = 0000000000000000   <- STIP storm cleared
pc    = 0000003f9d89fef8   <- a USER-MODE VA, not kernel text
```

so Linux reached userspace and was executing a user process. Boot landmarks
seen: `Freeing unused kernel image (initmem) memory: 20408K`,
`Run /sbin/init as init process`, `INIT: version 3.04 booting`,
`INIT: Entering runlevel: 5`, udev up, `Starting OpenBSD Secure Shell server`.
**139 kernel lines, past the 138 of the known-good reference.**

The workaround's expiry was also predicted and then measured, which is itself
confirmation of the mechanism:

```
mtimecmp written at 12:39 with mtime_lo = 0x1946d716
  -> mtime_lo wraps after (0xFFFFFFFF - 0x1946d716) / 3.385 MHz = 1143 s = 19 min
  -> predicted storm at ~12:58       console went silent at 12:59:20
  -> at 13:18: mtime_hi = 2, mtimecmp_hi = 1, mip = 0x20 (STIP stuck),
     pc = generic_handle_domain_irq + 0x0   <- IRQ dispatcher entry
```

Remaining stall is `generating ssh RSA host key...` -- slow keygen / entropy on a
6.77 BogoMIPS core, unrelated to the timer. `tools/../scratchpad/mtimecmp_keeper.sh`
re-arms every 8 min to hold the board up until the fixed bitstream lands.

## 6. Handover

* `stage1/stage1.bin` rebuilt with `STAGE1_HALT_BEFORE_JUMP 0`:
  md5 `4e6fb13f6f7c45311241287c546e5c99`, 5496 bytes. Write it with
  `tools/write_stage1.sh` (it resolves the device from
  `/sys/block/*/removable` and md5-verifies the readback).
* Open, unrelated to this defect: `/dev/misc/rtc` absent and
  `ip: SIOCGIFFLAGS: No such device` -- likely DTB gaps.
* Latent, documented in `wb_axi_slave.sv`: a bursting master would lose W beats
  1..N. No master on this SoC bursts to the CLINT or PLIC.

### Sibling front ends audited -- clean

`uart_axi.sv` and `spi2_axi.sv` are immune to this bug class by construction:
both derive the write byte with `pick_byte(wdata, wstrb)` (lane-agnostic, "no
width assumptions") and return `rdata = {8{rd_byte}}`, replicated so a read of
any width at any offset finds the value in its own lane. The PLIC's `DW==32`
branch swizzles by `addr[2]` correctly. `wb_axi_slave.sv`'s `DW==64` branch was
the only one that assumed the beat could pass through unshifted.

---

# VERIFIED ON SILICON 2026-10-02 15:50 -- SD boot works

Bitstream `959aee7a7adfbb428a3e0b0d7cfcadc4` (the `wb_axi_slave.sv` `g_dw64` lane
swizzle), booted from the SD card with **no JTAG attached and no intervention of
any kind** -- no mtimecmp writes, no keeper, openocd not running:

```
OpenSBI v1.4
Linux version 6.6.123-yocto-standard ... #1 Mon Feb  9 22:44:34 UTC 2026
cpu0: Ratio of byte access time to unaligned word access is 0.02, unaligned accesses are slow
Freeing unused kernel image (initmem) memory: 20408K
Run /sbin/init as init process
INIT: version 3.04 booting
Starting udev / udevd[73]: starting version 3.2.14
```

The `Ratio of byte access time` line is the one that never appeared before: it is
emitted by `check_unaligned_access` *after* the jiffies spin at
`cpufeature.c:610`. Its presence means the timer interrupt fired, so mtimecmp's
high half is now being written. **Root cause fixed, end to end, stage 0 -> stage 1
-> OpenSBI -> Linux -> userspace.**

## Corrections to this document's own earlier sections

* The chunked-load (JTAG) validation attempt on this same bitstream wedged with
  **PC pinned on `fence rw,rw` at 0x80000004** -- a memory-ordering fence that
  never drains, after the debug module had bulk-written 40 MB into DRAM. That is a
  DM-bulk-write artifact, *not* the CLINT fix and *not* a broken bitstream: stage 1
  ran and printed normally on the identical bitstream. **Do not use the 40 MB
  chunked load to validate anything on this SoC; boot from the card instead.**
* Two wrong causes were asserted for that wedge before the right one: first the
  RTL change (it was the only source delta), then openocd being SIGKILLed by
  `boot_board2_ttyusb1.sh:65`. The hang persisted with openocd alive from the
  start, which eliminated both.
* The console was never at fault -- writing `0x5A` to the UART THR over JTAG put
  `Z` on the host, proving UART + FTDI + capture were working while the core sat
  still. Use that probe to separate "core stopped" from "console broken".
* Section 6's handover claim that the card needed rewriting with
  `STAGE1_HALT_BEFORE_JUMP 0` was **wrong** -- an unverified assumption. The card
  already held a jumping stage 1 and booted straight through. No rewrite was
  needed.

---

# SEPARATE REMAINING DEFECT: core stops dead (2026-10-02 16:30)

## The CLINT fix is confirmed -- at the register level

On the live board, two 4-byte writes that the old bitstream silently dropped:

```
pre      mtimecmp=00000001792d19bd
HI_TEST  mtimecmp=5a5a5a5a792d19bd   <- 4-byte write to mtimecmp+4 LANDED
LO_TEST  mtimecmp=5a5a5a5aa5a5a5a5   <- 4-byte write to mtimecmp+0 LANDED
```

Plus `time` CSR == CLINT `mtime` exactly (`00000001ee104052`), so rdtime is
sound. **The lane-swizzle fix works.** And the board booted from SD unaided
through `cpu0: Ratio of byte access time ...` to `INIT: Entering runlevel: 5`.

## But something else stops the core completely

~10 min into `ssh-keygen` (RSA host key), the machine stops:

```
mcycle   +0   over a 20 s resume   (expect ~2e8 at 10.16 MHz)
minstret +0
pc       ffffffff80abdfbc  frozen
sepc     0000003f913eba00  frozen (user code)
mip/sip  0 after arming mtimecmp +30 s -- NOT a timer storm
```

Ruled out:
* **Not a timer storm / livelock.** Arming mtimecmp 30 s ahead cleared STIP
  (`mip=0 sip=0`) and gave a clear 100 s window; the console still produced
  nothing.
* **Not the timer hardware.** mtime advances at 3.396 MHz, the `time` CSR agrees
  with it bit-for-bit, and all mtimecmp write paths verify.
* **Not the console.** Writing 0x5A to the UART THR over JTAG puts `Z` on the
  host while the core sits still.

**Signature: the core executes zero cycles, and the PC advances only a few
instructions per debug halt/resume intervention, never during a run.** That is
the *same* signature seen earlier in this session on the JTAG-loaded boot, where
the PC sat on `fence rw,rw` at 0x80000004. One bug, two sightings -- it looks
like a bus/drain hang where the core waits forever for a response and the debug
module's intervention aborts-and-retries it.

This is **not** the CLINT lane defect, and it is **not** reachable by the SD
payload path (both are proven good). The all-Wishbone `clean1` bitstream did
complete keygen and reach a login prompt, so the suspect region is the AXI
peripheral migration as a whole, not the 3-line swizzle.

## Symbol resolution is NOT available for this kernel -- do not trust PC names

None of the four archived symbol sets matches the running `Image-console.bin`
(md5 `0ba0a41d2483e71c01d110e6d6069cea`). Checked by reading the word the board
holds at `0xffffffff80abdfac` (`0x00058913`) against each `vmlinux`:

```
symbols-40789592       VA not mapped
symbols-4a430d820cb9   0x01023103
symbols-4fcea6a9da11   0x01010413
symbols-71525600b8d7   VA not mapped
```

So `_save_context+0x4`, `_etext+0x348` and `sbi_ecall+0x34` as used earlier in
this session are all unreliable. Note gawk's `strtonum` also loses precision on
`0xffffffff...`; resolve with python. **Build and archive a matching
System.map/vmlinux before doing any more PC-based debugging.**

## Practical note

`sshd` is what triggers this, and it is useless on this board: `ip: SIOCGIFFLAGS:
No such device` -- there is no network interface. Disabling sshd (or pre-seeding
host keys) both removes a 10+ min per-boot delay and avoids the workload that
provokes the hang, which should yield a usable console shell.

## Stall mechanism identified (2026-10-02 17:40)

`axi_intercon.sv:1137-1141`: `en_default_mst_port_i = 3'b111`,
`default_mst_port_i = '0`. Every address matching no AddrMap rule (the map covers
only idx 1-6: DRAM, boot ROM, SPI2, UART1, CLINT, PLIC) is routed to slave 0 =
`o_io_*` -> `axi2wb_bridge` -> `wb_intercon`. The comment says this is deliberate,
to avoid "falling into axi_err_slv (... SLVERR)" -- i.e. the decode-error
terminator is bypassed on purpose.

That bridge is the known-broken one, and `stage1.c:330` documents the result: "a
Wishbone store that never ACKs does not fault -- it HANGS THE CORE at that
instruction". So any stray/unmapped access, or a touch of a still-broken Wishbone
peripheral, blocks the core forever. `mcycle +0` because the pipeline is stalled,
not because the clock stopped; halt/resume nudges it on by aborting the stuck
access. Explains both sightings (ssh-keygen = first sustained userspace traffic;
`fence rw,rw` = an outstanding io-bus access that never drains).

NOT YET PROVEN that the keygen stall is specifically such an access -- the stuck
address was never captured. One-command proof: have the DM read an unmapped
address (e.g. 0x30000000); if it never returns, confirmed.

FIX: add explicit AddrMap rules for the Wishbone window, then
`en_default_mst_port_i = 0` so everything else returns SLVERR via `axi_err_slv`
(the core already handles bus errors via the C2_BUSERR_* work). Alternative: a
timeout in `axi2wb_bridge` returning SLVERR, matching the existing
`L2ACK_WDOG` / `MMIO_HPTW_WDOG` / `SBEAT_RDWDOG` pattern.

## Default-port fix built (2026-10-02 19:24)

`axi_intercon.sv`: two explicit `idx 0` rules for the Wishbone windows
(0x20000080-0x20000280, 0x20000300-0x20001000), `NoAddrRules` 6 -> 8,
`en_default_mst_port_i` 3'b111 -> 3'b000 (both sites). Unmapped accesses now
return a bus error via axi_xbar's built-in axi_err_slv instead of being handed to
a bridge that never ACKs.

Static: 8 rules, no overlaps, all 11 DTB devices explicitly mapped.
Sim (SD-boot regression, patched RTL):

```
[UART] OpenSBI -> 80000000 . ok
[UART] kernel  -> 80200000 . ok
[UART] dtb     -> 87f00000 . ok
[UART] stage1: jumping to OpenSBI       0 overlap/assertion/%Error hits
```

All three copies prove SPI2 + UART1 (AXI) and stage 1's GPIO PROGRESS writes
(Wishbone, now reachable ONLY via the new idx-0 rules) all route correctly.

Bitstream md5 `96cbb1adbfc65d97ce764738075f6d1f`
`WNS=0.960 TNS=0.000 WHS=-0.041 THS=-6.278` -- same hold as the known-good
reference builds (and the -0.041 includes 0.30 ns injected uncertainty, so true
slack is positive); setup margin still positive at 0.960. 116 defines resolved.

Previous bitstream kept as `.bit.959aee7a.bak` (CLINT fix, known good).

NOT YET TESTED ON SILICON. Expected outcome: the keygen stall either disappears
or becomes a visible bus-error trap instead of a silent hang.

---

# BOTH DEFECTS FIXED -- full Linux to a login prompt (2026-10-02 20:40)

Bitstream `96cbb1adbfc65d97ce764738075f6d1f`, booted from SD, full-init image,
no JTAG and no intervention:

```
cpu0: Ratio of byte access time ...        <- CLINT lane-swizzle fix holding
generating ssh RSA host key...
generating ssh ECDSA host key...
generating ssh ED25519 host key...
done.
Starting syslogd/klogd: done
OpenEmbedded nodistro.0 my-soc /dev/console
my-soc login:                              <- 147 kernel lines
```

**It got THROUGH RSA keygen** -- the exact workload under which the core
previously stopped dead with `mcycle +0`. Zero faults, panics or bus errors in
the whole log (the single "panic" grep hit is `panic_on_warn=1` in the cmdline).

So the stall WAS the default-route path: unmapped accesses were being handed to
the Wishbone bridge, which never ACKs and hangs the core at that instruction.
Mapping the Wishbone windows explicitly and disabling
`en_default_mst_port_i` fixed it outright -- the hang did not merely become a
visible fault, it stopped happening, which means the offending accesses were
landing in unmapped space rather than at a real peripheral.

## Final state

| item | value |
|---|---|
| bitstream | `96cbb1adbfc65d97ce764738075f6d1f` |
| timing | WNS=0.960 TNS=0.000 WHS=-0.041 THS=-6.278 (hold = reference; includes 0.30 ns injected uncertainty) |
| fix 1 | `wb_axi_slave.sv` `g_dw64` lane swizzle by `addr[2]` (CLINT mtimecmp+4) |
| fix 2 | `axi_intercon.sv` explicit io AddrMap rules + `en_default_mst_port_i=0` |
| boot | SD card -> stage 0 -> stage 1 -> OpenSBI -> Linux -> login prompt, unaided |
| fallbacks | `.bit.959aee7a.bak` (CLINT fix only), `.bit.eb58c88a.bak`, `.bit.d1f1191f.bak` |

## The stall is NOT the default-route path (2026-10-05)

Two boots on bitstream `96cbb1ad` (both fixes) hung at `generating ssh RSA host
key...` -- 19 min and 32 min of silence against ~11-12 min for a known-good
keygen. So the 2026-10-02 boot that reached a login prompt was **not** proof the
stall was fixed; one passing run was over-read.

JTAG on the hung core located it exactly:

```
pc        ffffffff80046230   -> PA 0x80246230 (VA-0xffffffff80000000+0x80200000)
0x80246228  fe010113   addi sp,sp,-32
0x8024622c  00113c23   sd   ra,24(sp)
0x80246230  00813823   sd   s0,16(sp)      <- stalled HERE
0x80246234  00913423   sd   s1,8(sp)

sp        ffffffd802cabcf0  -> effective addr sp+16 = ffffffd802cabd00
                             -> PA 0x82cabd00, INSIDE the DRAM rule
scause    0x8  = ecall from U-mode (syscall from ssh-keygen)
sepc      0x3f9f26a850 (user)
mstatus   SIE=0 (interrupts off in the handler)
mip/sip   0x20 STIP pending; mtimecmp 14 s behind mtime (effect, not cause)
```

**It hangs on an ordinary stack store to DRAM**, in a kernel function prologue,
not on an unmapped or Wishbone address. PA 0x82cabd00 is in the
0x80000000-0x88000000 DRAM rule and the debug module reads it fine
(`ffffffd802c4d800`). So the `en_default_mst_port_i` fix closed a real latent
hazard but is **not** the cause of this stall. Suspect the DRAM/MIG write path or
the L2/store path instead (cf. `L2WR_GIVEUP`, `L2ACK_WDOG`, `SBEAT_WRITE`).

### mcycle is NOT a usable stall indicator on this core

`mcycle` reads bit-identical to `minstret` and stayed frozen at `0x13a020fdc`
across every probe -- yet the PC moved between probes (`...80046230` ->
`...80046f84`). The counters are aliased/not counting, so "mcycle +0" does not
by itself prove a stall. The sound evidence is a **timed free run**: resume, wait,
halt, and compare the PC (it was identical across a 15 s resume). Earlier
conclusions in this document that leaned on `mcycle +0` should be read with that
caveat.

---

# ROOT CAUSE OF THE STALL: a dead deadlock-breaker (2026-10-05)

`data_path.sv`'s `dummy_ack` FSM has a state whose own comment reads
"DEADLOCK BREAKER ... We know it advanced if the PC changes or the request
drops". Both of its exit terms were dead:

```systemverilog
REQ_DONE: begin
    dummy_ack = 0;
    if ((st_comm_rob_id_o != last_serviced_pc) || !hptw_req_active) state_d = IDLE;
end
```

* `lsu_ql.sv:463` -- `assign lsu_comm_rob_id_o = '0;` tied to a CONSTANT
  ("superseded by CacheCommitted"); `data_path.sv:2235` wires it to
  `st_comm_rob_id_o`.
* `last_serviced_pc` also reset to `'0` (its comment says "all 1s (invalid ID)"
  -- intent drift; 0 is a VALID rob id).
* So term 1 is `0 != 0`: permanently false.
* `hptw_req_active` (`~sel_hptw & (dcache_rd_gated | |dcache_wr_gated)`) is a pure
  LEVEL that never dips between two back-to-back cacheable accesses, so term 2
  is false too.

Consequence: on an `sd`/`sd` pair with no intervening non-memory op the FSM parks
in `REQ_DONE` forever -> `dummy_ack` stays 0 -> `mem_ack_mem_i` never reasserts
-> `lsu_ql`'s `txn_q` stuck at `T_BUSY` -> `lsu_stall_o` stuck high. Store N has
already committed; store N+1 never retires. No watchdog covers `REQ_DONE` (the
l2ack one only watches `WAIT_ACK`), hence a silent freeze with no trap.

Matches the silicon capture exactly: PC parked on `sd s0,16(sp)` immediately
after `sd ra,24(sp)` to the same page succeeded, memory readable and correct,
`mcause=0`.

## It is latent, not new -- and that is the key correction

Commit `1281a69` (clean1 era) already had **all three**: `lsu_ql` unconditional
(`data_path.sv:2188`), the same dead test (`:3788`), and the same tie-off
(`lsu_ql.sv:463`). So the deadlock was present in the builds that booted Linux
over JTAG to a login prompt. The old `lsu.sv:565` *did* drive the signal live, but
it was already out of use -- so "the old LSU drove it live" is NOT the
explanation.

Reachability is cycle-exact: it needs `hptw_req_active` never to dip between two
accesses, which depends on how fast the dcache request deasserts after its ack.
The AXI peripheral migration changed MMIO latency and stall cadence (the address
map went from ONE rule plus a catch-all to 8 explicit rules), moving the design
onto the wrong side of that margin. This also explains the same bitstream
(`96cbb1ad`) booting clean once and hanging twice.

## Fix

`data_path.sv`: compare `rob_id_mem` (= `exe_mem_bus_o.rob_id`, the LIVE
MEM-stage id, already fed to `lsu_ql` as `mem_rob_id_mem_i`) instead of the
tied-off output, and reset `last_serviced_pc` to `'1`. Three lines; the LSU is not
touched, and `st_comm_rob_id_o` has no other consumer. This makes the exit
structural rather than dependent on a level happening to dip.

Bitstream `a29dfce289fd54055ca4ce9fb52c564b`,
`WNS=1.100 TNS=0.000 WHS=-0.041 THS=-6.278` (hold identical to every known-good
build). Verilator lint clean on the full design; SD-boot sim passes as a
no-regression gate (it does not hit the window, so it is NOT a RED/GREEN proof).

Silicon RED/GREEN: `96cbb1ad` hung at keygen 2/2. Testing `a29dfce2` over THREE
consecutive boots -- one pass is what misled me on `96cbb1ad`.
