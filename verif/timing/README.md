# Fetch front end: out-of-context timing (FETCH_V2_SPEC.md §4.5 gate)

The §4.5 gate asks for out-of-context synthesis of ifu_v2b, the pipe adapter and the I$ at 150 MHz on the
XC7A100T-1, with logic levels reported. This directory runs that check and records the result.

**Result: the front end fails 150 MHz in both constraint variants.** Register to register, the worst slack
at 150 MHz is -1.953 ns (9 logic levels). That path is inside the CVW I$, from the tag compare to the LRU
update. At 100 MHz the design passes with no I/O budget (WNS 0.000 ns, so no margin) and fails with the 50% I/O
budget (WNS -4.084 ns).

## Files

| file | what |
|---|---|
| `fetch_ooc_top.sv` | Wrapper: `ifu_v2b ifu_inst` (DEPTH default 4) + `cvw_icache_wrap #(.AXI_ID(0), .PIPE(1)) u_icache`, wired as in `data_path.sv` / `rv64imac_top.sv`. Every other IFU input and all AXI inputs are top-level ports. |
| `fetch_ooc.tcl` | Vivado non-project flow: `synth_design -mode out_of_context -flatten_hierarchy rebuilt -directive default -retiming`, then `opt_design`, `place_design`, `phys_opt_design`, `route_design`, then the reports. The 4th argument `reports` re-runs only the reports on an existing `post_route.dcp`. |
| `run.sh` | Runs the four configurations one after another (`RUNS`, `OUTROOT`, `VIVADO` can be overridden). |

Run it with `verif/timing/run.sh`. Each run takes about 3-4 minutes. Outputs go to
`~/ChipXPRT/concordia-runs/fetch_ooc/<150|100>MHz_<a|b>/`: `summary.txt`, `timing_summary.rpt`,
`worst10_full.rpt`, `logic_levels.rpt`, `util*.rpt`, the `*_to_stage_full.rpt` / `in_to_*` / `reg_to_out`
path reports and the checkpoints. `port_paths.txt` in that directory holds the worst path from each named
input port.

## Method

- **Tools and part:** Vivado 2025.2, part xc7a100tcsg324-1, clock on port `clk`.
- **Variants:**
  - (a) reg-to-reg only: no I/O delays, so I/O paths are not timed.
  - (b) I/O budgeted: `set_input_delay` and `set_output_delay` of 50% of the period on every non-clock port.
- **Sources:** the same files `run_synthesis_y2.tcl` reads for these modules:
  - `lib.sv` (`riscv_types`), `decompressor.sv`, `ifu/ifu_v2b.sv`
  - the 13 `cvw_cache/*.sv` files
  - the `core/generic` cells (binencoder, decoder, mux, or_rows, priorityonehot, flop*)
  - `l2_cache_outport_32.v` (the I$ AXI egress).
- **Defines:** the shipped bitstream's complete resolved list of 115 defines (BITSTREAM_DEFINES.md). Of these,
  only `FENCEI_L1_DRAIN` affects these modules. `CVW_DATA_DOREG`, `CVW_COMB_READ`, `CVW_RW_EXCL` and
  `CVW_WBLINE_LATCH` are off, and the tcl refuses `CVW_DATA_DOREG`. The synth options are the same as the
  shipped flow.
- **Tie-offs:**
  - `other_inval_i` stands for `fenceiM_pulse | fencei_icache_reinval`. It is ORed with `ifu_icache_inval` into
    `icache_inval_i`, as in `rv64imac_top`.
  - The PIPE=1-unused wrapper inputs (`inport_addr_i`, `inport_rd_i`, `SelHPTW`) are tied to 0.
- **Clock caveats:**
  - Out-of-context, the clock net is ideal (`HD.CLK_SRC` not set; Vivado warns), so skew is an estimate.
  - 2025.2 is not the team's 2018.2.
- **I$ stall paths:** the `CacheStall` net is merged into the cachefsm logic and does not survive synthesis.
  "Stall -> stage enable" is therefore reported as paths through the cache `Hit` nets
  (`u_icache/u_cache/Hit`, `cachefsm/Hit`) and as paths from any I$ register into the IFU stage registers.
- **Stage registers:** the IFU stage-register set is the sequential cells `ifu_inst/(c_|fva|q_|inval_q).*`
  (333-343 cells, including the `q_data` FIFO, which is mapped to LUTRAM).

## Numbers

