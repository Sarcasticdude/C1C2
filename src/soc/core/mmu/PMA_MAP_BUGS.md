# PMA / address-decoder map bugs (Concordia-2 Y2) — 2026-06-05

This documents memory-map misalignments found in the PMA address decoder
(`adrdecs.sv`) during onboard-JTAG HW bring-up, where they manifested as
load/store/AMO **access faults** (mcause 5/7) during OpenSBI boot from DRAM.

## How the PMA decides (for reference)
- `data_path.sv:1824` instantiates `pmachecker` on the MEM-stage physical address.
- `pmachecker.sv`: `PMAAccessFault = SelRegions[0] & AccessRWXC | AtomicAccessM & ~AtomicAllowed`.
  - `SelRegions[0] = ~|SelRegions[11:1]` → "no region matched".
  - `AtomicAllowed = SelRegions[2]` → only the **dmem** region permits atomics.
  - `Cacheable    = SelRegions[1] | SelRegions[2]` (imem/dmem).
- `adrdecs.sv`: one `adrdec` per region. Match (`adrdec.sv:46`):
  `Match = &((PhysicalAddress ~^ Base) | Range)` — a **netmask**: bits where
  `Range=1` are don't-care; bits where `Range=0` must equal `Base`. Requires
  `Base` aligned to `Range+1`.
- NOTE: instruction access fault is hardwired 0 (`data_path.sv:2477`), so the
  icache is NOT gated by the PMA — only loads/stores/AMOs are. That is why
  instruction fetch from DRAM worked while every data access faulted.

## Authoritative map (DTB `img/my-soc-custom.fixed.dts`) vs PMA decoder
| Region | DTB base / size | PMA base (config.vh) / mask (adrdecs.sv) | Status |
|--------|-----------------|------------------------------------------|--------|
| DRAM (imem/dmem) | 0x80000000 / 128MB | 0x80000000 / **was 0x0003FFFF (256KB)** | **BUG#5 FIXED → 0x07FFFFFF** |
| CLINT  | 0x20010000 / 64KB  | 0x20010000 / **was 0x0000000F (16B)** | **BUG#6 FIXED → 0x0000FFFF** |
| PLIC   | 0x21000000 / 64MB  | 0x21000000 / 0x03FFFFFC | CAVEAT (see below) |
| UART1  | 0x20000000 / 128B  | 0x20000000 / 0x7F | OK |
| UART2  | 0x20000080 / 128B  | 0x20000080 / 0x7F | OK |
| GPIO   | 0x20000100 / 256B  | 0x20000100 / 0xFF | OK |
| SPI1   | 0x20000200 / 128B  | 0x20000200 / 0x7F | OK |
| SPI2   | 0x20000280 / 128B  | 0x20000280 / 0x7F | OK |
| I2C    | 0x20000300 / 256B  | 0x20000300 / 0xFF | OK |
| PTC    | 0x20000400 / 256B  | 0x20000400 / 0xFF | OK |

