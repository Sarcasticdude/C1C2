# Synthesis defines of the Linux-booting bitstream

**Bitstream** `concordia2_linux_130b5ddb.bit` — md5 `130b5ddbd72180bda1ab65708df76e48`
(`src/out_c2fix12`, Vivado 2018.2, `rc=0`, 2026-09-26 17:38).

Verified on this bitstream: Linux 6.6.123 boots to an interactive root login with **zero kernel
faults** (`panic_on_warn=1` armed), both with the shipped non-RVC kernel and a rebuilt
52.5 %-compressed one. ACT 310/312 PASS / 0 TIMEOUT, riscv-tests 109/114 (5 N/A),
riscv-dv 13/13 MATCH, CoreMark 3/3 reference CRCs, Dhrystone 18/18, xv6 to shell.

Timing: WNS **+1.316 ns** setup; hold −0.041 ns reported, which includes 0.30 ns injected
uncertainty, so true slack is **+0.259 ns**.

## Source of this list

Taken from Vivado's own **resolved** `verilog_define` list in `src/out_c2fix12_build.log`, not
from the wrap tcl. That distinction is deliberate and important: the wrap states what was
*requested*, this states what the netlist actually *received*. `run_synthesis_y2.tcl` silently
drops any define lacking an explicit `lappend DEFINES` pass-through, so a wrap can set a flag
that never reaches synthesis — that defect kept four verified fixes out of silicon for months.
Always audit the build log, never the wrap.

Reproduce:

```sh
grep -aoE "verilog_define [A-Za-z_0-9]+(=[0-9A-Za-z']*)?" src/out_c2fix12_build.log \
  | awk '{print $2}' | sort -u
```

**Total: 115 defines** — 108 set explicitly by `wrap_c2fix12.tcl`, 7 defaulted inside
`run_synthesis_y2.tcl`.

## Flags that fix the defects behind the Linux boot

| Define | What it fixes |
|---|---|
| `C2_BUSERR_DRAMONLY` | **The Linux blocker.** Drops I$ bus errors for addresses outside DRAM. ~4836 such errors per boot, each a late fault arriving after its wrong-path squash. Measured 4836 → 0. |
| `C2_BUSERR_QUAL` | `mo_err_hold_q` was a sticky bus-error flag with no record of which line errored; a wrong-path fetch's error landed on the next legitimate fetch. |
| `C2_BUSERR_PCQUAL` | Second stage: gate the error against `current_pc_if` at 32-byte line granularity. |
| `ROB_NO_RETIRE_EXC` | Root cause of the **ld.so register loss** — an excepting ROB entry retired anyway, discarding its result while `mepc`/`mcause` looked precise. |
| `DFAULT_PRECISE2` | Release the deferred-fault head-hold on fault *delivery*, not detection. |
| `DFAULT_ATTRIB_FIX` | Stamp a deferred store page fault on the faulting store's own entry, not `rob_head`. |
| `IWALK_EXACT` | Exact-PC staleness check on walker fetch faults (was page-granular). |
| `IMMU_PMP_TLBMISS_Q` | Stale I-side PMP verdict vs current-cycle `~TLBMiss` — the earlier `handle_exception+0x0` death. |
| `RVC_RESERVED_TRAP` | Reserved RVC encodings trap illegal instead of mis-expanding (`0x0000` → `addi s0,sp,0`). |
| `LSU_QUEUELESS` | Selects `lsu_ql.sv`; MEM blocks until the access acks. |

Four of these — `RVC_RESERVED_TRAP`, `ROB_NO_RETIRE_EXC`, `DFAULT_PRECISE2`, `IWALK_EXACT` —
had **never reached a netlist** before this build.

## Diagnostic flags present in the bitstream

Observation-only, macro-off byte-identical. Left enabled because they cost nothing and are how
the remaining bug was found.

| Define | Exposes |
|---|---|
| `GIVEUP_DETECT` | RO CSR `0xFC0`: I/D bus-error-ever, watchdog, retry max |
| `C2_IAF_WITNESS` | RO CSR `0xFC1`–`0xFC4`: erroring line vs charged PC, blocked/delivered counts, term attribution |
| `C2_BUSERR_ADDR` | plumbs the erroring line address into `data_path` (required by the above) |

## Complete resolved list (115)

