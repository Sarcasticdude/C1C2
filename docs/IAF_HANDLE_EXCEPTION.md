# The second bug: instruction access fault at `handle_exception+0x0`

Assumes the ROB fix (`DFAULT_ATTRIB_FIX`) is correct. This is the failure that remains.

## What the silicon reports

`out_combo` md5 `140da45585a8` and `out_dfafix` md5 `ecaf310e`, identical:

| field | value | reading |
|---|---|---|
| `cause` | 1 | instruction **access** fault (PMA/PMP/bus), **not** a page fault (would be 12) |
| `epc` == `badaddr` | `ffffffff80abdf98` | `handle_exception+0x0`, the trap vector's first instruction |
| `sstatus` | `0x200000100` | SPP=1 → faulted while in S-mode |
| GPRs | all user (`0x3fba...`, `0x3fd4...`) | the saved context is user's |
| `Comm` | `modprobe`, PID 42 | the kernel's first usermode helper |

SPP=1 with user GPRs means a **nested** trap: U-mode trapped, and a second fault hit inside the
entry path before the context was switched, overwriting `sepc`/`scause`/`stval`. So the second
fault occurred at `handle_exception+0x0` — the fetch of the trap vector itself.

Baseline `out_pmpfix` gets five kernel milestones further (`Freeing unused`, `Run /sbin/init`)
and dies later inside ld.so. So this is a genuine regression, at the first userspace program.

## The live fault expression

`IFAULT_DELIVER_FIX` is set in every build, so the active path is `data_path.sv:1597`
(`final_instr_af_if` at :1448 is dead code in these builds):

```systemverilog
af_if1_raw = ((instr_access_fault_if & ~sel_hptw)
            | icache_fetch_err_i
            | (hptw_instr_access_fault & iwalk_pc_match)) & ~ifault_settle;
```

| term | walker-idle guard | PC-match guard | settle mask |
|---|---|---|---|
| `instr_access_fault_if` (PMA/PMP) | `~sel_hptw` | — | yes |
| `hptw_instr_access_fault` | — | `iwalk_pc_match` | yes |
| **`icache_fetch_err_i`** (L2 give-up) | **none** | **none** | yes |

`icache_fetch_err_i` is `inport_error_o` from the CVW I-cache (`rv64imac_top.sv:1168`), i.e.
`l2_cache_outport.sv:1129  read_error_q` — the read watchdog giving up
(`L2_OUTPORT_WDOG_TIMEOUT 4096`). Both `L2_GIVEUP_FAULT` and `L2_OUTPORT_WDOG` are live.

**The bus-error term has no address qualification.** The I-cache reports an error for the line
*it* was fetching, which may be a run-ahead or wrong-path fetch, and it is pinned on whatever PC
IF1 holds when it arrives. That is the same defect class already fixed for the other two terms.

Supporting evidence already in the tree — `data_path.sv:2633` records a prior measurement:

```
// probe: afraw=1 from icache_fetch_err_i with iaf=hiaf=0
```

i.e. the fault fired from the bus-error term with PMA/PMP **and** HPTW both zero.

## Hypotheses eliminated

| hypothesis | why it is dead |
|---|---|
| stale PMP PA/privilege delivered at trap entry | `ipmp_stale.S` phases A+B **pass** on the failing config; `ifault_settle = trap \| trap_ret_mem \| dbg_ret \| ifault_settle_q` already masks both windows |
| `final_instr_af_if` (:1448) unguarded path | dead code — `IFAULT_DELIVER_FIX` is set in all builds |
| `af_if1_hold_q` surviving a trap redirect | `if1_if2_clr = core_halted \| trap \| trap_ret_mem \| dbg_ret` clears both the hold and the IF1→IF2 fault register |
| `TRAP_PRIV_FETCH{,2,3}` | `out_combo` carried all three and failed identically |
| incomplete ROB fix | `[DFALLBACK]` fallback = 0 of 957 fault events, 58 sv39 tests |

`IMMU_PMP_PA_MATCH` (written 2026-09-25, `mmu.sv`) therefore targets the **wrong term**. It is
ACT-harmless but unvalidated and should not ship on this evidence. Keep it off.

## CVW comparison

| | CVW | Concordia-2 |
|---|---|---|
| pmpchecker inputs | live `PhysicalAddress`, live `EffectivePrivilegeModeW` | **registered** (`PmpInputReg`) |
| `InstrAccessFaultF` gate | `& ~TLBMiss` (live) only | `~TLBMiss` for PMA, `~TLBMiss_q` for PMP, `& ~TLBPageFault` |
| IMMU privilege source | `PrivilegeModeW` (committed) | `immu_priv_eff` |
| fetch-fault hold latch | none | `af_if1_hold_q` |
| settle mask | none | `ifault_settle` |
| walker PC-match guard | none needed | `iwalk_pc_match` |
| L2 give-up fault term | none | `icache_fetch_err_i`, **unguarded** |

CVW needs none of these guards because nothing is delayed: the fault is computed and consumed in
the same cycle. Every Concordia guard is compensation for the registered cut — and the one term
added beyond CVW's design (`icache_fetch_err_i`) never got one.

## Next step: measure, do not guess

