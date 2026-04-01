# Verilator icache Stall on riscv_rand_jump_test

## Symptom

`riscv_rand_jump_test` deadlocks in Verilator with `icache=1` permanently at a specific PC
(e.g., `0x80000850`). The same test passes VCS (confirmed on March 6 run). Other tests
(`loop_test`, `jump_stress`) pass Verilator without issue.

Example stall output:
```
STALL @cyc=823 stall_for=101: if_id=0 rob_empty=0 rob_n=3 fetch_pc=0000000080000850
  | lsu=0 mul=0 div=0 icache=1 atomic=0 rob_stall_id=1
```

## Root Cause

Two interacting factors:

### 1. `rr_arb_tree` UNOPTFLAT in Verilator

The PULP AXI `rr_arb_tree` (round-robin arbiter inside `axi_xbar`) uses a binary tree to
propagate grant decisions. The tree-internal arrays (`gnt_nodes`, `req_nodes`, `index_nodes`)
create apparent combinational dependencies that Verilator cannot flatten into a clean DAG.
Verilator marks them `UNOPTFLAT` (the PULP library already suppresses the warning with
`/* verilator lint_off UNOPTFLAT */`, but this only silences the warning — it does not fix
the evaluation order).

In a bad evaluation ordering, Verilator computes a stale/zero grant for one arbitration
pass, and since no signal subsequently "changes" from Verilator's perspective, no
re-evaluation is triggered. The arbiter gets stuck producing no grant.

**VCS is not affected** because it uses event-driven simulation with delta cycles: after
every signal change all dependent combinational blocks are re-scheduled and evaluated
repeatedly until the system converges, guaranteeing the correct stable state within the
same clock cycle.

### 2. `CUT_ALL_AX` Latency Mode Amplifies the Issue

The xbar is configured with `LatencyMode: axi_pkg::CUT_ALL_AX` in
`src/soc/AxiInterconnect/axi_intercon.sv`. This adds spill registers (2-entry FIFOs) on
**both** the slave-port (demux input) and master-port (mux output) AX channels. These
registered stages break the combinational AR path into multiple discrete clock-cycle
segments, multiplying the opportunities for Verilator's static evaluation order to produce
a stale grant that never self-corrects.

### Combined Effect

In `rand_jump`, random jumps produce frequent simultaneous IFU + LSU cache misses. When
both miss at the same time:

1. Both send AR requests to the AXI crossbar.
2. The crossbar grants one (LSU wins arbitration first).
3. `axi_mem_slave` accepts LSU's burst; `arready → 0` while it serves data.
4. The mux's output spill register holds IFU's pending AR, waiting for `arready → 1`.
5. When LSU's burst completes, `arready → 1`; the mux should grant IFU.
6. **In Verilator:** the `rr_arb_tree` evaluates with stale `gnt_nodes`, produces no grant.
   IFU's AR never reaches the slave. `icache_ack` never fires. Pipeline freezes.

`loop_test` and `jump_stress` rarely exercise this concurrent-miss scenario because they
have simpler, more sequential load/store patterns.

## Relevant Files

| File | Role |
|------|------|
| `src/soc/AxiInterconnect/axi_intercon.sv` | Xbar config (`LatencyMode`, `FallThrough`) |
| `src/soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/rr_arb_tree.sv` | Arbiter with UNOPTFLAT |
| `src/soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_mux.sv` | Mux using `rr_arb_tree` |
| `src/soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/spill_register.sv` | 2-entry pipeline reg |
| `src/soc/core/axi_mem_slave.sv` | Single-read-at-a-time RAM slave |
| `src/soc/core/rv64imac_top.sv` | IC FSM (`IC_IDLE → IC_WAIT_ACCEPT → IC_WAIT_ACK`) |
| `src/soc/core/l2_cache_outport_32.v` | Cache-to-AXI bridge; drives `outport_arvalid_o` |

## Fix Options

### Option 1 — Change `FallThrough` (lowest risk)

In `src/soc/AxiInterconnect/axi_intercon.sv`:

```sv
// Before:
FallThrough:        1'b0,

// After:
FallThrough:        1'b1,
```

Makes internal channel-tracking FIFOs combinationally transparent when they contain a
single entry. Reduces R-channel routing latency and may break the stale-state condition
by ensuring signal changes propagate within the same evaluation pass.

**Risk:** Low. Synthesis-safe. Does not change the number of pipeline stages on AX channels.

---

### Option 2 — Switch to `NO_LATENCY` (simulation fix, not synthesis)

In `src/soc/AxiInterconnect/axi_intercon.sv`:

```sv
// Before:
LatencyMode:        axi_pkg::CUT_ALL_AX,

// After:
LatencyMode:        axi_pkg::NO_LATENCY,
```

Makes all AX channels fully combinational (spill registers become transparent bypasses).
Verilator correctly handles fully combinational paths through its iterative convergence.
The UNOPTFLAT arbiter still exists but its inputs change combinationally so re-evaluation
is triggered correctly within the same clock cycle.

**Risk:** Medium. Correct for simulation in both VCS and Verilator. **Not suitable for
synthesis** — eliminates pipeline registers on the AX channels, creating long combinational
paths through the crossbar. Use `CUT_ALL_AX` (or `CUT_MST_AX`) for synthesis builds.

---

### Option 3 — Pipeline `axi_mem_slave` reads (architectural fix)

In `src/soc/core/axi_mem_slave.sv`, allow the slave to accept a new AR request during the
last beat of the current burst (AXI pipelined reads):

```sv
// Before:
assign arready = (rd_state_q == RD_IDLE);

// After:
assign arready = (rd_state_q == RD_IDLE) ||
                 (rd_state_q == RD_BURST && rvalid && rready &&
                  rd_beat_cnt_q == arlen_q);
```

Eliminates the idle cycle between consecutive bursts. Reduces the contention window from
"full burst duration" to near-zero. The pending AR stored in the mux's output spill
register gets accepted immediately on the last beat instead of waiting for the slave to
return to `RD_IDLE`.

**Risk:** Low. Architecturally correct AXI behavior. Synthesis-safe. Works in both VCS
and Verilator. Does not modify any PULP IP.

Note: this reduces the problem but does not eliminate the `rr_arb_tree` UNOPTFLAT
condition. If Option 3 alone is not sufficient, combine with Option 1 or 2.

---

## Recommended Approach

1. Apply **Option 3** (pipeline slave reads) — clean RTL fix, no third-party IP changes.
2. If rand_jump still stalls in Verilator, also apply **Option 1** (FallThrough).
3. If still failing, use **Option 2** (NO_LATENCY) for Verilator simulation builds only.

For VCS regression (once license is restored), the test is expected to pass as-is since
VCS is not affected by the UNOPTFLAT evaluation issue.