```
AMO_RMW_STALE_FIX=1			HPTW_NATIVE_INTACK=1			PMP_LOCK_RULES=1
AMO_TRAP_KILL=1				HPTW_STALE_ACK_FIX=1			PTW_AF_ACCESS_TYPE=1
ATOMIC_ACCESS_TYPE=1			HPTW_STORE_ORDER_FIX=1			RDBLK_WPEND_TO=1
ATOMIC_MISALIGN_AF=1			HPTW_UC_SETTLE=1			ROB_NO_RETIRE_EXC=1
AXI_WAIT_NO_FORCE=1			ICACHE_B2B_STALL=1			ROB_STALE_EXC_FIX=1
BRAMCOLFIX=1				ICLDRET_ACKLATCH=1			RVC_RESERVED_TRAP=1
BSCAN_UPDATE_FIX=1			ICWAIT_REDIRECT_FIX=1			SATP_WRITE_REFETCH=1
C2_BUSERR_ADDR=1			IDX_FIX=1				SBEAT_FILL=1
C2_BUSERR_DRAMONLY=1			IFAULT_DELIVER_FIX=1			SBEAT_LINECLR=1
C2_BUSERR_PCQUAL=1			IFAULT_HOLD_REDIRECT_CLR=1		SBEAT_RDWDOG=1
C2_BUSERR_QUAL=1			IMMU_MMODE_LIVE_PC=1			SBEAT_WRITE=1
C2_IAF_WITNESS=1			IMMU_PMP_TLBMISS_Q=1			SENVCFG_CSR=1
CDC_RDATA_SYNC_FIX=1			INST_AF_ENABLE=1			SFENCE_DRAIN_FIX=1
CLINT_WB64=1				INT_BOUNDARY_GATE=1			SPANFIX=1
CORE_CLK_MMCM=1				IWALK_EXACT=1				SRET_MPRV_CLR=1
CORE_CLK_MMCM_FBBUF_OFF=1		L2ACK_WDOG=1				SRET_PRIV_FETCH=1
COUNTEREN_TM=1				L2_GIVEUP_FAULT=1			STDATFWFIX=1
CSR_NONEXIST_READ_TRAP=1		L2_OUTPORT_WDOG=1			STFWD_HIWORD_FIX=1
CVW_ICACHE=1				L2_OUTPORT_WDOG_RETRIES=63		STFWD_LD_SETTLE=1
DBG_AXI_MEM=1				L2_POISON_NOINSTALL=1			STFWD_STALL=1
DCACHE_B2B_STALL=1			L2_RDSEL_TXNALIGN=1			STORE_FAULT_CANCEL=1
DCACHE_WB2B_STALL=1			L2RD_SETTLE_ROWHOLD=1			SYS_TW_TVM_TRAP=1
DFAULT_ATTRIB_FIX=1			L2RD_SETTLE_STALL=1			TVM_SATP_READ_TRAP=1
DFAULT_DEFER_EPC=1			L2RD_SETTLE_STALL2=1			UC_BSKID=1
DFAULT_PRECISE=1			L2RD_SWAP_DEFER=1			UC_FLUSH_AXI_SAFE=1
DFAULT_PRECISE2=1			L2WR_GIVEUP=1				UC_FLUSH_COMMITSTORE_FIX=1
DPRECHECK_AF_LATCH=1			LDALIGN_HIWORD_FIX=1			UC_RSKID=1
DPRECHECK_FIX=1				LDALIGN_LATCH=1				UC_WADDR_8B_FIX=1
EPC_INT_NEXT=1				LDORPHAN_ROBID_SCOPE=1			USE_FPGA_JTAG=1
FENCEI_DCACHE_DRAIN=1			LDRET_ACKLATCH=1			WB_SEL_WIDTH_FIX=1
FENCEI_ICACHE_INVAL=1			LSU_QUEUELESS=1				WFI_U_ILLEGAL=1
FENCEI_ICACHE_POSTDRAIN=1		MEDELEG_18_19=1				WFI_WAIT=1
FENCEI_L1_DRAIN=1			MENVCFG_FIOM=1				XRET_INT_POSTSTATE=1
GIVEUP_DETECT=1				MMIO_HPTW_WDOG=1			XRET_PRIV_ILLEGAL=1
GIVEUP_FAULT_ALLPATHS=1			MSTATUS_WARL=1				XRET_STALL_HOLD=1
HALTREQ_FORCE=1				PMPADDR_WARL_54=1			Y2_DUAL_CLOCK=1
HPTWFIX=1				PMP_BARE_DATA_CHECK=1			ZERO_INST_ILLEGAL=1
HPTW_FSMEDGE_FIX=1			PMP_DATA_FAULT_ENFORCE=1		ZICNTR_M=1
HPTW_NATIVE_ACK=1
```