`GIVEUP_DETECT` and `IAFPROBE` are both **off** in the shipped builds, so CSR `0xFC0` does not
exist in the current bitstream and the board cannot be interrogated without a rebuild.

Build `out_combo` + `GIVEUP_DETECT` + `IAFPROBE`, boot Linux once, and read at the panic:

| what | where | tells us |
|---|---|---|
| CSR `0xFC0` bit [1] | `icache_giveup_ever_q` | did the I-cache ever give up |
| CSR `0xFC0` bits [7:4] | `dcache_retry_max_q` | watchdog pressure |
| `dbg_iaf_term_pmapmp` / `_buserr` / `_hptw` | ILA | **which of the three terms fired** |
| `dbg_iaf_va` / `dbg_iaf_pa` | ILA | the address the verdict was computed for, vs the PC blamed |

If `_buserr` is the term, the fix is an address qualifier on `icache_fetch_err_i` (the I-cache
must report the erroring line's address, compared against the PC being blamed) — not anything in
the PMP path.

Reproducing in simulation needs an injected L2 read stall longer than 4096 cycles during a
run-ahead fetch; the behavioral DDR model never stalls that long on its own.

## Three reference cores agree on two principles; Concordia-2 violates both

Sources: CVW `/home/ali/Downloads/cvw-main`, BOOM v4 `/home/ali/yocto_ACT/riscv-boom/src/main/scala/v4`,
CVA6 `/home/ali/yocto_ACT/cva6`.

### 1. A fault is bound to the address/instruction it belongs to

| core | how |
|---|---|
| CVW | `pmpchecker` combinational on the live PA; `InstrAccessFaultF` consumed the same cycle it is computed |
| BOOM v4 | every ROB-directed message carries its own `Valid(UInt(robAddrSz.W))`; `rob.scala:436` stamps `GetRowIdx(io.lxcpt.bits.uop.rob_idx)` |
| CVA6 | the fault is a field of the fetch response: `cva6_mmu.sv:409  icache_areq_o.fetch_exception.tval = icache_areq_i.fetch_vaddr`, latched with `icache_vaddr_q <= icache_dreq_i.vaddr` |
| **Concordia-2** | `icache_fetch_err_i` is a bare side-channel signal ORed into `af_if1_raw` with **no** address qualification, pinned on whatever PC IF1 holds |

### 2. The privilege update and the PC redirect are ONE event

| core | how |
|---|---|
| CVW | `ifu.sv:191` feeds the IMMU the committed `PrivilegeModeW`, never a look-ahead |
| BOOM v4 | traps are raised AT COMMIT (`rob.scala:587`) and eret redirects are delayed to match (`core.scala:438  ShiftRegister(csr.io.evec, 3)`) |
| CVA6 | `csr_regfile.sv:2371  ld_st_priv_lvl_o = (mprv) ? mstatus_q.mpp : priv_lvl_o` — **both** MMU privilege inputs derive from the same committed `priv_lvl_o`; the split exists only for the architectural MPRV override, never as a timing look-ahead |
| **Concordia-2** | PC redirects at MEM, privilege commits at ROB commit. The gap is patched per-path with look-aheads |

CVA6 is the important data point here, because it *also* has two privilege signals
(`priv_lvl_i` for fetch, `ld_st_priv_lvl_i` for load/store) — so a split is not itself wrong.
The difference is *why*: CVA6 splits for MPRV semantics that the spec requires, and both sides
track the same committed privilege. Concordia splits for timing:

```systemverilog
// I-side, SRET_PRIV_FETCH active in BASELINE and combo:
immu_priv_pretrap = (sret_to_user | sret_priv_settle_q) ? 2'b00 : immu_priv_base;
// D-side, MRET_PRIV_DATA_FIX off:
dmmu_priv_eff     = current_priv_mode;
```

So while a process enters userspace, the I-MMU checks fetches as **U** while the D-MMU still
checks loads/stores as **S**. No reference core has such a window.

### 3. PMP check timing

| core | `always_ff` in the PMP checker | inputs |
|---|---|---|
| CVW | none | live PA, live privilege |
| CVA6 (`pmp/src/pmp.sv`) | **0** | live |
| Concordia-2 | `PmpInputReg` on the I-side | registered PA + registered privilege |

### Why this bears on the `modprobe` failure

- The failure is in the **first userspace program** of the boot, i.e. the first `sret` S→U.
- `data_path.sv:1283-1291` states that path is untested: *"ACT U-mode tests enter U via mret, so
  this path was not covered."* The 245-test suite never exercises `sret` S→U.
- `SRET_PRIV_FETCH` exists because without it the first user fetches were checked as S, which
  cannot execute U pages — xv6 livelocked on endless instruction page faults at `initcode` VA
  `0xe4`. So the window is known to matter and is patched, not removed.

Caveat against over-reading this: `SRET_PRIV_FETCH` is active in the **baseline** too, and the
baseline boots further. If the divergence is involved it is as a latent hazard whose timing the
ROB fix changes, not as a defect the ROB fix introduced.

`MMUPRIV_PROBE` (`data_path.sv`, near `dmmu_priv_eff`) counts divergent cycles, the longest run,
and how many instruction page/access faults land inside the window. Measured on xv6 (enters U via
`sret`) versus an ACT U-mode test (enters U via `mret`).
