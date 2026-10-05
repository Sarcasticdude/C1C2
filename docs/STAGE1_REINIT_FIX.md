# Stage 1: card re-initialisation, modelled on CVA6

**Date:** 2026-10-01
**Symptom:** stage 0 reads 32 KB from the SD card correctly on silicon, then
stage 1 — running from DRAM moments later, against the same card — fails its
GPT signature check on the very first read of LBA 1.
**Status:** fix written and built (`stage1.bin`, md5 `2b8b1e121d507c41024a7578095de6ff`,
4004 bytes). NOT yet confirmed on silicon — that needs one card write.

---

## 1. The reference

CVA6's SD-over-SPI loader lives in
`corev_apu/fpga/src/bootrom/src/{sd.c,spi.c,gpt.c,uart.c}`.

The one structural thing it does that we did not:

```c
int gpt_find_boot_partition(uint8_t* dest, uint32_t size)
{
    int ret = init_sd();          // <-- FULL CMD0 / CMD8 / ACMD41, every time
    ...
    int res = sd_copy(lba1_buf, 1, 1);
```

`init_sd()` calls `spi_init()` (which resets the core and clears its FIFOs),
sends ten 0xFF bytes, then CMD0 / CMD8 / ACMD41. **CVA6 never inherits an
initialised card.** Our stage 1 did — it assumed stage 0 had left the card
ready and went straight to CMD58.

## 2. Why inheriting breaks here

`src/soc/core/rom_stage0.S`, at its exit:

```asm
    # ---- CMD12: STOP_TRANSMISSION ----
    jal   s8, send_cmd
    jal   s9, wait_r1
    li    a0, 0xFF                 # ONE idle byte
    jal   ra, spi_xfer
    li    t0, 0                    # release CS
    sw    t0, 16(s2)
    ...
    jr    t0                       # -> stage 1
```

A card may hold DO low (busy) for far longer than one byte after
STOP_TRANSMISSION. Stage 1 then asserted CS and issued CMD58 into a card that
had not finished, and every byte from there on was shifted by one command.

Re-initialising subsumes this without touching stage 0: CMD0 retries until
`R1 == 0x01`, which rides out any residual busy and leaves the card at a known
command boundary. That matters practically — stage 0 lives in the boot ROM, so
fixing *it* would cost a ~70 minute bitstream rebuild, while stage 1 is a 4 KB
card write.

## 3. A second, independent defect: undrained response trailers

The old `probe_ccs()`:

```c
if (sd_cmd(58, 0, 0x01) == 0x00) {     // <-- only drains on SUCCESS
    uint8_t ocr[4];
    read_bytes(ocr, 4);
    ccs_block_addressing = (ocr[0] & 0x40) ? 1 : 0;
}
```

CMD58 returns R3 = R1 + 4 OCR bytes. The card sends those four bytes whatever
R1 was. Drain them only on success and any other response leaves four bytes
queued; the next command's leading `0xFF` eats one and the rest shift into the
frame. The failure is **silent**: `ccs_block_addressing` keeps its default of 1,
so addressing stays correct while every response is four bytes out of step.

CVA6's `sd_cmd8()` drains all five trailing bytes regardless of `r1`, plus one
extra for good measure. Stage 1 now does the same for both CMD8 and CMD58.

Note this bug class is invisible to `src/tb/sd_card_spi_model.sv`: the model
answers CMD58 with R1 = 0x00 unconditionally, so the skipped-drain branch is
never taken in simulation.

## 4. What changed in `stage1/stage1.c`

| Change | Why |
|---|---|
| New `sd_init()` replaces `probe_ccs()` | CVA6 structure: reset, 80 clocks, CMD0, CMD8, CMD55+ACMD41, CMD58 |
| New `spi_reset(spcr)` writes `SPCR = 0` then the value | `simple_spi.sv` wires both `fifo4.clr` to `~spe` (lines 227/238) and resets the FSM on `~spe` (191/200/285/346), so dropping SPE is a genuine flush — the analogue of CVA6's `CONTROL = 0x166` |
| Init runs at **/32 = 317 kHz** | SD spec caps the initialisation clock at 400 kHz. Stage 0 left the divider at /2 = 5.08 MHz |
| GPT probe runs at **/8 = 1.27 MHz**, payload at /2 | A CRC-16 mismatch and a command desync look identical from outside. Raising the clock only after a clean GPT parse separates them |
| CMD8/CMD58 trailers drained unconditionally | §3 |
| `uart_init()` moved **after** the SD + GPT work | §5 |
| `uart_live` now defaults to **0** | so every `puts_` before `uart_init()` is a no-op, not an MMIO access |
| New `trace_dump()` prints the DRAM trace log | the UART report can no longer drift from what JTAG reads, because it is the same data |

### SPI divider arithmetic

`simple_spi.sv:253-270` reloads `clkcnt` from a table indexed by
`espr = {sper[1:0], spcr[1:0]}`, and one SCK period is `2*(clkcnt+1)` core
clocks. **The table's inline comments are the scrambled stock OpenCores labels
and disagree with their own values** — e.g. `4'b0100: clkcnt <= 12'h1f; // 8`
is actually /64. Trust the arithmetic. SPI clock = core_clk = 10.15625 MHz.