## Set explicitly by the wrap (108)

```
AMO_RMW_STALE_FIX=1			HPTW_NATIVE_INTACK=1			PMP_DATA_FAULT_ENFORCE=1
AMO_TRAP_KILL=1				HPTW_STALE_ACK_FIX=1			PMP_LOCK_RULES=1
ATOMIC_ACCESS_TYPE=1			HPTW_STORE_ORDER_FIX=1			PTW_AF_ACCESS_TYPE=1
ATOMIC_MISALIGN_AF=1			HPTW_UC_SETTLE=1			RDBLK_WPEND_TO=1
AXI_WAIT_NO_FORCE=1			ICACHE_B2B_STALL=1			ROB_NO_RETIRE_EXC=1
BRAMCOLFIX=1				ICLDRET_ACKLATCH=1			ROB_STALE_EXC_FIX=1
C2_BUSERR_ADDR=1			ICWAIT_REDIRECT_FIX=1			RVC_RESERVED_TRAP=1
C2_BUSERR_DRAMONLY=1			IDX_FIX=1				SATP_WRITE_REFETCH=1
C2_BUSERR_PCQUAL=1			IFAULT_DELIVER_FIX=1			SBEAT_LINECLR=1
C2_BUSERR_QUAL=1			IFAULT_HOLD_REDIRECT_CLR=1		SBEAT_RDWDOG=1
C2_IAF_WITNESS=1			IMMU_MMODE_LIVE_PC=1			SBEAT_WRITE=1
CDC_RDATA_SYNC_FIX=1			IMMU_PMP_TLBMISS_Q=1			SENVCFG_CSR=1
CLINT_WB64=1				INST_AF_ENABLE=1			SFENCE_DRAIN_FIX=1
CORE_CLK_MMCM=1				INT_BOUNDARY_GATE=1			SPANFIX=1
CORE_CLK_MMCM_FBBUF_OFF=1		IWALK_EXACT=1				SRET_MPRV_CLR=1
COUNTEREN_TM=1				L2ACK_WDOG=1				SRET_PRIV_FETCH=1
CSR_NONEXIST_READ_TRAP=1		L2_GIVEUP_FAULT=1			STDATFWFIX=1
CVW_ICACHE=1				L2_OUTPORT_WDOG=1			STFWD_HIWORD_FIX=1
DCACHE_B2B_STALL=1			L2_OUTPORT_WDOG_RETRIES=63		STFWD_LD_SETTLE=1
DCACHE_WB2B_STALL=1			L2_POISON_NOINSTALL=1			STFWD_STALL=1
DFAULT_ATTRIB_FIX=1			L2RD_SETTLE_ROWHOLD=1			STORE_FAULT_CANCEL=1
DFAULT_DEFER_EPC=1			L2RD_SETTLE_STALL=1			SYS_TW_TVM_TRAP=1
DFAULT_PRECISE=1			L2RD_SETTLE_STALL2=1			TVM_SATP_READ_TRAP=1
DFAULT_PRECISE2=1			L2RD_SWAP_DEFER=1			UC_BSKID=1
DPRECHECK_AF_LATCH=1			L2WR_GIVEUP=1				UC_FLUSH_AXI_SAFE=1
DPRECHECK_FIX=1				LDALIGN_HIWORD_FIX=1			UC_FLUSH_COMMITSTORE_FIX=1
EPC_INT_NEXT=1				LDALIGN_LATCH=1				UC_RSKID=1
FENCEI_DCACHE_DRAIN=1			LDORPHAN_ROBID_SCOPE=1			UC_WADDR_8B_FIX=1
FENCEI_ICACHE_INVAL=1			LDRET_ACKLATCH=1			WB_SEL_WIDTH_FIX=1
FENCEI_ICACHE_POSTDRAIN=1		LSU_QUEUELESS=1				WFI_U_ILLEGAL=1
FENCEI_L1_DRAIN=1			MEDELEG_18_19=1				WFI_WAIT=1
GIVEUP_DETECT=1				MENVCFG_FIOM=1				XRET_INT_POSTSTATE=1
GIVEUP_FAULT_ALLPATHS=1			MMIO_HPTW_WDOG=1			XRET_PRIV_ILLEGAL=1
HPTWFIX=1				MSTATUS_WARL=1				XRET_STALL_HOLD=1
HPTW_FSMEDGE_FIX=1			PMPADDR_WARL_54=1			ZERO_INST_ILLEGAL=1
HPTW_NATIVE_ACK=1			PMP_BARE_DATA_CHECK=1			ZICNTR_M=1
```

