# Concordia-2 — branch `linux_boot_SD`

Linux boots from the SD card on silicon: **card → stage 0 → stage 1 → OpenSBI →
Linux → login prompt**, unaided, with no JTAG and no host-side loading.

## Bitstream

| | |
|---|---|
| **File** | `src/out_bootrom/soc_top_synth_wrapper_y2.bit` |
| **md5** | `a29dfce289fd54055ca4ce9fb52c564b` |
| **Size** | 3,825,906 bytes |
| **Built** | 2026-10-05, Vivado 2018.2, part `xc7a100tcsg324-1` |
| **Timing** | `WNS=1.100  TNS=0.000  WHS=-0.041  THS=-6.278` |
| **Defines** | 116 resolved |

The `.bit` is **not** in git (`src/out_*` is ignored). Rebuild it with:

```bash
./build_bootrom.sh          # ~75 min; writes the path above
```

The hold figure `WHS=-0.041` matches the known-good reference builds and includes
0.30 ns of injected uncertainty, so true hold slack is positive.

Earlier bitstreams kept locally for bisection: `.bit.96cbb1ad.bak` (fixes 1+2,
hangs in sshd keygen), `.bit.959aee7a.bak` (fix 1 only), `.bit.eb58c88a.bak`,
`.bit.d1f1191f.bak`.

## Peripheral bus (branch `linux_boot_apb`, 2026-10-07)

Every register-mapped peripheral now sits behind **one** crossbar port and an APB bus:

```
xbar idx0 -> axi_apb_bridge -> apb_decoder -+- UART1 0x20000000   +- SPI2 0x20000280 (+burst window)
                                            +- UART2 0x20000080   +- I2C  0x20000300
                                            +- GPIO  0x20000100   +- PTC  0x20000400
                                            +- SPI-flash 0x20000200  +- PLIC 0x21000000
xbar idx1 DRAM (MIG)   idx2 boot ROM   idx3 CLINT (own 64-bit port)
```

It replaced `axim2wbsp` + `wb_intercon` + the STB-hold/swizzle glue and the per-device
`uart_axi` / `spi2_axi` / PLIC `wb_axi_slave` shims (crossbar 7 -> 4 slaves). The address
map is unchanged, so no software changes; an access to a hole in the APB windows now
faults instead of hanging. RTL in `src/soc/apb/`; plan, results and area in
[`docs/APB_PERIPHERAL_MIGRATION_PLAN.md`](docs/APB_PERIPHERAL_MIGRATION_PLAN.md).

## What this branch fixes

**`wb_axi_slave.sv` (DW=64, CLINT).** The 64-bit branch passed the AXI beat
through unshifted, so a sub-8-byte access to a `+4` register arrived on
`wstrb[7:4]`/`wdata[63:32]` while `clint_wb.sv` tests only `sel_i[3:0]` there.
Every 32-bit write to `mtimecmp_hi` was silently dropped, so OpenSBI's
`0xffffffff` guard was never replaced, MTIP never fired, `jiffies` never
advanced, and the kernel spun forever in `check_unaligned_access` at 57 kernel
lines. Fixed by swizzling on `addr[2]`.

**`axi_intercon.sv` (default routing).** `en_default_mst_port_i` sent every
address matching no `AddrMap` rule to slave 0 — the Wishbone bridge — and a
Wishbone access that never ACKs hangs the core at that instruction rather than
faulting. Any stray or unmapped access stopped the core dead (`mcycle +0`).
Fixed by mapping the io windows explicitly and disabling the default port, so
unmapped accesses return a bus error via `axi_err_slv`.

**`data_path.sv` (`REQ_DONE` dead deadlock-breaker).** A state whose own comment
reads "DEADLOCK BREAKER" had both exit terms dead: it compared
`st_comm_rob_id_o`, which `lsu_ql.sv:463` ties to a constant `'0`, against
`last_serviced_pc`, also reset to `'0` — so `0 != 0`, permanently false. The only
other term, `!hptw_req_active`, is a level that never dips between back-to-back
cacheable accesses. On an `sd`/`sd` pair the FSM parked forever, `dummy_ack`
stayed 0, `lsu_ql`'s `txn_q` stuck at `T_BUSY` and the core froze on store N+1
with no trap (no watchdog covers `REQ_DONE`). Fixed by comparing `rob_id_mem`,
the live MEM-stage id. **Latent since `1281a69`** — reachability is cycle-exact,
and the AXI latency changes moved the design onto the wrong side of that margin.

### Verification status — read this before trusting the above

* Fix 1 (CLINT) is **solidly verified**: register-level proof plus many boots.
* Fix 2 (default port) closes a real hazard but was **not** the cause of the
  stall; two boots on `96cbb1ad` still hung.
* Fix 3 (deadlock) is **partially verified**: on `a29dfce2` one boot reached a
  login prompt through RSA/ECDSA/ED25519 keygen — the exact workload that hung
  `96cbb1ad` twice — and a second run was inconclusive (cut short by a too-short
  test budget, not a measured hang). A proper repeat sweep with an adequate
  per-boot budget has not been run yet. Treat the stall as *probably* fixed, not
  proven.

Also here: AXI front ends for UART1/CLINT/PLIC, the SPI2 burst-read FSM (410
KB/s, 88× faster card reads), and SD card tooling with O_DIRECT write
verification.

## Where to start

* **[docs/SD_BOOT_HOWTO.md](docs/SD_BOOT_HOWTO.md)** — write the card and boot, step by step
* [docs/SD_BOOT_RESULT_20261001.md](docs/SD_BOOT_RESULT_20261001.md) — full debug record and measurements
* `scripts/` — build and boot scripts (entry points symlinked at the root)
* `tools/` — SD card writers and JTAG probes

## Gotchas worth knowing before you touch this

* The kernel command line comes from the FDT **compiled into `fw_jump.bin`**, not
  from the card's dtb slot. Patching the dtb slot has no effect.
* The rootfs is an initramfs in RAM — nothing on the board survives a reboot, and
  there is no network interface.
* Never verify a card write with a plain `dd | md5sum`; the read comes from the
  buffer cache and matches even if the card rejected it. Use `tools/write_slot.sh`.
* Leaving `openocd` attached silently blocks Vivado from programming, and the
  board keeps its old image.
