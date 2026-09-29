# NO_FWD — disable operand forwarding as a bisection for the ld.so corruption

**Status: PLANNED. Execution gated on variant E** (does `l_addr` actually come back
non-page-aligned, i.e. is the corruption in the auipc/forwarding family at all).

## Why this is worth doing even though I have no confirmed mechanism

This is a **bisection, not a fix**. Forwarding is the one subsystem the measurements keep
pointing at without proving:
- 16,157 missed forwards and 3,010/3,001 WB `rob_id`-guard rejections in a single U-mode
  run (FWDPROBE, measured);
- `rst.sv:87` clears an RST entry on a bare 5-bit `rob_id` equality with no generation tag;
- `FWD_GEN_FIX`, which supplies that tag, is enabled in **zero** wraps.

If Linux boots with forwarding disabled -> the defect is in the bypass network, and the
search collapses to a handful of signals. If Linux still fails -> **forwarding is
exonerated outright** and the whole family (including `FWD_GEN_FIX`) is off the table.
Either outcome removes a large part of the search space, which nothing else today has done.

NOTE: `STFWD_AUIPC_SETTLE` is already proven DEAD (auipc_exe_fwd_window = 0 over 6,046
auipc-with-dependent events in U-mode+Sv39). Do not revisit it.

## The change: reuse the ROB read path instead of inventing logic

`forwarding_unit.sv` selects among: 000 regfile, 001 EXE, 010 MEM, 011 WB, 100 ROB.
The ROB path already exists and is already correct-by-stall:

    data_path.sv:1943  rob_read_stall = (forward_rd1_id == 3'b100 && !rob_rs1_ready)
                                      | (forward_rd2_id == 3'b100 && !rob_rs2_ready);

So under `NO_FWD` we route every in-flight dependency to **100 (ROB)** and let
`rob_read_stall` hold the consumer until the value is ready. The machine becomes
stall-on-dependency instead of bypass-forwarding. No new datapath, no new hazard logic.

    `ifdef NO_FWD
        // rs1
        if (!exe_use_rs1_id)                                        forward_rd1_id = 3'b000;
        else if ((reg_write_exe & (rs1_id==rd_exe) & (rd_exe!=0))
              |  (reg_write_mem & (rs1_id==rd_mem) & (rd_mem!=0))
              |  (reg_write_wb  & (rs1_id==rd_wb ) & (rd_wb !=0)))  forward_rd1_id = 3'b100;
        else if (!rst_rs1_valid & (rs1_id != 0))                     forward_rd1_id = 3'b100;
        else                                                        forward_rd1_id = 3'b000;
        // rs2 identical with the rs2 signals
    `else
        ... existing logic unchanged ...
    `endif

Also force the EXE-stage bypasses off (they feed the ALU operand muxes directly):
`forward_rd1_exe`/`forward_rd2_exe`/`forward_rd2_mem` -> 0 under `NO_FWD`.

## Verification order — each gate must pass before the next

1. **Non-vacuity of the flag.** Confirm `NO_FWD` reaches the netlist/sim
   (`grep verilog_define`, and FWDPROBE must show `MISSED_FWD` change and EXE/MEM/WB
   selections drop to 0). A flag that silently guards nothing is the `LDALIGN_LATCH`
   failure mode; check it FIRST.
2. **Verilator smoke:** the 5 auipc tests + `auipc_umode_sim` -> 0 mismatches, markers
   present (x18 = 99). A hang here means `rob_rsX_ready` never asserts for some case.
3. **Full ACT:** must be **243 PASS / 0 FAIL / 2 TIMEOUT**. Any FAIL = the ROB path does
   not cover a case the bypass did; stop and fix before synthesis.
   Expect a large runtime increase (stall on every dependency); raise `+sim_timeout`
   and do NOT read extra TIMEOUTs as regressions without checking the cycle counts.
4. **Synthesis hook** in `run_synthesis_y2.tcl` (mirror the `IMMU_PMP_TLBMISS_Q` hook at
   ~720-735), then a wrap that is `wrap_lsu_pmpfix.tcl` + exactly `set ::NO_FWD 1`.
   One line of delta from the known-Linux-good baseline.
5. **Timing:** removing bypass muxes SHORTENS paths, so WNS should improve on the
   +1.316 ns baseline. If it gets worse, something else changed -- investigate.
6. **Boot Linux >= 5 times.** The failure is ~1-in-N, so a single clean boot proves
   nothing. Count honestly. Do NOT validate on xv6/ACT alone: both pass on out_iaf2,
   which cannot reach the kernel's first printk.

## Expected cost and how to read the result

Performance will drop hard (every RAW dependency becomes a stall). Linux boot may take
several times longer and could trip the L2/HPTW watchdogs
(`L2_OUTPORT_WDOG`, `L2_GIVEUP_FAULT` are set in the baseline wrap) -- if it wedges,
check whether a watchdog fired before concluding anything about the corruption.

| Linux result with NO_FWD | conclusion |
|---|---|
| boots past `_dl_setup_hash`, >=5 runs | defect is IN the forwarding/bypass network |
| still fails at `_dl_setup_hash` | forwarding EXONERATED; drop `FWD_GEN_FIX` too, return to the load at `ed44` |
| wedges / watchdog fires | inconclusive -- fix the stall coverage, re-run |