## Defaulted inside `run_synthesis_y2.tcl` (7)

These are not in the wrap; the synthesis script sets them itself. Do not assume a flag is unused
just because the wrap does not mention it.

```
BSCAN_UPDATE_FIX=1
DBG_AXI_MEM=1
HALTREQ_FORCE=1
L2_RDSEL_TXNALIGN=1
SBEAT_FILL=1
USE_FPGA_JTAG=1
Y2_DUAL_CLOCK=1
```

## Deliberately NOT in the bitstream (23)

Present in the verified simulation config `src/filelist_ver.f` but excluded from synthesis:
testbench plumbing, tracers, assertions and `$display`-only measurement. Adding any of these to a
bitstream is a mistake.

```
BEHAVIORAL_DDR				ROB_STENQ				TRAPDROP_PROBE
C2_BUSERR_COUNT				RVFI_RETIRE_FIX				TRAPRST_PROBE
COSIM_TRACE				SIM_INT_GEN				UCHPTW_PROBE
DFAULT_PRECISE_DBG			STQ_DUP_ADDR				USE_MIG_DDR2
FWDPROBE				SUPPRESS_PROBE				VIVADO_SIM
LDORPHAN_ASSERT				tracer					WBGUARD_PROBE
LSU_STALE_ASSERT			TRACER_CORECLK				Y2_DUALCLK_TB
ROB_ASSERT				TRACER_NO_IRQ_INJECT
```

## Three traps when reading this list

A flag being absent here does **not** mean it is dead:

1. **`SYNTHESIS`** is defined by Vivado itself and never appears in this list.
2. Some flags are `` `define ``d **inside the RTL**, so no filelist or wrap mentions them —
   e.g. `FENCEI_DRAIN_WDOG_WIDE_ACTIVE`, set under `FENCEI_L1_DRAIN`, which *is* in this list.
3. Some names double as **value** macros used in expressions, not just `ifdef` switches:
   `ROB_ID_W`, `UC_WDOG_TIMEOUT_BIT`, `HPTW_WDOG_TIMEOUT_BIT`, `L2ACK_WDOG_TIMEOUT_BIT`.

And a flag being present does not mean it does anything: `LDALIGN_LATCH=1` is in this list and
guards **zero** code in the LSU actually used under `LSU_QUEUELESS`.

See `DEFECT_LOG.md` for every defect and its flag, and `LINUX_BRINGUP_GUIDE.md` to boot this
bitstream.

---

# Simulation defines — the config ACT and riscv-dv actually ran on

**Filelist** `src/filelist_ver.f` — **133 defines**. This is the single config behind every
simulation result quoted above: the ACT 310/312 run, riscv-tests 109/114, the riscv-dv 13/13
lock-step comparison, CoreMark, Dhrystone, xv6 and the directed suite. All of them ran the same
Verilator binary, built as:

```sh
cd src
verilator --binary --timing --assert -j 36 -Wno-fatal \
          --top-module tb_mig_top -f filelist_ver.f -o Vtb_mig_top --Mdir obj_dir_q12