| SPCR | espr | clkcnt | divider | SCK |
|---|---|---|---|---|
| 0x43 | 0b0011 | 0x0f | /32 | 317 kHz |
| 0x42 | 0b0010 | 0x03 | /8 | 1.27 MHz |
| 0x40 | 0b0000 | 0x00 | /2 | 5.08 MHz |

/2 and /32 are both confirmed on silicon by stage 0, which anchors the formula
at two points.

**Read-back is +0x10.** `simple_spi.sv:129` is `spcr <= dat_i | 8'h10` — the
master bit is forced on every write — so 0x43/0x42/0x40 read back as
0x53/0x52/0x50. The trace confirmed exactly that in simulation; it is not a
dropped write.

## 4a. Simulation regression: PASS

Full chain, Verilator + `sd_card_spi_model.sv`, `+sim_timeout=60000000`
(the TB's 2e6 default ends before stage 0 even reaches CMD12):

```
[SD_MODEL] CMD18 lba=64  -> CMD12          stage 0's 32 KB
[SD_MODEL] CMD18 lba=1   -> CMD12          stage 1 GPT header   <-- re-init worked
[SD_MODEL] CMD18 lba=2   -> CMD12          GPT entries
[SD_MODEL] CMD18 lba=200/202/204           the three artifacts
trace: 0021=1 CMD0 attempts, 0022=01 CMD8 r1, 0023=01aa, 0024=1 ACMD41,
       0025=00 CMD58 r1, 0026=c0ff8000 OCR (bit30 set -> SDHC), 0027=0 init rc,
       0007=20494645 "EFI ", 000b=0xc8 base
reg_file[29] = 0x6c5    -- jumped into the OpenSBI slot
```

Also visible: `0002=0x60` (LSR shows THRE+TEMT), `0003=0x83` (LCR read back),
`0004=1` (uart_live) — and those three appear *after* `000b`, confirming the
UART now runs downstream of the SD work.

This is a regression gate only. Both defects in §2 and §3 are invisible to a
zero-delay model, so **the pass does not mean the silicon fix works.**

## 5. Why the UART moved after the SD work

A Wishbone store that never ACKs does not fault — **it hangs the core at that
instruction**. No bounded poll loop inside `putc_` can guard against that,
because the hang is in the access itself, not in the loop. With `uart_init()`
running first, a dead UART would swallow every SD result before it was
recorded.

Now the SD + GPT work completes and is written to the DRAM trace log first;
the UART is attempted only afterwards. If it hangs, JTAG still has the full
story.

**Open question, not yet settled:** `soc_top.sv:1308` carries an *unguarded*
`bridge_wb_stb_held_q` fix that holds STB from the bridge pulse until the slave
ACK — the hw071 classic-Wishbone repair, commented "Verilator-proven:
perif_i2c_cfg and perif_spi_tx_test both PASS". Being unguarded, it is in the
loaded bitstream (`d1f1191f019b839bd30ebdb010b9ba95`). So the UART may in fact
be alive now, and the earlier `LCR = 0x00` reading may have been taken on the
older bitstream where stage 0 still drove SPI2 over Wishbone and had wedged the
bus. The trace settles this: `T_LSR0` and `T_LCR_WR` record the actual
read-backs either way.

## 5a. Silicon run 1 (13:28): the trace was invisible — D-cache

First board run with the re-init build. What JTAG showed:

```
PC        = 0x80100a88      the j . after "stage1: no usable boot partition, halting"
MCAUSE    = 0x0             no trap
stage0 s7 = 0x803f          stage 0 fully OK
DRAM @ 0x80100000           matches stage1.bin byte-for-byte  -> right image on the card
trace @ 0x80400000          0x0000ffff x8  -> NOT the magic
JTAG probe write to 0x80400100, read back 0xa5a51234  -> region is reachable
uart.log                    0 bytes
```

So stage 1 ran far enough to reach its halt message — meaning `trace_init()` and
a dozen `trace_log()` calls had certainly executed — yet the trace region read
as uninitialised DRAM.

**Cause: the stores were dirty in the write-back D-cache.** The trace occupies
two cache lines and nothing else maps there, so it never self-evicts. Stage 0's
32 KB *is* visible over JTAG only because stage 0 fences before it jumps.

Nothing on the debug side can work around this. OpenOCD reports for this target:

```
Info : [xc7.cpu] datacount=4 progbufsize=0
Warn : [xc7.cpu] We won't be able to execute fence instructions on this target.
       Memory may not always appear consistent. (progbufsize=0, impebreak=0)
```

`progbufsize=0` means the DM cannot execute a load through the core either, so
every JTAG read goes straight to DRAM and misses the cache. (`monitor riscv
set_mem_access progbuf` does not help — it disables sysbus and abstract access
and every read returns 0.)

**Fix:** `trace_log()` now ends with `fence rw,rw` + `fence.i` — the pair stage 0
already proves works on this silicon. `stage1.bin` is now 4020 bytes,
md5 `968cea080c404fd6f2067824a8c33589`.

**Still unknown after run 1:** why `base == 0`. The halt message only says the
GPT path failed; it does not say where. That is what run 2 answers.

## 5b. Silicon runs 2 and 3: re-init PASSES, and the real bug is the CRC

**Run 2 (13:37)** — with the trace flush in, every re-init step passed:

```
0021 CMD0 attempts = 1      0022 CMD8 r1 = 01     0023 voltage|pattern = 01aa
0024 ACMD41        = 2      0025 CMD58 r1 = 00    0026 OCR = c0ff8000 (SDHC)
0027 sd_init rc    = 0
0006 sd_read(LBA1) = -3     0007 first 4 bytes = 20494645 "EFI "
```

So §2 and §3 are fixed. The data arrived correctly and the CRC check rejected it.

**Run 3 (13:46)** — forensics build. Decisive:

```
0030/0031  LBA1: computed 911d, card 0000      (x3 retries)
0030/0031  LBA2: computed d693, card 0000      (x3 retries)
0038/0039  fold read#1 = fold read#2 = 563ce0dd   deterministic, not line noise
0033 revision 00010000   0034 header_size 5c
0035 nr entries 128      0036 entry size 128
0037 OR of blk[92..511] = 0                    NO stream shift; block is perfect
003a accepted GPT on structure despite CRC
0008 entries lba = 2   -> then LBA2 failed the same way -> 000b base = 0
```

**The card appends `0x0000` instead of a CRC-16 to every data block.** That is
legal: in SPI mode CRC is OFF BY DEFAULT (SD Physical Layer spec, SPI protocol),
and this card emits zeros rather than a checksum. Two different LBAs, six
retries, same `0x0000` against two different computed values.

It is also precisely why stage 0 has always worked — it never checks the CRC.

### Why not CMD59

The textbook answer is CMD59 (CRC_ON_OFF) with arg 1. **Rejected**: turning CRC
checking on makes the card REQUIRE a valid CRC7 on every subsequent command,
and this loader sends `0x01` dummies throughout — as does CVA6's. Enabling it
would break CMD18 and CMD12 in order to fix a check we only ever wanted as a
diagnostic. (Writing a CRC7 helper is also not free to get right: a first
attempt returned 0xAF for CMD0 where the spec-mandated value is 0x95.)

### The fix

The first data block decides. If its CRC field is `0x0000` while ours is not,
the card is not providing one and `sd_crc_provided` goes to 0 — once, logged as
`003b`, not per block — so a card that DOES provide CRCs keeps full protection.

`stage1.bin` 4664 bytes, md5 `2caff16714240f416726463f0c4895d7`.

### Two other things runs 2 and 3 settled

- **The GPT structural override earned its keep.** `003a` fired, so the header
  parsed despite the CRC. The entries block at LBA 2 has no equivalent
  structural check, which is what finally stopped the boot — exactly the
  asymmetry the override was written to expose.
- **The UART is genuinely broken, independently of the SD path.** `0002` LSR
  reads `0x60` (THRE+TEMT, so the UART is present and idle) but `0003` LCR reads
  back `0x00` after writing `0x83`. Register writes do not land. `uart_live`
  correctly refused to touch THR, so it no longer self-wedges — but **a
  successful Linux boot will have no console until this is solved.** The
  unguarded `bridge_wb_stb_held_q` fix in soc_top.sv:1308 does not cover it.

## 6. The trace log decides between the remaining hypotheses

`tools/read_trace.sh` dumps and decodes `0x80400000` over JTAG. One round trip
now discriminates:

| Observation | Meaning |
|---|---|
| `T_INIT_RC != 0` | re-init itself failed; `T_CMD0_N` / `T_A41_N` say at which step |
| `T_GPT_RC = -1` | CMD18 rejected — card state |
| `T_GPT_RC = -2` | no `0xFE` data token |
| `T_GPT_RC = -3` | **CRC-16 mismatch — signal integrity, not desync. Lower the clock, do not chase the protocol** |
| `T_GPT_RC = 0`, `T_GPT_SIG != 0x20494645` | read succeeded, wrong data — addressing or offset |
| `T_GPT_SIG = 0x20494645` (`"EFI "`) | fixed |

The two hypotheses — command desync and marginal signalling at 5.08 MHz — are
both invisible to a zero-delay simulation, so **the sim passing is not evidence
that this fix works.** Only the trace is.

## 7. To confirm

```bash
# card in the PC:
sudo dd if=/home/ali/yocto_ACT/Concordia-2/stage1/stage1.bin \
        of=/dev/sdX bs=512 seek=64 conv=fsync

# card back in the board, then:
cd /home/ali/yocto_ACT/Concordia-2
./boot_sd.sh                 # programs and captures UART
tools/read_trace.sh          # dumps + decodes the DRAM trace
```
