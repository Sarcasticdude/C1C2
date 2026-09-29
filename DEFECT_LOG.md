# Concordia-2 — defect log

Every defect found while bringing Linux up on silicon, with the flag or file that fixes it.
All flag states verified against the final bitstream `130b5ddb` (`src/out_c2fix12`).

Legend — **Fix type**: `flag` = define-gated, `source` = direct RTL edit (no flag),
`tooling` = build/boot infrastructure, `config` = rootfs or parameter file.

---

## 1. RTL defects — flag-gated

| # | Defect | Effect | Flag | In netlist |
|---|---|---|---|---|
| 1 | Reserved RVC encodings silently mis-expanded instead of trapping. 8 guard sites in `decompressor.sv` were compiled out of **every** build. `0x0000` expanded to `addi s0,sp,0`. | Illegal compressed encodings executed as valid instructions | `RVC_RESERVED_TRAP` | yes |
| 2 | An excepting ROB entry was retired anyway: `commit_reg = reg_write & ~exception` on a commit that happened regardless, so the entry popped with its result discarded. | **ld.so register loss.** `mepc`/`mcause`/`mtval` all looked precise while a register write vanished | `ROB_NO_RETIRE_EXC` | yes |
| 3 | Deferred data-fault head-hold released on fault *detection*, not *delivery*, so the memop was no longer at the head when the fault arrived. | Fault stamped on the wrong ROB entry | `DFAULT_PRECISE2` (with `DFAULT_PRECISE`) | yes |
| 4 | Deferred store page fault stamped on `rob_head` instead of the faulting store's own entry, flushing older in-flight loads whose writebacks were then lost. | Page copies displaced by one unrolled block | `DFAULT_ATTRIB_FIX` | yes |
| 5 | Walker fetch-fault staleness check was page-granular, so a fault raised for PC X was delivered for any other PC in X's page. | Fetch fault charged to the wrong instruction | `IWALK_EXACT` | yes |
| 6 | I-side PMP verdict registered one cycle by `PmpInputReg` but gated with the **current**-cycle `~TLBMiss`: a fault computed on a garbage PA during an ITLB miss was delivered one cycle later once the TLB hit. | Spurious `mcause=1` on a valid PTE — killed Linux at `handle_exception+0x0` | `IMMU_PMP_TLBMISS_Q` | yes |
| 7 | `mo_err_hold_q` in `cvw_icache_wrap.sv` is a sticky bus-error flag with **no record of which line errored** — set by any error, cleared by any ack — so a wrong-path fetch's error was delivered on the next legitimate fetch. | Spurious `cause=1` on valid code. Took Linux from dying in `rc` to completing init | `C2_BUSERR_QUAL` | yes |
| 8 | Same shape one level up: `icache_fetch_err_i` was ORed into `af_if1_raw` with no compare against the PC the fault would be charged to. | Residual misattribution (measured: 1 per boot) | `C2_BUSERR_PCQUAL` | yes |
| 9 | Fetches to addresses the AXI fabric does not decode return a bus error. PMA already faults them synchronously and squashably, so the late bus error only added a fault arriving *after* the squash. **Measured ~4836 per boot.** | **The Linux blocker.** ~4836 chances per boot for a fault to escape its squash onto a committing instruction | `C2_BUSERR_DRAMONLY` | yes |

## 2. RTL defects — source-level (no flag; carried in the file)