```

ACT then runs each ELF against that binary with `+act_bin=<test>.bin +act_finish +sim_timeout=...`;
riscv-dv drives the same binary and compares RVFI retirements against the Spike/Sail golden trace.

## How the sim config relates to the bitstream

| | count |
|---|---|
| Shared with the bitstream | **110** |
| Simulation only | 23 |
| Bitstream only | 5 |
| Sim total | 133 |
| Bitstream total | 115 |

The 110 shared defines are what make the simulation results meaningful for silicon: the
RTL configuration under test is the same one that was synthesised. **Check this overlap before
trusting any sim result as evidence about a bitstream** — they are maintained separately
(`filelist_ver.f` vs `wrap_*.tcl` + `run_synthesis_y2.tcl`), so they can and do drift.

### Bitstream only (5)

Board plumbing with no simulation meaning — FPGA JTAG, the MMCM clock, and the sticky give-up
detector added for on-silicon measurement:

```
BSCAN_UPDATE_FIX                      CORE_CLK_MMCM_FBBUF_OFF               USE_FPGA_JTAG
CORE_CLK_MMCM                         GIVEUP_DETECT
```

### Simulation only (23)

Testbench and instrumentation. Putting any of these in a bitstream is a mistake — they include
`$display`/`final` blocks, unsynthesisable assertions and the behavioural DDR model:

```
BEHAVIORAL_DDR                        ROB_STENQ                             TRAPDROP_PROBE
C2_BUSERR_COUNT                       RVFI_RETIRE_FIX                       TRAPRST_PROBE
COSIM_TRACE                           SIM_INT_GEN                           UCHPTW_PROBE
DFAULT_PRECISE_DBG                    STQ_DUP_ADDR                          USE_MIG_DDR2
FWDPROBE                              SUPPRESS_PROBE                        VIVADO_SIM
LDORPHAN_ASSERT                       tracer                                WBGUARD_PROBE
LSU_STALE_ASSERT                      TRACER_CORECLK                        Y2_DUALCLK_TB
ROB_ASSERT                            TRACER_NO_IRQ_INJECT
```

Notable: `BEHAVIORAL_DDR` and `USE_MIG_DDR2` are why the bus-error defect was **unreachable** in
simulation — behavioural DDR answers every fetch, so the L2 never errors. `C2_BUSERR_COUNT` holds
the `$display` counters that measured it, deliberately kept out of synthesis. `ROB_STENQ` and
`STQ_DUP_ADDR` guard **zero** RTL sites in either config — dead names.

## Complete simulation define list (133)

```
AMO_RMW_STALE_FIX                     ICLDRET_ACKLATCH                      SBEAT_FILL
AMO_TRAP_KILL                         ICWAIT_REDIRECT_FIX                   SBEAT_LINECLR
ATOMIC_ACCESS_TYPE                    IDX_FIX                               SBEAT_RDWDOG
ATOMIC_MISALIGN_AF                    IFAULT_DELIVER_FIX                    SBEAT_WRITE
AXI_WAIT_NO_FORCE                     IFAULT_HOLD_REDIRECT_CLR              SENVCFG_CSR
BEHAVIORAL_DDR                        IMMU_MMODE_LIVE_PC                    SFENCE_DRAIN_FIX
BRAMCOLFIX                            IMMU_PMP_TLBMISS_Q=1                  SIM_INT_GEN
C2_BUSERR_ADDR                        INST_AF_ENABLE                        SPANFIX
C2_BUSERR_COUNT                       INT_BOUNDARY_GATE                     SRET_MPRV_CLR
C2_BUSERR_DRAMONLY                    IWALK_EXACT                           SRET_PRIV_FETCH
C2_BUSERR_PCQUAL                      L2ACK_WDOG                            STDATFWFIX
C2_BUSERR_QUAL                        L2_GIVEUP_FAULT                       STFWD_HIWORD_FIX
C2_IAF_WITNESS                        L2_OUTPORT_WDOG                       STFWD_LD_SETTLE
CDC_RDATA_SYNC_FIX                    L2_OUTPORT_WDOG_RETRIES=63            STFWD_STALL
CLINT_WB64                            L2_POISON_NOINSTALL                   STORE_FAULT_CANCEL
COSIM_TRACE                           L2_RDSEL_TXNALIGN                     STQ_DUP_ADDR
COUNTEREN_TM                          L2RD_SETTLE_ROWHOLD                   SUPPRESS_PROBE
CSR_NONEXIST_READ_TRAP                L2RD_SETTLE_STALL                     SYS_TW_TVM_TRAP
CVW_ICACHE                            L2RD_SETTLE_STALL2                    tracer
DBG_AXI_MEM                           L2RD_SWAP_DEFER                       TRACER_CORECLK
DCACHE_B2B_STALL                      L2WR_GIVEUP                           TRACER_NO_IRQ_INJECT
DCACHE_WB2B_STALL                     LDALIGN_HIWORD_FIX                    TRAPDROP_PROBE
DFAULT_ATTRIB_FIX                     LDALIGN_LATCH                         TRAPRST_PROBE
DFAULT_DEFER_EPC                      LDORPHAN_ASSERT=1                     TVM_SATP_READ_TRAP
DFAULT_PRECISE                        LDORPHAN_ROBID_SCOPE=1                UC_BSKID
DFAULT_PRECISE2                       LDRET_ACKLATCH                        UC_FLUSH_AXI_SAFE
DFAULT_PRECISE_DBG                    LSU_QUEUELESS=1                       UC_FLUSH_COMMITSTORE_FIX
DPRECHECK_AF_LATCH                    LSU_STALE_ASSERT=1                    UCHPTW_PROBE
DPRECHECK_FIX                         MEDELEG_18_19                         UC_RSKID
EPC_INT_NEXT                          MENVCFG_FIOM                          UC_WADDR_8B_FIX
FENCEI_DCACHE_DRAIN                   MMIO_HPTW_WDOG                        USE_MIG_DDR2
FENCEI_ICACHE_INVAL                   MSTATUS_WARL                          VIVADO_SIM
FENCEI_ICACHE_POSTDRAIN               PMPADDR_WARL_54                       WBGUARD_PROBE
FENCEI_L1_DRAIN                       PMP_BARE_DATA_CHECK                   WB_SEL_WIDTH_FIX
FWDPROBE                              PMP_DATA_FAULT_ENFORCE                WFI_U_ILLEGAL
GIVEUP_FAULT_ALLPATHS                 PMP_LOCK_RULES                        WFI_WAIT
HALTREQ_FORCE                         PTW_AF_ACCESS_TYPE                    XRET_INT_POSTSTATE
HPTWFIX                               RDBLK_WPEND_TO                        XRET_PRIV_ILLEGAL
HPTW_FSMEDGE_FIX                      ROB_ASSERT                            XRET_STALL_HOLD
HPTW_NATIVE_ACK                       ROB_NO_RETIRE_EXC                     Y2_DUALCLK_TB
HPTW_NATIVE_INTACK                    ROB_STALE_EXC_FIX                     Y2_DUAL_CLOCK
HPTW_STALE_ACK_FIX                    ROB_STENQ=1                           ZERO_INST_ILLEGAL
HPTW_STORE_ORDER_FIX                  RVC_RESERVED_TRAP                     ZICNTR_M
HPTW_UC_SETTLE                        RVFI_RETIRE_FIX
ICACHE_B2B_STALL                      SATP_WRITE_REFETCH
```

## Peripheral-bus and Phase 0 defines (2026-11-26, updated 2026-12-04; not in the c2fix12 bitstream)

All defaults are correct **without** passing any define, so `run_synthesis_y2.tcl`'s pass-through
rule (above) cannot drop them silently. Pass a define only to change the default, and add the
`lappend DEFINES` pass-through when you do.

| Define | Default | Effect |
|---|---|---|
| `CX_PERIPH_BUS_WB` | undefined (since 2026-12-04) | defined: every peripheral goes APB -> `apb2wb_classic` -> original Wishbone front end (debug path, kept permanently). Undefined: native APB4 front ends (`src/soc/apb/periph/*_apb.*`) for UART, GPIO, SPI, I2C and PLIC; the PTC stays on the Wishbone path (APB4_NATIVE_PLAN.md N7). `CX_PERIPH_BUS_NATIVE` is still accepted and now means the default |
| `CX_<P>_BUS_WB` (`UART`, `GPIO`, `SPI`, `I2C`, `PTC`, `PLIC`) | undefined, except `CX_PTC_BUS_WB` (always, no native PTC) | puts one peripheral back on the Wishbone path, e.g. to bisect a failure |
| `CX_APB_ERR_MODE` | `2` | PSLVERR rules of `apb_err_pkg.sv`: 0 off, 1 shadow (logged in sim, behaves as before), 2 enforce |
| `CX_APB_PROT_CHECK` | undefined | class C7: PPROT[0] = 0 (unprivileged) -> PSLVERR |
| `NO_UC_RD_INT_GUARD` | undefined | **disables** F11 (interrupt replay of uncached reads); for A/B comparison only. Kept until the tape-out RTL freeze (BUG_FIX_PLAN.md D3.2) |
| `NO_UC_RD_HEAD_ONLY` | undefined | **disables** BL-03 (uncached reads launch only at the ROB head, `data_path.sv` `UC_RD_HEAD_ONLY`): a younger uncached read may launch again behind an older excepting instruction. For A/B comparison only (e.g. the D3.1 cost check on hardware); kept until the tape-out RTL freeze (D3.2) |
| `Q8_MON` | undefined | TB only: binds `src/tb/q8/q8_uc_mon.sv` into `data_path` |