| run | WNS (ns) | TNS (ns) | failing / total endpoints | WHS (ns) | LUT | FF | BRAM tiles | LUTRAM |
|---|---|---|---|---|---|---|---|---|
| 150 MHz (a) reg-to-reg | **-1.953** | -1455.2 | 2136 / 7450 | 0.094 | 3173 | 2177 | 16 | 266 |
| 150 MHz (b) I/O 50% | **-5.150** | -5304.7 | 4497 / 9302 | 0.096 | 3238 | 2187 | 16 | 266 |
| 100 MHz (a) reg-to-reg | **0.000** (met) | 0 | 0 / 6082 | 0.108 | 2982 | 2097 | 18 | 106 |
| 100 MHz (b) I/O 50% | **-4.084** | -907.2 | 1020 / 9298 | 0.083 | 3210 | 2185 | 16 | 266 |

- **Split by instance at 150 MHz (a):**
  - ifu_v2b: 857 LUT (86 LUTRAM), 251 FF.
  - cvw_icache_wrap: 2317 LUT (180 LUTRAM), 1926 FF, 16 RAMB36 (data ways).
- **Tag RAM mapping:** the tag RAMs map to LUTRAM plus an output register in three of the four runs. In the
  100 MHz (a) run they map to BRAM, which is why that row has 18 BRAM tiles and 106 LUTRAM.
- **Worst path by class at 150 MHz (b):**

  | class | WNS (ns) | logic levels |
  |---|---|---|
  | reg-to-reg | -3.519 | 9 |
  | input-to-reg | -2.875 | 19 |
  | reg-to-output | -5.150 | 8 |
  | input-to-output | -4.921 | 5 |

- **Worst path by class at 100 MHz (b):**

  | class | WNS (ns) | logic levels |
  |---|---|---|
  | reg-to-reg | -1.231 | 9 |
  | input-to-reg | -1.131 | 1 (`reset_n` -> async CLR) |
  | reg-to-output | -4.030 | 8 |
  | input-to-output | -4.084 | 3 |

## Worst paths in RTL terms

### Register to register, 150 MHz (a)

| slack | levels | path |
|---|---|---|
| -1.953 | 9 (2 CARRY4, 6 LUT, 1 MUXF8) | **CVW I$ tag -> LRU.** The `CacheTagMem` read register feeds the `HitWay` tag compare (`CacheWays[i]`), then `Hit`, then the cachefsm, then the LRU read-modify-write (`cacheLRU` `BypassedLRU`), ending at `CurrLRUReg`. The same start point also reaches `ValidWay`, at -1.90 ns with 9 levels and -1.87 ns with 11. 69% of the delay is routing. |
| -1.915 | 8 | **I$ data -> IFU word FIFO.** `cacheLRU` `CurrLRUReg` (victim way during the refill replay) feeds the way select, then `ReadDataAOMux` (way AND-OR), then the `subcachelineread` word mux, then the IFU `push_data`, ending at the `q_data` FIFO write (LUTRAM). |
| -1.809 | 9 | **IFU stage C -> word FIFO.** `ifu_inst/c_pa` (`PAdr`) feeds the tag compare, then `Hit` / way select, then `ReadDataAOMux`, then the word mux, ending at the `q_data` FIFO write. |
| -1.236 | 9 | **Hit -> stall -> stage enable** (spec 4.5 "Hit -> CacheStall -> stage enable"). The tag register feeds the tag compare, then `Hit`, then `CacheStall`, then IFU `commit`, ending at the `fva` clock enable (`fva_reg[*]/CE`). |

At 100 MHz (a), the same tag -> compare -> way-select -> `q_data` family is the worst path, at 0.000 ns with
9 levels. The tag RAM there is a BRAM, so the path starts at `RAM_reg/CLKARDCLK`.

### I/O paths, variant (b), 150 MHz

| slack | levels | path |
|---|---|---|
| -5.150 | 8 (7 LUT + RAMD32) | **Reg to output.** `q_rd` (FIFO read pointer) drives the `q_data` read, then the aligner token / parcel select, then the `decompressor`, ending at the `inst_if2_uncomp` / `if2_id_bus_i` outputs. 7.47 ns of logic and route against a 3.33 ns budget. |
| -2.875 | 19 (16 CARRY4) | **Redirect input to register.** `trap_ret_mem` and `trap` (redirect inputs) feed `settle_q` / `redirect_any` / `commit`, then the 64-bit `fva + 4` carry chain, ending at `fva` D. `pc_sel_mem_v` takes the same path at -1.79 ns with 18 levels. |
| -1.149 | 4 | `ITLBMissF_o` -> `commit` -> `fva` CE |
| -0.959 | 4 | **PMP verdict -> stage enable.** `immu_pmp_af` -> `commit` -> `fva` CE |
| -0.382 | 4 | `sel_hptw` -> `fva` CE |
| -2.106 | 1 | `sel_hptw` -> `ifu_walk_inhibit` (combinational) |
| -4.921 | 5 | **Input to output (combinational).** `misa_csr_reg` -> decompressor -> `if2_id_bus_i` |
| -4.5 | 3 | **Input to output (combinational).** `trap` / `fenceiM` -> redirect mux -> `next_pc_if1` |
| +3.154 | 1 | `immu_pma_af` / `instr_page_fault_if` -> `c_pma`. Met. |
| +3.168 | 0 | `current_pc_if` -> `c_pa`. Met. |

