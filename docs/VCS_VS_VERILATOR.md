# VCS vs Verilator on Concordia-2 (measured 2026-09-24)

Question: would VCS make a full-OS (Alpine/Linux) boot simulation practical?
Answer: **No.** VCS and Verilator are within ~12% of each other; neither closes
the ~200x gap to the FPGA board. VCS's value here is a *capability*, not speed.

## Flow (works out of the box, no porting needed)

    vcs -full64 -sverilog -timescale=1ps/100fs -f filelist_lsu.f -top tb_mig_top -o simv
    ./simv +act_bin=<flat.bin> +sim_timeout=<cycles>

VCS X-2025.06 at /mnt/storage/synopsys/vcs/X-2025.06. filelist_lsu.f (queueless
LSU) compiles and elaborates with **zero errors**.

## Throughput -- identical workload, identical budget

Workload: xv6_uartpoll.bin flat @0x80000000 via +act_bin, +sim_timeout=2000000
(20 ms sim time on both). Same machine, same day.

| simulator | wall | sim rate |
|---|---|---|
| Verilator 5.028 | 33.3 s | 603.8 us/s |
| VCS X-2025.06   | 37 s   | ~540 us/s (9.99 s CPU excl. preload) |

Verilator is ~1.12x faster on wall clock. Effectively a tie.

Alpine boot ETA is therefore ~3.6 days under EITHER simulator, vs ~25 min on
the board. Confirms the 605 us/s figure measured earlier.

### Measurement traps hit on the way (both invalidated round 1)
1. `+boot_image_dir` without `STATE_RESTORE` -> the a0/a1 force at
   tb_mig_top.sv:1817-1818 is compiled out, OpenSBI gets garbage hartid/DTB-PA,
   and the run is a degenerate early-trap spin. Low activity flatters an
   event-driven simulator -- the ratio can invert.
2. VCS "CPU Time" excludes the ~20 MB `$readmem` image preload; Verilator's
   walltime includes it. Round 1 measured **file I/O**, not simulation
   (46.5 s for 200k cycles vs 9.99 s for 2M cycles).
   Compare wall clock, and keep the preloaded image the same size.

Caveat: `rom.mem` is absent, so the boot ROM reads X under VCS / 0 under
Verilator. These runs measure design activity, not a booting xv6.

## What VCS actually unlocks

**STATE_RESTORE checkpoint/restore only works under VCS.** The restore engine
forces unpacked regfile elements (`reg_file[10]`, `[11]`, ...), which Verilator
cannot codegen -- tb_mig_top.sv:1801-1805 says so explicitly:
"Force on unpacked-array elements is a Verilator codegen limitation ... keep
VCS for boot work."

Plusargs available only on that path: `restore_pc`, `restore_regs`,
`restore_csrs`, `restore_mem`, `restore_trace`, `ckpt_arm_cycle`,
`ckpt_trig_pc`, `ckpt_win`, `ckpt_memdump`, `ckpt_vcd`.

This is the route to the open instruction-access-fault bug: capture state over
JTAG on the board near the fault, restore into VCS, simulate the last few
thousand cycles -- instead of 190 s of boot at 600 us/s.

Second VCS benefit: **4-state X-propagation**. Verilator's 2-state model cannot
see uninitialized-state bugs at all. Both defects found in the queueless LSU
were validity-window bugs, so this is a real complementary signal.

## Incidental cross-check of lsu_ql.sv

VCS (4-state, event-driven) and Verilator (2-state, cycle-based) ended at
**bit-identical** architectural state (x28=0x80041428, x30=0x80014604) with
`LSU_STALE_ASSERT = 0` on both -- independent evidence the queueless LSU has no
X-sensitivity or race that the Verilator runs were masking.
