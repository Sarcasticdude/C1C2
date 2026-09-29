# dword (ld.so) bug — load-path register reachability audit

Status: **paper analysis of the D-side load path is now exhausted.** Every enumerated
latched/live signal pair has been resolved. Only one ever permitted a divergence, and
that one is already fixed.

## Method

The rule applied to each register, after three tests that were structurally incapable of
failing: *what sequence of FSM states makes this value stale relative to its consumer —
and if no such sequence exists, discard it without writing a test.*

## The failing instruction

```
ed28:  ld  a5,696(a0)     # l_info[DT_GNU_HASH]
ed30:  ld  a4,8(a5)       # d_un.d_ptr        <- BAD VALUE BORN HERE
ed34:  ld  a5,0(a0)       # l_addr (base) -- measured CORRECT
ed38:  add a4,a4,a5
ed3c:  lw  a3,0(a4)
ed44:  lw  a5,8(a4)       # bitmask_nwords    <- assert observes the failure here
```

`0xed44` read `"ard\0"` faithfully from the address it was given, and the base at `ed34`
is correct, so the corruption is the `d_ptr` returned by **`ed30`**. Observation point and
fault origin are 20 bytes apart; earlier notes conflated them.

## Reachability table

| register | consumer | divergence reachable? |
|---|---|---|
| `ctx_q` (lsu_ql.sv) | `load_aligner` | **No** — written only in the `T_IDLE` arm, frozen through `T_BUSY`; ctx and data are structurally the same access. |
| `PmpInputReg` (mmu.sv) | I-side `pmpchecker` vs current-cycle `~TLBMiss` | **Yes** — proven. This is IAF mechanism 1, fixed by `IMMU_PMP_TLBMISS_Q`. |
| `mem_addr_mem_virt_q` → `hptw_idle_addr` | HPTW `IEUAdrExtM` | **No** — see below. |
| `precheck_done_q` / `precheck_clean_q` | `dmmu_serve_mem` | **No** — see below. |

## Why `mem_addr_mem_virt_q` cannot mispair the DTLB

`mem_addr_mem_virt_q` is re-registered unconditionally every cycle (no write enable,
data_path.sv:2628-2640), so it *is* always one cycle behind the live address. It reaches
`IEUAdrExtM` only through `hptw_idle_addr`, and only while `sel_hptw == 0`.

The concerning failure mode would be a DTLB entry whose **tag** comes from the live VA
while its **PTE** comes from a walk of a stale VA — live VPN mapped to the wrong PPN,
which returns valid data from the wrong page with no fault: exactly the dword signature.
That cannot happen:

1. `hptw_vaddr_stable` (data_path.sv:2486-2497) captures on
   `DTLBMissOrUpdateDAM && !sel_hptw`, and under `DPRECHECK_FIX` it captures
   `dmmu_serve_mem ? mem_addr : mem_addr_mem_virt` — **both live**, never the `_q` copy.
   Its enable fires only at miss detection, so it holds for the whole walk.
2. During the walk `sel_hptw == 1`, so `IEUAdrExtM == hptw_vaddr_stable`, and
   `TranslationVAdr` (hptw.sv:161) follows `IEUAdrExtM` combinationally — the walker walks
   `hptw_vaddr_stable`.
3. On the write cycle, `SelHPTWAdr = SelHPTW & ~(DTLBWriteM | ITLBWriteF)` (hptw.sv:355)
   goes **low**, so `IHAdrM = IEUAdrExtM = hptw_vaddr_stable` (hptw.sv:365).
4. The DTLB tag is `VPN = VAdr[VPN_BITS+11:12]` (tlb.sv:116) off `dmmu_vaddr`, which with
   `sel_hptw == 1` is `hptw_muxed_addr_raw = IHAdrM`.

So tag and PTE both derive from the *same held register*. A stale capture would walk the
wrong VA **and** tag the entry with that same wrong VA — the lookup then still misses and
the walk repeats. The consequence is extra latency or a hang (which is what
`DPRECHECK_FIX` was added to cure), never silent wrong data.

`precheck_done_q` resolves with it: its only role is dropping `dmmu_serve_mem`, which
switches `IEUAdrExtM` from `mem_addr` to `hptw_idle_addr`. Since that input is inert while
`sel_hptw == 0`, and is overridden by `hptw_vaddr_stable` the moment the walker starts,
dropping `dmmu_serve_mem` mid-access cannot substitute an address into a live translation.
The DMMU lookup itself uses `dmmu_vaddr`, live on both arms (data_path.sv:2720).

## Consequence

Guessing which register diverges has been exhausted on this path. The remaining
instrument is direct measurement: an RTL probe triggered on `PC[11:0] == 0xd30 && priv == U`
(ASLR does not move the page offset; confirmed — `ra` low 12 bits were `b1c` in both Oops
dumps), capturing a free-running ring of `{VA, PA, returned data, ROB id, dest reg}`.
A single-shot latch is not enough: offset `0xd30` collides across pages, so the ring plus a
hit counter is required, with the ld.so instance identified from the captured VA's high bits.