A combinational input-to-output path gets 0 ns under a 50/50 budget, so every such path fails variant (b) by
construction. The same holds for `reset_n` -> async CLR at 100 MHz.

At 100 MHz (b), all input-to-stage-register paths pass except `trap` -> `fva` (-0.839 ns, 18 levels):
- `immu_pmp_af`: +1.172 ns
- `ITLBMissF_o`: +0.223 ns
- `pc_sel_mem_v`: +0.032 ns

The failures at 100 MHz (b) are:
- the reg-to-output path `q_rd` -> FIFO/aligner/decompressor -> `if2_id_bus_i` (-4.03 ns, 8 levels);
- the zero-budget combinational input-to-output paths;
- a reg-to-reg `c_pa` -> tag compare -> data mux -> `q_data` path at -1.231 ns with 9 levels. It passed in
  variant (a); here placement has to spread for the I/O.

## Conclusion vs the 150 MHz gate

**Not met.** No variant reaches 150 MHz.

Register to register (a), the limit is the CVW I$ lookup itself: the tag read register feeds the tag compare,
then `Hit`. From `Hit` the path goes three ways, each 8-9 levels:
- to the cachefsm / LRU / valid update (-1.95 ns);
- through the way and word mux into the IFU word FIFO (-1.81 to -1.92 ns);
- through `CacheStall` into the IFU `fva` enable (-1.24 ns).

About 70% of each of these paths is routing.

The IFU's own logic is not the reg-to-reg limiter, but it adds three I/O-boundary problems:
- the FIFO read -> aligner -> decompressor -> IF2/ID output path (8 levels, 7.5 ns);
- the redirect input -> `commit` -> 64-bit `fva + 4` path (19 levels, 16 of them carry);
- `immu_pmp_af` / `ITLBMissF_o` -> `fva` enable (4 levels). It fails by about 1 ns at 150 MHz (b) and passes
  at 100 MHz (b).

Variant (b) is pessimistic. In the SoC, `if2_id_bus_i` goes straight into `if_id_reg`, and the redirect inputs
come from MEM-stage logic, not from a half-cycle-late port. The real budget is set by the full-SoC run that
§4.5 also asks for.

At 100 MHz, reg-to-reg passes with zero margin.

One line per path:
- **Tag -> LRU/valid:** register the hit way before the LRU/valid update.
- **Hit -> way/word mux -> FIFO:** register the selected word before the FIFO write.
- **Hit -> CacheStall -> fva CE:** decouple `commit` from the same-cycle `CacheStall`.
- **Redirect -> fva + 4:** precompute `fva + 4` so the redirect only selects.
- **FIFO -> aligner -> decompressor:** register the aligner output before decode (an extra IF2 stage).

## Re-run on the final fetch RTL (`58fdd6c`, after the review's two timing tweaks)
No hold mux on SRAM -> FIFO (PIPE mode), unqualified FIFO write data, next PC from parallel adders.

| run | WNS before (`ec4b338`) | WNS final | worst-path levels |
|---|---|---|---|
| 150 MHz (a) reg-to-reg | -1.953 ns | **-1.272 ns** | 8 |
| 100 MHz (a) reg-to-reg | 0.000 ns | **+0.081 ns** | 8 |
| 100 MHz (b) I/O 50 % | -4.084 ns | -4.888 ns | 4 (I/O budget variant; input->output paths, see above) |

Verdict: the 150 MHz out-of-context gate (FETCH_V2_SPEC §4.5) is **not met**; the front end meets 100 MHz
register-to-register with small margin. The remaining worst paths are inside the CVW I$ (tag compare ->
Hit -> FSM/LRU) and the aligner/IF-ID boundary; they belong to the Fmax plan (NEXT_STEPS_PLAN §3, step 7:
I$ hit-path tightening). Logs: `~/ChipXPRT/concordia-runs/fetch_ooc_final/`.