## BUG #5 — DRAM PMA window was 256KB
`DMEM_MASK = IMEM_MASK = 'h0003ffff`. DRAM is 128MB. OpenSBI's hartid-spinlock
AMO @0x80040008 (and kernel @0x80200000) are past 256KB → `AtomicAllowed=0` /
`SelRegions[0]=1` → access fault. HW-proven: clean AMO in-256KB works, clean AMO
@0x80048010 faults (mcause=7). **FIX: masks → 'h07ffffff (128MB).** Matches
EXT_MEM_RANGE and the AXI RAM rule (Issue #20). riscv-dv addrs (<256KB) stay in
range → no regression (jtag_soc_y2 34/34 after fix).

## BUG #6 — CLINT PMA window was 16B
`CLINT_MASK = 'h0000000F` (16B) covered only MSIP@base+0x0. MTIMECMP@base+0x4000
and MTIME@base+0xBFF8 (`clint_wb.sv:7-11`) are past it → every timer access would
fault right after bug#5. **FIX: CLINT_MASK → 'h0000FFFF (64KB).** Base 0x20010000
is 64KB-aligned → netmask exact. Matches DTB (reg .. 0x10000) + config CLINT_RANGE.

## BUG #7 — PLIC PMA window was skewed; aligned to HW 16MB
The HARDWARE decodes PLIC at 0x21000000-0x21FFFFFF = 16MB (wb_intercon.sv:210),
NOT the 64MB the DTB declared. The old `PLIC_MASK=0x03FFFFFC` (base 0x21000000 is
not 64MB-aligned) skewed the netmask match to 0x20000000-0x23FFFFFF — overlapping
the peripheral window and mis-covering. **FIX: PLIC_MASK -> 'h00FFFFFF (16MB).**
0x21000000 IS 16MB-aligned so the netmask is exact (0x21000000-0x21FFFFFF) and
matches the HW decode. Also shrank the DTB PLIC reg from 0x4000000 (64MB) to
0x1000000 (16MB) so DTB == HW == PMA (regenerated my-soc-custom.dtb). Covers all
1-hart PLIC registers (max ~0x2120_1004).

## Kernel/bootloader regeneration — NOT needed
All region BASES are unchanged (DRAM 0x80000000, CLINT 0x20010000, PLIC
0x21000000, kernel 0x80200000, dtb 0x87F00000). The PMA mask fixes are pure HW
corrections that align the silicon to what fw_jump/Image ALREADY assume, so the
boot images need no rebuild. Only the DTB changed (PLIC size) — it is an external
file read at runtime (a1=0x87F00000), regenerated with dtc; the kernel/OpenSBI
binaries don't embed it. Only the BITSTREAM rebuilds.

## Verification
adrdecs PMA == HW decode == DTB for all regions (table above). Sim: jtag_soc_y2
34/34 after all 3 fixes (no regress). HW range tests: run_pma_range_tests.sh
(start/mid/end + past-boundary-fault for DRAM/CLINT/PLIC/peripheral cluster,
clean RV64 addresses) — gen_pma_range_tests.py. R-NEG: pre-fix the DRAM-mid AMO
and CLINT-MTIME load FAULT; post-fix they pass and only the true past-boundary
faults.

## PMP / HPTW / TLB — dynamic, no static map misalignment
- PMP (`pmpchecker.sv`, PMP_ENTRIES=16): software-configured (pmpaddr/pmpcfg
  CSRs); M-mode default-allow. No hardcoded SoC map → nothing to align. OpenSBI
  programs PMP at runtime.
- HPTW (`hptw.sv`, Sv39): walks page tables in DRAM; PTE physical reads go through
  the data-side PMA (adrdecs) — now covered by the 128MB DRAM fix. Per-page R/W/X/
  U/A/D perms are runtime (PTE bits), not a static map.
- TLB (`tlb/tlb.sv`): caches VA→PA from the HPTW; no static map.
These are exercised by the boot itself (paging on) once the PMA windows are right.

## FULL-CHAIN cross-check (RTL routing <-> PMA <-> DTB <-> OS) — 2026-06-05
Verified the ENTIRE address path is consistent after the 3 PMA fixes + DTB:
- AXI xbar AddrMap (axi_intercon.sv:251): RAM rule 0x80000000-0x88000000 (128MB,
  end exclusive) -> MIG. == PMA DRAM (128MB) == DTB memory (128MB). All non-RAM ->
  default master -> axi2wb -> wb_intercon.
- wb_intercon decode (wb_intercon.sv:168-169): CLINT 0x20010000/0xffff0000=64KB,
  PLIC 0x21000000/0xff000000=16MB, UART1/2 128B, GPIO 256B, SPI1/2 128B, I2C 256B,
  PTC 256B. == PMA == DTB for every peripheral.
- OS accesses land inside aligned regions: kernel @0x80200000 and DTB @0x87F00000
  are within 128MB DRAM (BOTH were PAST the old 256KB PMA -> would have faulted;
  now covered). CLINT timers (0x4000/0xBFF8), PLIC, UART all in-window.
- NO base address changed -> fw_jump/Image need no rebuild; DTB regenerated only.
NOTE (harmless): wb_intercon still lists vestigial RAM slaves @0x80000000 &
0x80020000 (mask 0xfffe0000 => 128KB each = the old non-MIG 256KB memory; this is
why the PMA DMEM was historically 256KB). They are UNREACHABLE in the MIG build
because the AXI RAM rule routes all 0x80xxxxxx to the MIG before the IO/wb path.
Dead code; safe to leave. Optional future cleanup.
CONCLUSION: RTL <-> OS address map fully aligned; no further RTL change needed
beyond the 3 PMA-mask fixes (in this bitstream rebuild) + the regenerated DTB.

## PER-PERIPHERAL register-stride / clock cross-check (RTL <-> DTB <-> OS) 2026-06-05
soc_top.sv wires each peripheral's wb address slice; DTB must match the implied stride.
| Periph | soc_top wb_adr slice | implied stride | DTB property | match |
|--------|----------------------|----------------|--------------|-------|
| UART1/2 | wb_*_adr[4:2] (l.1550/1586) | reg-shift=2 (4B) | reg-shift=2, reg-io-width=4, clk 0x19d4245(27.083MHz) | YES (console HW-verified) |
| I2C   | wb_i2c_adr[4:2] (l.1647) | reg-shift=2 (4B) | reg-shift=2, reg-io-width=4, ip-clk 27.083MHz, bus 100kHz | YES |
| SPI1/2 | wb_spi*_adr[4:2] (l.1489/1517) | 4B word | concordia,simple-spi (custom; no reg-shift) | HW well-defined; custom drv must use 4B stride |
| GPIO  | {wb_gpio_adr[4:2],2'b0} (l.1624) | word | concordia,gpio (custom) | HW well-defined; custom drv must match |
| PTC   | {wb_ptc_adr[5:2],2'b0} (l.1781) | word, 16 regs | concordia,ptc-pwm (custom) | HW well-defined; custom drv must match |
| CLINT | full wb_clint_adr (l.1757) | absolute | riscv,clint0 64KB | YES (MSIP/MTIMECMP/MTIME absolute decode) |
| PLIC  | wb_plic_adr[23:0] (l.1956) | 24-bit/16MB | sifive plic 16MB | YES |

Findings:
- BOOT-CRITICAL peripherals (UART console, CLINT timers, PLIC interrupts, DRAM)
  are FULLY aligned in size, stride, and clock. UART reg-shift=2 + clk 27.083MHz
  -> 115200 baud divisor ~15 (~2% err, in tolerance); console HW-verified earlier.
- I2C (standard opencores driver) reg-shift=2 matches HW adr[4:2]. OK.
- SPI/GPIO/PTC use CUSTOM Linux drivers (concordia,*) and a defined HW word-stride
  slice. They are NOT boot-critical (boot uses JTAG load + UART console). Their
  drivers live in the Yocto/kernel tree (not this repo) and must use the word
  stride shown; flagged for verification against the driver source if those
  devices are exercised. No RTL/DTB change needed for boot.
- clock-frequency for UART/SPI/I2C/PTC = 27083333 == Y2 core_clk (peripherals run
  on core_clk, Issue #34). Consistent.
CONCLUSION: no further RTL/DTB change required for boot; map is silicon-safe.

## SPI/GPIO/PTC stride — RTL vs OS verdict (2026-06-05)
QUESTION: is the SPI/GPIO/PTC "custom-drv must match" flag an RTL bug or an OS bug?
ANSWER: NEITHER — the RTL is CORRECT and needs NO change.
- All peripherals are uniformly 4-byte (word) register-strided from the CPU view:
  UART/I2C/SPI = adr[4:2]; GPIO = {adr[4:2],2'b0}; PTC = {adr[5:2],2'b0}. The
  trailing 2'b0 on GPIO/PTC merely re-expands the word index to a byte offset for
  those modules' internal byte decode; net CPU stride = 4B everywhere. This is the
  standard 32-bit MMIO convention and is internally consistent (UART proves it on
  silicon: clean console, reg-shift=2).
- UART/I2C (generic Linux drivers) carry reg-shift=2 in the DTB -> aligned.
- SPI/GPIO/PTC use CUSTOM drivers (concordia,*) that hardcode register access. If
  they use the 4B stride (they must, being written for this SoC) there is NO
  problem. The DTB has no reg-shift for them because custom drivers don't consume
  the generic reg-shift property.
REQUIRED CHANGES: NONE in RTL. Do NOT change the RTL stride — that would break the
working UART/I2C. IF (and only if) a SPI/GPIO/PTC driver is later found to assume a
different stride, the fix is OS-side (the driver or its DT binding), not RTL.
These devices are NOT on the boot path (boot = UART+CLINT+PLIC), so this is a
post-boot, driver-source verification item, not a bitstream blocker.

## HW range-test RESULTS (2026-06-05) — fixes validated on silicon
New PMA-fix bitstream programmed; range tests (fresh program per test):
- DRAM: IN AMO @0x84000000 (past old 256KB) -> NO fault; PAST AMO @0x88000000 ->
  mcause=7, mepc at past-AMO, mtval=0x88000000. => bug#5 fix VALIDATED.
- CLINT: IN load MTIME @0x2001BFF8 (past old 16B) -> NO fault; PAST load
  @0x20020000 -> mcause=5, mepc=0x80008010. => bug#6 fix VALIDATED.
METHOD NOTE: a test that faults leaves the core in a post-trap state where the
NEXT debug-resume runs ~1 instr then stalls (same contamination seen R2->R3). So
run ONE range test per fresh program (run_pma_range_tests.sh back-to-back only the
first test is clean). Not a boot issue (each boot starts from a fresh program).