| # | Defect | Effect | File | Verified present |
|---|---|---|---|---|
| 10 | `inst_addr_malign_mem` used `\|pc_jump_mem[1:0]`, trapping every taken RVC branch to a 2-mod-4 target. Self-inflicted regression from making a pre-C ACT config trap on +6 targets. | Spurious misalign trap on RVC branches | `data_path.sv` | yes |
| 11 | `MEPC_WR_MASK`/`SEPC_WR_MASK` = `…FFFC` cleared bit[1] on **every** trap entry, so a trap at a 2-mod-4 PC recorded `pc-2`. | xRET resumed mid-instruction | `csr_file.sv` | yes |
| 12 | Interrupt `epc` computed as `cinst_pc + 4` — 2 bytes too far after a compressed instruction. Needed a new ROB `seq_next_pc` field; the existing `next_pc` is written only on redirects. | Interrupt **skipped** the next instruction | `rob.sv`, `csr_file.sv` | yes (6 refs) |
| 13 | `pmpaddr` CSRRS/CSRRC read-modify-wrote the raw register instead of the read-as view. With `PMP_G=3`, `pmpaddr[2]` reads 0 in OFF/TOR, so `csrs` had to clear it. | WARL violation; `rv64mi-p-pmpaddr` failure | `csr_file.sv` | yes (9 refs) |
| 14 | Opcode 0 decoded as a "flushed instruction" no-op, so genuine all-zero instructions never trapped — and at 4-mod-4 swallowed the next instruction. | Illegal instruction executed silently | `decode_control.sv` | yes (case removed) |
| 15 | IADU compressed-path guarded by `is_comp & ~o_is_illegal`, corrupting `mtval` and swallowing instructions. | Wrong `mtval` on illegal compressed encodings | `iadu.sv` | yes |
| 16 | **Four HPTW data-side fault outputs left dangling**: `.LoadAccessFaultM()`, `.StoreAmoAccessFaultM()`, `.LoadPageFaultM()`, `.StoreAmoPageFaultM()`. Every walker-originated data fault was discarded. | Live-lock at **0.06%** fault delivery (51 373 walk restarts, 29 traps) | `data_path.sv` | yes |

## 3. Instrumentation added (observation only, off byte-identical)

| Flag | Purpose | Read via |
|---|---|---|
| `GIVEUP_DETECT` | sticky I/D bus-error and watchdog detector | RO CSR `0xFC0` |
| `C2_BUSERR_ADDR` | latches the erroring line address | port into `data_path` |
| `C2_IAF_WITNESS` | which `af_if1_raw` term fired, erroring line vs charged PC, blocked/delivered counts, error address class | RO CSR `0xFC1`–`0xFC4` |
| `C2_BUSERR_COUNT` | sim-only misattribution counters (`$display`/`final`) — deliberately **not** in the netlist | simulation log |

## 4. Tooling and infrastructure defects

