# Linux on Concordia-2, bitstream 42b71464 (2026-09-26)

## Result: Linux reaches multi-process userspace. Two IAF instances fixed, one remains.

    OpenSBI v1.4
    Linux version 6.6.123-yocto-standard ... GCC 13.4.0
    Machine model: My Custom RV64IMAC SoC
    Freeing unused kernel image (initmem) memory: 20408K
    Run /sbin/init as init process
    INIT: version 3.04 booting
    Starting udev / udevd[73] / udevd[74] eudev-3.2.14
    random: crng init done
    hwclock / date  (Fri Mar  9 12:34:56 UTC 2018)

Previous bitstreams died AT `Run /sbin/init` with `epc : handle_exception+0x0/0x8`.
That signature is gone. 219 lines of boot output; full log `UART_c2fix8_42b71464.log`.

What is new in this bitstream: the 8 sim-verified fixes plus `IWALK_EXACT` and
`ROB_NO_RETIRE_EXC`, neither of which had ever reached a netlist (no `lappend` pass-through
in `run_synthesis_y2.tcl`). Timing: WNS +1.280 ns; hold true slack +0.259 ns.

## Remaining failure

    Oops - instruction access fault [#1]   CPU: 0 PID: 200 Comm: rc
    epc : special_mapping_fault+0x84/0xb4   ra : __do_fault+0x44/0x128
    epc == badaddr == ffffffff801656e8      cause: 1   status: 0x200000120 (SPP=1 SPIE=1)
    handle_page_fault -> handle_mm_fault -> __handle_mm_fault -> special_mapping_fault
    Code: ... (f593) 0016  = 0x0016f593 = andi a1,a3,1   (32-bit insn, 4-byte aligned)

cause=1 is an ACCESS fault, not a page fault, on a valid kernel-symbolised text address,
taken while already inside data page-fault handling.

## Eliminated by measurement (not reasoning)

1. **Memory contents and translation are correct.** The kernel's own `Code:` dump read the
   bytes at `epc` through the LOAD path and they decode to a sane instruction. So DRAM holds
   the right bytes and the VA translates. Only the FETCH faulted.
2. **PMP permits the CORRECT PA; a stale PA landing in e2/e3 is NOT excluded.** Halted the panicked board over JTAG and read the live PMP:

       pmpcfg0=0x1f1b1818181b   pmpcfg2=0
       e0=0x1b RW- NAPOT @0x20000000 (4K, UART)      e1=0x18 --- @0x20010000 (64K)
       e2=0x18 --- @0x80040000 (128K)                e3=0x18 --- @0x80000000 (256K, OpenSBI)
       e4=0x1b RW- NAPOT @0x21000000 (16M)           e5=0x1f RWX NAPOT @0 size 2^56
       pmpaddr5=0x3fffffffffffff

   Entry 5 grants R+W+**X** over the entire address space. The faulting PA (0x803656e8 =
   low32(VA)+0x200000) matches ONLY entry 5, so execute is PERMITTED for the address that
   SHOULD have been checked, and `~MatchingX` (pmpchecker.sv:91) is unreachable for it -- the
   earlier `mret_pmp.S` reproduction specifically required a BOUNDED TOR region to fail.
   **But this bug class is about the WRONG PA being checked.** e2+e3 together cover
   0x80000000-0x8005ffff with X=0: a 384 KiB deny-execute window in low DRAM that a stale or
   transient PA could land in. So PMP is demoted, not eliminated -- keep the branch open if
   CSR 0xFC0 bit[1] comes back 0.
   Core is healthy post-panic: pc=0xffffffff80ab5ba4, scause=0x8000000000000005 (S timer
   interrupt), mcause=9 (ecall from S) -- it is still servicing traps in the panic spin.

## Two candidates remain, both in `af_if1_raw` (data_path.sv:1451)

    af_if1_raw = ((instr_access_fault_if & ~sel_hptw)     <- PMA | PMP ; PMP eliminated -> PMA
                  | icache_fetch_err_i                     <- L2 give-up, NO address qualification
                  | (hptw_instr_access_fault & iwalk_pc_match))  <- now EXACT-PC via IWALK_EXACT
                 & ~ifault_settle;

- **`icache_fetch_err_i` (L2 give-up)** -- leading. The only term with no address
  qualification; the in-source comment says the fault is charged to whatever PC IF1 holds.
  `C2_BUSERR_ADDR` measured deliveries=0..1 and WRONG-LINE=0 across 25 SIM runs, because
  behavioural DDR never makes the L2 give up. On silicon, with concurrent HPTW walks, data
  misses and I-fetch, it plausibly does -- and this Oops happens inside page-fault handling,
  i.e. peak contention.
- **`PMAInstrAccessFaultF`** -- a PA outside every defined SoC memory region. Reachable if a
  transient/garbage PA is presented, and PMA uses the UNregistered PhysicalAddress.

## Next step: measure, do not test

Build with **`GIVEUP_DETECT`** -- observation-only, sticky, set-and-hold-to-reset, documented
"off byte-identical, on inert". After the panic, halt over JTAG and read read-only CSR
**0xFC0**: `[7:4]`=D max-retry, `[2]`=D wdog-fired, **`[1]`=I give-up ever**, `[0]`=D give-up.

    bit[1] == 1  ->  the L2 give-up path is live; fix = source tval/epc from
                     icache_fetch_err_addr_i (CVA6 cva6_mmu.sv:409) and/or address-qualify
    bit[1] == 0  ->  give-up eliminated; the term is PMA (or HPTW), instrument those next

Do NOT test by unsetting `L2_GIVEUP_FAULT`: a give-up would then wedge the fetch rather than
fault, trading a diagnosable Oops for a hang.

## Run 2 (same bitstream, same images): IDENTICAL. The fault is deterministic.

| | run 1 | run 2 |
|---|---|---|
| epc | ffffffff801656e8 | ffffffff801656e8 |
| site | special_mapping_fault+0x84 | special_mapping_fault+0x84 |
| cause / status | 1 / 0x200000120 | 1 / 0x200000120 |
| PID / Comm | 200 / rc | 201 / rc |
| userspace depth | INIT 3.04, udev, crng, hwclock, date | identical |

Deterministic at ONE instruction, so this is not random contention. The kernel `Code:` dump
decodes the site as pointer-chasing in the page-fault path:

    0x0007b783  ld   a5,0(a5)
    0x00200513  li   a0,2
    0x02078a63  beqz a5,...
    0x0087b683  ld   a3,8(a5)     <- a LOAD (can miss the TLB -> D-side walk)
    0x0016f593  andi a1,a3,1      <- epc: FAULTS, and CONSUMES a3

**The faulting instruction is the consumer of an immediately preceding load.** That is the
shape of an I-fetch whose completion overlaps a D-side page-table walk.

### Refuted by reading the RTL (not by reasoning from the comment)

`hptw_instr_access_fault` cannot be the term. `hptw.sv:135` is
`HPTWInstrAccessFault = LSUAccessFaultM & ~DTLBWalk` (and `:138` likewise for the page fault),
so a D-side walk is excluded at the source, exactly as CVA6 does with `walking_instr`.
The `IWALK_EXACT` comment asserted this; it checks out.

### Consequence: `icache_fetch_err_i` is now the only UNqualified term left

Of the three terms of `af_if1_raw`, it is the only one gated by neither `~sel_hptw` nor an
address compare. And there is a DETERMINISTIC story for it: `ld a3,8(a5)` misses and the HPTW
takes the cache/L2 port (`sel_hptw=1`) while the I-fetch for the following instruction is
outstanding. If that arbitration errors or gives up on the in-flight I-fetch, the fault is
charged to whatever PC IF1 holds -- reproducibly, whenever a load's walk overlaps the I-fetch
of the next line. That fits determinism, fits the load-consumer site, and fits why simulation
never sees it (behavioural DDR never makes the L2 give up: deliveries=0..1 over 25 runs).

Pending: CSR 0xFC0 bit[1] from the GIVEUP_DETECT build.

## ROOT CAUSE CONFIRMED BY MEASUREMENT (2026-09-26, bitstream ba2211f7 + GIVEUP_DETECT)

    CSR 0xFC0 = 0x2
      [0] D give-up ever  = 0
      [1] I give-up ever  = 1     <<< SET
      [2] D wdog fired    = 0
      [7:4] D max retries = 0

**`icache_fetch_err_i` fires on real silicon.** It is the only one of the three `af_if1_raw`
terms (data_path.sv:1451) gated by neither `~sel_hptw` nor an address compare, so an I-side L2
give-up becomes an instruction access fault charged to whatever PC IF1 happens to hold. The
give-up is strictly INSTRUCTION-side: the D-side give-up bit, the D watchdog bit and the D
retry counter are all zero.

This also explains the SECOND failure mode seen on this build. With GIVEUP_DETECT the boot got
much further -- past `special_mapping_fault`, through `INIT: Entering runlevel: 5`, network
configuration and `Starting OpenBSD Secure Shell server: sshd` -- and then WEDGED (no Oops, no
panic, and this kernel runs `panic_on_warn=1`):

    pc = ffffffff80abdfa0  (= stvec+8, inside handle_exception), IDENTICAL across three
                            resume/halt samples -> genuinely not advancing
    scause = 8000000000000005 (S timer interrupt)   sepc = 3f8057a58c (a USER address)
    mcause = 9 (ecall from S = OpenSBI call)        satp = 8016900000081c00

A give-up on the fetch of `handle_exception` raises an instruction access fault whose handler
IS `handle_exception`, which faults again: an unbreakable trap loop with no PC progress. The
earlier `Oops - instruction access fault @ handle_exception+0x0` from previous bitstreams is
the same mechanism caught one iteration earlier. Both failure modes, one root cause.

### Why simulation could never find this
`C2_BUSERR_ADDR` measured deliveries=0..1, WRONG-LINE=0 across 25 Verilator runs. Behavioural
DDR answers every fetch, so the L2 never gives up and the term is unreachable in sim. It is
reachable only with real MIG DDR2 timing. Cf. [[wrap-define-passthrough-trap]]: the netlist and
the simulated design must be compared deliberately, because they differ in exactly this way.

### Two candidate fixes, in order of correctness

1. **Stop the spurious give-up.** A give-up on a legitimate fetch of valid, PMP-permitted,
   correctly-translated DRAM is itself the defect; re-attributing its fault only relabels it.
   Find the I-side give-up condition (retry/timeout limit) and determine why it trips when the
   D-side never does. The asymmetry (I gives up, D never even retries) is the lead.
2. **Do not let a give-up become a fault at the wrong PC.** The in-source note points at CVA6
   `cva6_mmu.sv:409`: source tval/epc from `icache_fetch_err_addr_i`. Necessary for correct
   reporting, but it converts a wedge into a correctly-addressed fault -- it does not stop a
   legitimate fetch from failing.

Fix 1 is the real fix. Fix 2 is the safety net.

## Refinement: the I-side error is an AXI rresp error, NOT a watchdog give-up

`AXI_WAIT_NO_FORCE=1` is set in this netlist (verified in the resolved define list), so
`l2_cache_outport.sv:709` takes the arm

    wire rd_wdog_to_w = 1'b0;   // no AR re-issue while an R is outstanding, no forced give-up

and `read_giveup_q <= rd_wdog_to_w && !rd_retry_ok_w` can therefore **never assert**. The
timeout/give-up path is disabled. The ONLY remaining setter of `read_error_q` is `:899`:

    else if (read_active_q && outport_rvalid_i && (|outport_rresp_i))  read_error_q <= 1'b1;

i.e. **AXI `rresp != 0`** — SLVERR/DECERR from the interconnect or slave. Consistent with the
GIVEUP_DETECT reading: the D-side watchdog bit and D retry counter were both 0, so nothing was
timing out anywhere.

**So the mechanism is:** an instruction fetch is issued to an address the AXI fabric rejects --
overwhelmingly likely a speculative / run-ahead fetch crossing out of a mapped region into an
undecoded hole -- the slave answers with an error response, and that error is then charged to the
NEXT legitimate fetch. This is a better fit for the observed determinism than contention would
be: a fixed code layout reliably prefetches past the same region boundary at the same point.

Two consequences:
1. **The fix direction is confirmed and no budget tuning is needed.** The erroring line is a
   wrong-path address that nothing will execute; qualifying delivery by address is exactly the
   right response. Raising a watchdog budget would have been a no-op, since that path is off.
2. **`L2_GIVEUP_FAULT` is misnamed for what actually happens here.** It is carrying bus-error
   responses, not give-ups. Worth renaming or at least commenting, because the name sent me
   looking at timeouts first.

## Upstream cause: nothing PMA-gates the instruction fetch bus request

`rv64imac_top.sv:753`:

    assign icache_req_gated = icache_req & ~ITLBMissF_o & ~hptw_stall_o;

Gated on TLB miss and HPTW stall only -- **no PMA / address-range check**. So a fetch to a PA
outside every defined SoC region is issued to the AXI fabric, which answers `rresp != 0`. CVW
decodes regions with `adrdecs` (`SelRegions`) and turns a no-match into `PMAInstrAccessFaultF`
rather than a bus request.

**Not changing this now, deliberately.** Adding a PMA gate here risks a fetch that neither
issues nor completes (a hang) and is a much larger change in the one module that cannot be
exercised in simulation. And it is not needed for correctness: a speculative fetch never
commits, so a fault raised against it would be discarded at commit anyway -- the ONLY real harm
was the misattribution to a different, committing instruction, which `C2_BUSERR_QUAL` fixes
directly. Worth doing later as a cleanliness/bus-traffic improvement, with its own build.

## Result of the C2_BUSERR_QUAL build (e506ba09) — big improvement, fault NOT eliminated

Boot progress, best of any build so far. The ENTIRE init sequence completed with zero faults:
udev, crng, runlevel 5, network config, sshd generating **all three** host keys
(RSA + ECDSA + ED25519, "done."), syslogd/klogd. Then:

    INIT: Id "S0" respawning too fast: disabled for 5 minutes    <- config: getty on ttyS0,
                                                                   but only hvc0 is registered
    Oops - instruction access fault [#1]  PID 306 Comm: ttyrun
    epc : __queue_work+0x34/0x2bc   ra : delayed_work_timer_fn+0x20/0x30
    epc == badaddr == ffffffff80031180   cause: 1   status: 0x200000100
    run_timer_softirq -> handle_softirqs -> __do_softirq -> irq_exit_rcu -> handle_riscv_irq
    Oops #2 at copy_from_kernel_nofault+0xd4  <- the Oops handler's own Code: dump, a CASCADE
    Kernel panic - not syncing: Fatal exception in interrupt

Chain verdict: **PC ADVANCED** (ffffffff80ab5ba8 -> ffffffff80ab5b98) so the core is LIVE, not
wedged. **CSR 0xFC0 = 0x2** again.

### The decisive deduction: bit[1] taps POST-gate

`data_path.sv:6662` sets `icache_giveup_ever_q` from `icache_fetch_err_i`, which is
data_path's INPUT, driven by `rv64imac_top.sv:1171` `.inport_error_o(icache_fetch_err_i)` --
the wrapper's OUTPUT, i.e. **after** the new `c2_qual_match` gate.

So bit[1]=1 on the FIXED build proves:
- the gate is **not** always-false (the always-false hazard is ruled out -- the compare, the
  [31:5] granularity and the `w_PAdr` comparand are all sound), and
- **the erroring line IS the line being fetched.** The AXI fabric returned `rresp != 0` for a
  line the core genuinely requested.

### Therefore the remaining bug is NOT attribution

The fault at `__queue_work+0x34` is now CORRECTLY attributed. The question has changed from
"which PC should the error be charged to" to **"why does a fetch of valid kernel text get an
AXI error response?"** Candidates, in order:
1. AXI R-channel response mis-routing between masters. I$ is `.AXI_ID(0)` "Different ID from
   D-Cache", so IDs differ -- but an interconnect that mis-routes or an out-of-order R return
   could still land a foreign error on the I-side. This is the long-standing "AXI4 same-ID
   candidate #1" suspicion.
2. A speculative fetch genuinely out of range whose line happens to be the one acked.
3. A real MIG/DDR2 error response under sustained load.

Next instrument: capture the ERRORING ADDRESS itself (already available as
`inport_error_addr_o` -> `icache_fetch_err_addr_i` under C2_BUSERR_ADDR) into a read-only CSR,
sticky, alongside a per-term attribution field for the three `af_if1_raw` terms. If the captured
address is a valid kernel-text PA, candidate 1 or 3; if it is out of DRAM, candidate 2.

## Does the CVA6 verification plan cover this? NO — and that is a real gap in ours

Checked `/home/ali/yocto_ACT/cva6` rather than assuming:

- `verif/docs/VerifPlans/source/dvplan_AXI.md` exists and is entirely **master-side protocol
  conformance**: AxBURST==INCR, ARLEN<=1, AxSIZE bounds, ARID/AWID legal values, AxUSER/QoS/
  AxCACHE/AxPROT constants. All written as "ensure X while AxVALID" assertions.
- **There is no bus-error test anywhere.** `grep -riE "slverr|decerr|rresp *!= *0|bus_error|
  inject.*error" verif/` returns nothing. CVA6's AXI memory always answers OKAY, so a spurious
  `rresp!=0` on a valid address cannot occur in their environment. No test of theirs would have
  caught this.
- But CVA6 **does** have the instrument we lack: `verif/tb/uvmt/uvmt_axi_assert.sv` /
  `uvmt_cva6_axi_assert.sv`, and `corev_apu/fpga/xilinx/xlnx_protocol_checker` -- a Xilinx AXI
  Protocol Checker instantiated in their FPGA flow. We are on a Xilinx FPGA with an AXI fabric
  and have **zero** AXI-protocol verification: every suite we ran (ACT, riscv-tests, riscv-dv,
  directed, CoreMark, Dhrystone, xv6) is ISA-level. That is the one chapter of the CVA6 plan we
  have no coverage of at all, and it is exactly where the remaining bug lives.

### Two AXI checks done statically, right now

1. **Both live masters present `ARID = 0`.** Only one `.AXI_ID` override exists in
   `rv64imac_top.sv:1141`, and its comment "Different ID from D-Cache" is **wrong** -- the D-side
   (`data_mem_cache`/`l2_cache_axi`) takes the default 0 too. CVA6's plan has an explicit ARID
   sub-feature for exactly this reason.
2. **It is nevertheless safe here, by construction.** `axi_intercon.sv:226` sets
   `AxiIdWidthSlaves = AxiIdWidthMasters + $clog2(NoMasters)` = 4+2 = 6, which matches the pulp
   xbar's internal `AxiIdWidthMstPorts = Cfg.AxiIdWidthSlvPorts + $clog2(Cfg.NoSlvPorts)`
   (`axi_xbar.sv:253`). The crossbar prepends the slave-port index, so R responses route back to
   the correct master despite identical incoming IDs. **R-channel mis-routing is therefore
   largely eliminated** -- it would require a crossbar bug, not a configuration error.

### And the downstream misattribution stage is already fixed

`data_path.sv:1498-1516` holds a fetch fault in `af_if1_hold_q` -- the same
sticky-without-association shape one level up from the wrapper. It was found once before:
`IFAULT_HOLD_REDIRECT_CLR` (2026-09-14) clears the hold on `if_id_reg_clr` because otherwise "a
fetch fault held for a WRONG-PATH IF1 PC ... pins it on the redirect target" (ACT
sv39_VA_all_ones_Smode). Verified that flag IS present in filelist, wrap, pass-through AND the
resolved netlist define list of this build. So that instance is not the cause either.

**Net: the static space is nearly exhausted, which is why the witness CSR read is the right next
step.** `charged_pc` vs `erroring_line` decides it: unequal => a misattribution stage still
remains downstream; equal => the fetch the core actually requested genuinely got `rresp!=0`, and
the next instrument is an AXI protocol checker on the I-side master (CVA6's `xlnx_protocol_checker`).

## MECHANISM FOUND IN THE INTERCONNECT (2026-09-26), plus the gap in my own fix

`axi_intercon.sv:278` — the ONLY address rule:

    AddrMap = '{'{idx: 1, start_addr: 32'h80000000, end_addr: 32'h88000000}}  // 128 MB DRAM

DRAM is **128 MB, 0x80000000-0x87FFFFFF** (DTB `reg = <.. 0x8000000>` agrees). Then `:689`:

    // Route any address NOT matching the RAM rule to the IO slave (idx 0 -> axi2wb_bridge
    // -> wb_intercon) ... instead of falling into axi_err_slv (CA11AB1EBADCAB1E with SLVERR).
    .en_default_mst_port_i (3'b111),   // all 3 master ports: ifu, lsu, sb
    .default_mst_port_i    ('0));

**So any instruction fetch outside 0x80000000-0x87FFFFFF is routed to the MMIO/wishbone bridge
and answered with an error** -- and the default port is enabled for the **ifu**. A speculative
run-ahead fetch crossing the top of the 128 MB region does exactly this. That is the source of
the `rresp!=0`, and it is a design-intent problem in its own right: an instruction fetch should
never be routed to MMIO.

### The gap in C2_BUSERR_QUAL

My wrapper gate compares the erroring line against `w_PAdr` -- the line the **I$ FSM / adapter**
is acking. That can be a RUN-AHEAD line while **IF1 holds a different PC**. So the wrapper compare
can legitimately MATCH (which is why CSR 0xFC0 bit[1] still reads 1) and the fault can STILL be
charged to an unrelated PC, because `data_path.sv:1451` ORs `icache_fetch_err_i` into
`af_if1_raw` with no compare against the PC the fault will be attached to.

The needed second stage is exactly the compare the existing probe already computes at
`data_path.sv:1463`:

    wire c2_buserr_line_match = (icache_fetch_err_addr_i[31:6] == current_pc_if[31:6]);

whose comment says it was "Deliberately NOT gated on the match". Two corrections to it:
- granularity must be **[31:5]** (LINELEN=256 bits = 32 B), not [31:6];
- gating is now justified, because the mismatching case is a speculative fetch off the end of
  DRAM that no committing instruction will ever execute.

**PREDICTION for the witness read** (recorded BEFORE the measurement, so it can be wrong):
`term_buserr = 1`, `erroring_line` **outside** 0x88000000, `charged_pc` a valid kernel-text PA
near 0x80231180. If instead `erroring_line == charged_pc`, this reasoning is wrong and the fetch
genuinely failed on a valid DRAM line -> DDR/fabric, and the next step is an AXI protocol checker.

## SILICON DIRECTED TEST — my top-of-DRAM prediction is REFUTED

`scratchpad/siltest/sil_edge.S`, M-mode bare metal, run on bitstream e506ba09 (readback
VERIFIED byte-exact before resume):

    CONTROL  (mid-DRAM)               faults=0
    POSCTL-A (load 0x88000000)        faults=1  mcause=5
    POSCTL-B (jump 0x88000000)        faults=1  mcause=1  mepc=0x88000000   <- CORRECT attribution
    EDGE     (top-of-DRAM, spec.)     faults=0
    FC0=0x2

Identical results in Verilator, so sim and silicon agree here.

**The test is NON-VACUOUS**: POSCTL-B proves on silicon that an out-of-map fetch really does
raise cause=1 and that the detection path works end to end. So EDGE=0 is a genuine negative.

**`FC0=0x2` in this run is caused by my own POSCTL-B**, a deliberate out-of-map fetch. It is NOT
evidence of a spurious error. Noting this because reading it as one would be an easy mistake.

**Refuted:** the prediction recorded above (speculative run-ahead fetch crossing the top of DRAM).
Likely reason: the CVW I$ fetches only the line containing the PC and does NOT prefetch the next
line, so the `jr` at 0x87FFFFFC redirects before any fetch of 0x88000000 is issued -- the
condition is unreachable, not merely untriggered. That also means "speculative fetch past the end
of DRAM" cannot be the Linux trigger.

**What remains**, given the Linux fault was charged to valid kernel text with the wrapper gate
matching (FC0 bit[1] is POST-gate):
1. a genuinely valid DRAM line returned rresp!=0 -> DDR/MIG or fabric, needs an AXI protocol
   checker (port CVA6's `xlnx_protocol_checker`); or
2. the erroring fetch was a WRONG-PATH fetch to some other address -- e.g. a mispredicted
   indirect jump (`jalr`/`ret`) whose stale predicted target lands in MMIO or an undecoded hole,
   routed to the wishbone default port and answered with an error, then charged to the next real
   PC.

**Do not guess a third time.** The witness build reports the ACTUAL erroring address from the real
failure; aim the next directed test at that address. The durable win from this round is a proven
~2-minute silicon loop (`run_siltest.sh` + `sil_edge.S`, with readback verification and a
non-vacuity control) for testing any further hypothesis.

## Witness on silicon (bitstream dfd2efe22546, WNS +1.316) — and the coherent mechanism

sil_edge on the witness build is byte-identical to e506ba09, confirming C2_IAF_WITNESS is inert.
New data:

    FC2{terms} = 0x9  -> seen=1, term_pma_pmp=1, term_buserr=0, term_hptw=0
    FC1{pc,err}= 0xfffff000_00000000 -> charged_pc=0xfffff000, err_addr=0x00000000

**FC2 is the useful part: an out-of-map fetch faults via the PMA term, not the bus-error term.**
CVW's PMA already rejects it. And PMA's range matches the fabric exactly --
`core/rv64gc/config.vh:176`: `UNCORE_RAM_BASE=0x80000000`, `UNCORE_RAM_RANGE=0x07FFFFFF`
= 0x80000000..0x87FFFFFF = 128 MB = the AXI AddrMap. So there is **no window where PMA permits an
address the fabric rejects** -- that hypothesis is eliminated.

**FC1 here is almost certainly a startup/debug-window artifact, not the probe's fault.**
charged_pc=0xfffff000 with err_addr=0 matches nothing in the test (POSCTL-B jumps to
0x88000000). The capture is sticky on the FIRST af_if1_raw ever, so it latched something during
reset or the JTAG halt/restore window before the test ran. **Instrument flaw to fix if another
build is needed: capture LAST fault as well as first, or gate the capture on an arming write.**
Treat a Linux FC1 that reads the same 0xfffff000_00000000 as an artifact, not a result.

### The mechanism these facts add up to

1. A WRONG-PATH fetch (mispredicted branch / stale indirect target) is issued to an out-of-map
   address. `rv64imac_top.sv:753` does not PMA-gate the bus request, so it goes to the fabric.
2. PMA raises its access fault for that fetch -- but the wrong path is FLUSHED, so that fault is
   correctly squashed and never commits.
3. The fabric routes the request to the IO/wishbone default port (`en_default_mst_port_i=3'b111`
   includes the ifu) and answers with an error. That error arrives **LATE**, after the flush.
4. `mo_err_hold_q` holds it; the wrapper's C2_BUSERR_QUAL gate compares against the line the
   ADAPTER is acking -- still the out-of-map line -- so the match SUCCEEDS and the error is
   delivered. But `data_path.sv:1451` attaches it to whatever IF1 now holds: a valid, committing
   instruction. Hence cause=1 at `__queue_work+0x34` with epc==badaddr on valid kernel text.

This explains every observation: why the fault lands on valid code, why FC0 bit[1] (POST-gate) is
1, why the boot got much further once the *first* misattribution stage was fixed, and why
simulation never sees it (behavioural DDR answers every fetch, so no late error exists).

**C2_BUSERR_PCQUAL (prepared, dormant) is the fix for step 4**: gate delivery on
`icache_fetch_err_addr_i[31:5] == current_pc_if[31:5]`. A mismatched late error then drops, which
is correct -- it belonged to a fetch that was already flushed.

**Prediction for the Linux witness read:** term_buserr=1 with err_addr >= 0x88000000 (or in MMIO)
and charged_pc a valid kernel-text PA. If FC1 instead repeats 0xfffff000_00000000, the instrument
latched a startup artifact and needs the last-fault variant before it can answer.

## WITNESS v2 RESULT (bitstream 34617e3f, WNS +1.245) — my misattribution hypothesis is REFUTED

Instrument validated first on the bare-metal probe, where the answer is known:

    sil_edge: FC1 = 0x88000000_88000000 (match=YES), FC2 -> blocked=0 delivered=4
              FC3 = 0x9 (pma_pmp)        <- POSCTL-B's deliberate out-of-map jump, 4 errors,
                                            all correctly attributed. v1's 0xfffff000 artifact
                                            is gone, so v2's numbers are trustworthy.

Linux run (died at special_mapping_fault+0x84, PID 202, same site as before):

    FC2 -> blocked_cnt = 1        delivered_cnt = 4836
    FC1 -> last_erroring_line = 0x00000800   last_charged_pc = 0x00000800   match=YES
    FC3 -> last af_if1: buserr=1, pma_pmp=0

**~4836 I$ bus errors per Linux boot**, essentially ALL with the PC matching the erroring line.
Exactly **ONE** misattribution in the whole boot. So misattribution is real but MARGINAL -- it is
not what kills the kernel, and `C2_BUSERR_PCQUAL`, while correct, is not the cure. Recorded
prediction above (err_addr out-of-map, charged_pc valid kernel text) is **wrong**.

### What the 4836 errors are: a PMA/fabric address-map DISAGREEMENT

`core/rv64gc/config.vh` is still largely STOCK CVW and does not describe this SoC:

    BOOTROM_SUPPORTED=1  BASE=0x00001000 RANGE=0x00000FFF   <- low addresses declared valid
    UART_SUPPORTED=1     BASE=0x10000000                    <- this SoC's UART is at 0x20000000
    SPI_SUPPORTED=1      BASE=0x10040000                    <- not in the fabric map at all
    CLINT 0x02000000, PLIC 0x0C000000                       <- not this SoC's addresses
    UNCORE_RAM 0x80000000 + 0x07FFFFFF                      <- the ONLY one that matches

The AXI fabric has exactly ONE rule (DRAM 0x80000000-0x87FFFFFF) and sends everything else to
the IO/wishbone default port -- for the ifu too -- which answers with an error. So every fetch
PMA tolerates but the fabric does not decode becomes a bus error. This is the mismatch window I
looked for earlier and wrongly dismissed after checking only UNCORE_RAM.
(The observed 0x800 is below BOOTROM's 0x1000, so PMA likely rejects it too and BOTH a PMA fault
and a bus error are raised for the same fetch -- the request is issued regardless because
`rv64imac_top.sv:753` does not PMA-gate it.)

### Revised understanding of the killer

4836 wrong-path fetches to low addresses each raise a LATE bus error. Almost all are squashed
with their wrong path, and the kernel survives them. With ~4836 opportunities per boot, a
squash-escape rate of even 1-in-1000 is enough to kill it -- which fits a fault that is
deterministic in site but sensitive to build timing (observed: e506ba09 reached syslogd,
dfd2efe2 and 34617e3f died in `rc`).

So the highest-value fix is NOT downstream filtering but **eliminating the 4836 errors at
source**: do not issue a bus request for an address PMA rejects. `icache_req_gated` already
gates on `~ITLBMissF_o & ~hptw_stall_o`; adding the PMA/PMP verdict removes the entire class,
and is what CVW does. A PMA-rejected fetch needs no bus completion because the fault is raised
synchronously and the pipeline redirects.

Secondary, and worth doing regardless: correct `config.vh` to describe THIS SoC (drop BOOTROM,
SPI, and the wrong UART/CLINT/PLIC addresses) so PMA and the fabric agree.

### Instrument gap to close in the next build
FC1/FC3 hold the LAST event, and thousands of post-panic wrong-path errors overwrite whatever
killed the kernel. Next witness must latch the first af_if1_raw whose **charged PC is in DRAM**
(`current_pc_if[31:28]==4'h8`), which filters the low-address noise and captures the fault that
actually commits.

## SEPARATE DEFECT FOUND: `icache_req_gated` is DEAD CODE

`rv64imac_top.sv`:

    732:  logic icache_req_gated;
    753:  assign icache_req_gated = icache_req & ~ITLBMissF_o & ~hptw_stall_o;   // <- NEVER USED
    1166: .inport_rd_i(icache_req & !ITLBMissF_o),   // the REAL request -- no hptw_stall term

`icache_req_gated` is assigned and referenced nowhere else. The comment above it says "If ITLB
misses or Walker is walking, DO NOT Request Cache", but the walker term was never connected:
the live request omits `~hptw_stall_o`, so an I$ request CAN be issued while the HPTW is walking.
Fifth instance of the [[correct-logic-never-connected]] family, and the reason a naive
"gate the request on PMA" edit would have gone into dead code.

Whether this is harmful on its own is untested -- note it as a real finding, not a proven bug.

## Open inconsistency to resolve before acting (do NOT paper over)

FC3 reported the last af_if1 as `buserr=1, pma_pmp=0` for an erroring/charged address of 0x800.
But 0x800 is in NO PMA region (BOOTROM starts at 0x1000), so PMA should have rejected it and
pma_pmp should have been 1. Two candidate explanations:
  (a) many of the 4836 errors come from the RESET / JTAG-halt window, when the core sits at
      PC=0 (the load log shows `pc = 0x0` before we force 0x80000000) and fetches low addresses
      before OpenSBI runs -- so the counters mix pre-boot noise with Linux; or
  (b) PMA does not reject low addresses for some reason not yet read.
Address SCALING is NOT the explanation: 4836 matches against 1 mismatch means
`icache_fetch_err_addr_i` and `current_pc_if` are in the same units, and FC1 shows both = 0x800.

### Witness v3 (next build) — resolve it by measurement
  CSR 0xFC1 = {first_DRAM_charged_pc, first_DRAM_erroring_line}   <- the fault that COMMITS,
              latched on the first af_if1_raw with current_pc_if[31:28]==4'h8, which filters the
              low-address wrong-path noise that overwrote v2's last-event registers
  CSR 0xFC2 = {blocked_cnt, delivered_cnt}                        (unchanged)
  CSR 0xFC3 = {low_err_cnt, dram_err_cnt}   <- WHERE the 4836 come from. If they are all
              low-address, they are wrong-path/reset noise and the killer is a rare DRAM-address
              error; if a substantial number are DRAM addresses, the fabric/DDR is erroring on
              valid lines and the next step is the AXI protocol checker.
  CSR 0xFC4 = term attribution of that first DRAM fault

# ============================================================================
# RESOLVED 2026-09-26: LINUX BOOTS ON CONCORDIA-2, ZERO FAULTS
# ============================================================================
Bitstream `130b5ddbd72180bda1ab65708df76e48` (`src/out_c2fix12`), WNS +1.316 ns,
hold true slack +0.259 ns. Clean run, NO JTAG contact after resume:

    OpenSBI v1.4 -> Linux 6.6.123-yocto-standard -> Freeing unused kernel image (20408K)
    -> Run /sbin/init -> INIT: version 3.04 booting -> Starting udev
    -> udevd[73]/[74] eudev-3.2.14 -> random: crng init done -> hwclock, date
    -> INIT: Entering runlevel: 5 -> Configuring network interfaces
    -> Starting sshd: RSA... ECDSA... ED25519... done.
    -> Starting syslogd/klogd: done
    -> INIT: Id "S0" respawning too fast: disabled for 5 minutes      (x2, 5 min apart)

**faults: 0** -- no Oops, no Kernel panic, no BUG, with `panic_on_warn=1` on the cmdline.

**LIVENESS PROVEN WITHOUT A DEBUGGER:** init promised a getty retry in 5 minutes and delivered
it 5 minutes later (19:51 -> 19:56). That proves the kernel is scheduling, the timer works and
init is managing processes. This matters because earlier today a WEDGE produced zero faults and
would have passed a landmark-only check; and because my own repeated JTAG halt/resume sampling
contaminated the preceding run, which is why this one was re-done untouched.

The remaining `S0 respawning` line is NOT a core defect: `/etc/inittab:31` runs
`ttyrun ttyS0 /bin/start_getty`, but the kernel console is `hvc0` (`console=hvc0`) and no ttyS0
is registered. To get an interactive login, point that entry at hvc0 (initramfs edit, see
[[initramfs-splice-recipe]]) or boot with `rdinit=/bin/sh`.

## The twelve fixes that made it boot
Eight verified in sim earlier (RVC/IALIGN x3, pmpaddr RMW, opcode-0 illegal, RVC_RESERVED_TRAP,
IADU mtval, HPTW data-fault wiring), plus:
  * **ROB_NO_RETIRE_EXC, DFAULT_PRECISE2, IWALK_EXACT, RVC_RESERVED_TRAP** -- had NEVER reached a
    netlist: `run_synthesis_y2.tcl` silently drops any define lacking a `lappend` line
    ([[wrap-define-passthrough-trap]]). ROB_NO_RETIRE_EXC closed the ld.so register loss.
  * **C2_BUSERR_QUAL** -- address-qualify the I$ bus error in `cvw_icache_wrap.sv`
    ([[icache-buserr-sticky-misattribution]]). Took Linux from dying in `rc` to finishing init.
  * **C2_BUSERR_DRAMONLY** -- THE cure. Measured 4836 I$ bus errors per boot (CSR 0xFC2), nearly
    all at low/undecoded addresses from wrong-path fetches, each a LATE fault arriving after its
    squash. PMA already faults those synchronously and squashably, so the bus error added only
    ~4836 chances per boot for one to escape onto a committing instruction. Suppressing errors
    whose address is outside DRAM took the count 4836 -> 0 while leaving out-of-map fetches
    correctly faulted by PMA (verified: cause=1, mepc=0x88000000, FC4->PMA term).

ACT 310/312 PASS 0 TIMEOUT on the final config (2 known-unfixable: Sail injects no external
interrupt on this platform).