| # | Defect | Effect | Fix |
|---|---|---|---|
| 17 | **`run_synthesis_y2.tcl` silently drops any define lacking an explicit `lappend DEFINES` line.** A wrap can `set ::FLAG 1` and the bitstream simply will not contain it. 9 of 111 production defines had no pass-through; 4 were real logic (#1, #2, #3, #5). | Four verified fixes never reached silicon, for months | pass-throughs added; `build_*.sh` now **fails** if a critical define is absent from the resolved list |
| 18 | `icache_req_gated` is assigned with a comment about walker gating and **used nowhere**. The live request at `rv64imac_top.sv:1166` omits `~hptw_stall_o`. | Documented gating never took effect | **NOT fixed** — effect untested, recorded only |
| 19 | `verify_load_board2.py` hardcoded `Image-initramfs-my-soc.bin`, ignoring `KERN_IMG`. | Read-back verification reported false `LOAD_VERIFY_FAIL` for any non-default image, discrediting a real safety net | honours `KERN_IMG` |
| 20 | `boot_board2_ttyusb1.sh` resumes the core even when the loader exits non-zero. | A genuinely truncated load boots anyway and looks like a core bug | **NOT fixed** — open |
| 21 | GDB cannot see non-standard CSRs unless OpenOCD is told to expose them. An absent CSR *errors* rather than reading 0. | `0xFC0` read looked like a missing CSR when the CSR was present | `riscv expose_csrs …,4032-4036` in `debug_bscan.cfg` |
| 22 | CVW PMA region config is stock, not this SoC: `BOOTROM` at `0x1000`, `UART` at `0x10000000` (real UART is `0x20000000`), `SPI`, CLINT/PLIC at wrong addresses. Only `UNCORE_RAM` matches. | PMA and the AXI fabric disagree over large parts of the map | **NOT fixed** — recorded; contributes to #9 |

## 5. Rootfs / boot configuration defects

| # | Defect | Effect | Fix |
|---|---|---|---|
| 23 | `/etc/inittab` runs getty on `ttyS0`, which this kernel never registers (console is `hvc0`). | Boots perfectly but **no login prompt**; `Id "S0" respawning too fast` | `Image-console.bin` — inittab patched in place to `/dev/console` |
| 24 | `/etc/securetty` lists `console`, `ttyS0-4`, `ttySAC0/1` but **not `hvc0`**. | `login:` appears, then root is refused — looks like a boot failure | use `/dev/console`, not `hvc0` |
| 25 | Live `img/fw_jump.bin` was byte-identical to `fw_jump-diag.bin`. | Boots diagnostic OpenSBI silently | restore from `.stock`; md5-check in pre-flight |
| 26 | FT2232H console renumbers between `ttyUSB0`/`ttyUSB1` across re-enumerations while scripts hardcode one. | No console output | resolve interface `:1.1` at runtime |
| 27 | A stale `cat` **or an attached `screen` session** holds the console. `fuser` did not report the screen case. | Capture fails with `Device or resource busy`; keystrokes eaten | `screen -ls` + `screen -S <n> -X quit`, then `fuser` kill |
| 28 | Only **400 bytes** of zero padding remain after the initramfs cpio `TRAILER`; re-archiving as non-root loses `/dev` nodes. | Cannot append a cpio; naive rebuild breaks the rootfs | patch in place at identical byte count (`make_image_console.py`) |
| 29 | Inferring the initramfs region from cpio `TRAILER` markers overshoots — `TRAILER!!!` also occurs **outside** the initramfs. | Zero-padding clobbered `__initramfs_size` and live kernel code; kernel died before its first `printk` | derive from `__initramfs_start`/`__initramfs_size`; assert `od -An -tu8 -j 33465360 -N8` == `18721280` |

---

## 6. Measurement errors of my own (recorded so they are not repeated)

| Claim | Reality |
|---|---|
| "The kernel is RVC-compiled throughout, so the IALIGN fixes are each sufficient to block a Linux boot" | **Wrong.** The shipped kernel's own embedded config says `# CONFIG_RISCV_ISA_C is not set`; kernel, busybox, libc and ld.so are **0.00% compressed**. The bus-error work was the cure. A rebuilt 52.5%-compressed kernel *does* now boot clean, which validates the fixes without crediting them for the unblock. |
| "Goal reached" (called on the init sequence) | Premature — the same log then showed two Oops and a panic. |
| Misattribution is the killer | Measured 1 misattribution vs **4836** delivered errors per boot. Real but marginal. |
| Top-of-DRAM speculative fetch is the trigger | Refuted by a non-vacuous silicon test (`EDGE=0` with `POSCTL-B` proving detection works). |
| PC advanced, so the core is live | Contaminated: repeated JTAG halt/resume single-steps the core. UART growth is the uninvasive signal. |
| `GIVEUP_DETECT` bit[1] shows a spurious error | It is **post**-gate, and in that run my own probe caused it. |

---

## 7. Known-unfixable

| Item | Reason |
|---|---|
| ACT `priv_InterruptsS`, `priv_InterruptsSSm` (2 of 312) | The Sail reference injects no external interrupt on this platform. Needs an msip/PLIC-capable reference build. |
| riscv-tests: Zacas ×3, `ma_data`, `breakpoint` (5 of 114) | Not applicable to this configuration. |

## 8. Final verification state

ACT **310/312** PASS, 0 TIMEOUT · riscv-tests **109/114** (5 N/A) · riscv-dv **13/13** MATCH ·
CoreMark **3/3** reference CRCs · Dhrystone **18/18** · xv6 to shell · ISA coverage **100%** (98/98) ·
Linux to root login with **zero faults**, both with the shipped kernel and a 52.5%-compressed one.

---

## 9. Disabled fixes removed during cleanup (2026-09-28)

Three `ifdef` blocks in `rob.sv` held fixes that were written and documented but **never enabled
in any build**. Per instruction, they were removed rather than enabled — enabling an unverified
flag would require a full re-verification cycle for no established benefit. Each block was
collapsed to its `else` arm, which is precisely what the working bitstream compiles, so
behaviour is unchanged (verified: preprocessed output byte-identical).

Recorded here so the analysis is not lost with the code.

| Flag | Claimed defect | Assessment at removal |
|---|---|---|
| `TRAPFLUSH_PREV_FIX` | `trap_flush_prev <= trap_flush` sits in the final `else` after `else if (trap_flush)` (rob.sv:373/398), so `trap_flush` is provably 0 there and `trap_flush_prev` can never be 1. The three gates using `!trap_flush_prev` (≈435, 437, 548) are therefore permanently true, and the intended "suppress stale MEM-stage signals for one cycle after a trap" protection never engages. **Structure confirmed by reading the code, not the comment.** | Real and still present in the shipped bitstream. No observed symptom: the core boots Linux and passes ACT 310/312 without it. Vivado reported no constant-propagation on `trap_flush_prev` in the c2fix12 build. |
| `REFIRE_GATE_FIX` | Anti-refire one-shot for `flush_rst`. Without it, a held branch/mret in MEM re-fires `flush_rst` every cycle, the RST blind-revalidate re-validates a live producer as `rob_head` drifts, and the consumer reads a stale `reg_file` value — described as "the silicon torn-code-pointer tear". | Probably superseded. That symptom class was resolved by other means (queueless LSU, the ROB and bus-error fixes). Not reproduced since. |
| `FWD_GEN_FIX` | Without a generation compare, a recycled ROB slot with `complete=1` serves foreign data to a consumer. | Very likely moot: it needs per-slot generation tracking from `STQ_ROBUST`, which is off in every build, and `lsu_ql.sv` carries the generation itself unconditionally. |

| `RST_FLUSH_INSERT_GUARD` | In `rst.sv`, the flush branch is last in the `always_ff`, so its `valid <= 1` overrides the insert's `valid <= 0` earlier in the same block — and it ranks the OLD rob_id, because `rob_id_exe` is not visible yet under NBA semantics. A register whose producer is legitimately in flight then reads as "settled in the RF", and the next consumer gets the previous committed value. The commit branch already carries this guard; the flush branch does not. Described as silicon-measured. | Real per the description, and the unfixed path is what ships. No observed symptom on the current build: Linux boots and ACT is 310/312 without it. Removed with the off-path retained, per instruction not to enable unverified flags. |

| `MMU_CVW_PARITY` | In `hptw.sv`, the base-page-table PPN select. The shipped path leaves the L3 term un-gated and uses `SvMode != P.SV48` for the L2 term, which also matches BARE / SV57 / reserved encodings. The flag restores an exact mode test (`SvMode == SV48` for L3, `SvMode == SV39` for L2). Under a clean Sv39 walk the two agree; on a stale FSM state or a satp mode transition they diverge and the wrong base page-table PPN is selected, giving a wrong PA. | Real per the description and in the page-walk path. No observed symptom on the current build: Linux boots and ACT is 310/312. Note this is a *walk-address* defect, distinct from the bus-error fault-attribution bugs (#7-#9) that actually blocked Linux. Removed with the off-path retained, per instruction not to enable unverified flags. |

**If any of these symptoms resurfaces**, the fixes are recoverable from git history on
`linux-boot-20260926` (commit prior to the 2026-09-28 cleanup) and from
`src/soc/core/rob/rob.sv.bak_cleanup1`.
