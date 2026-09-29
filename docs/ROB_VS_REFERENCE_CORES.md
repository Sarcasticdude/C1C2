# Concordia-2 ROB vs BOOM v4, CVA6, CVW

Sources: BOOM v4 `/home/ali/yocto_ACT/riscv-boom/src/main/scala/v4`, CVA6
`/home/ali/yocto_ACT/cva6/core`, CVW `/home/ali/Downloads/cvw-main/src`.

The three references implement three different commit structures, so the useful comparison is not
"do they have a ROB" but **how an exception, a redirect and a writeback are addressed to a
specific instruction**.

| core | structure | instruction identity |
|---|---|---|
| BOOM v4 | true ROB, out-of-order | `rob_idx` in every uop |
| CVA6 | scoreboard + in-order commit stage | `trans_id` in every uop |
| CVW | in-order 5-stage, no ROB | stage occupancy (`InstrValidM`) |
| **Concordia-2** | ROB, out-of-order | `rob_id`, **but not carried on every message** |

## 1. How an exception is attached to an instruction

| core | mechanism |
|---|---|
| BOOM v4 | `rob.scala:436  rob_exception(GetRowIdx(io.lxcpt.bits.uop.rob_idx)) := true.B` — the LSU exception **carries** the faulting uop's index |
| CVA6 | `scoreboard.sv:219  if (ex_i[i].valid) mem_n[trans_id_i[i]].sbe.ex = ex_i[i];` — indexed by the `trans_id` that arrived **with** the exception |
| CVW | the fault belongs to whatever occupies M; `trap.sv:70` qualifies with `InstrValidM` |
| **Concordia-2** | `data_path.sv:7710  .rob_id_mem(dfault_fire ? rob_head : rob_id_mem)` — the deferred fault is stamped on **whatever is at the head**, not on the faulting instruction |

This is the defect fixed by `DFAULT_ATTRIB_FIX` (2999→0 destroyed writes across 7 directed
tests). BOOM and CVA6 make it impossible by construction; Concordia makes it possible and then
repairs it conditionally.

## 2. Is there an invariant guarding the stamp?

| core | invariant |
|---|---|
| BOOM v4 | `rob.scala:440  assert(rob_unsafe(GetRowIdx(io.lxcpt.bits.uop.rob_idx)), ...)` — an entry already proven safe can never later fault |
| CVA6 | structural: a scoreboard entry is not retired until `commit_ack`, and `commit_ack` is withheld while `ex.valid` |
| CVW | structural: single occupancy per stage |
| **Concordia-2** | **none**. Nothing asserts the stamped entry is still speculative, or even still the right instruction |

## 3. Register-write suppression on exception

| core | mechanism | does the faulting entry retire? |
|---|---|---|
| BOOM v4 | exception thrown at commit (`rob.scala:587`), pipeline flushed | no |
| CVA6 | `commit_stage.sv:170-190` — if/else: `ex.valid` → **no** `commit_ack_o`, **no** `we_gpr_o`; else → both | **no** — it stays at the head until the controller traps |
| CVW | `FlushW` kills the W-stage write | n/a |
| **Concordia-2** | `rob.sv:847  commit_reg = reg_write & ~exception` | **yes** — `commit` fires and the entry pops with its write silently dropped |

Concordia is the only one of the four that **retires** an excepting entry. CVA6's if/else and
BOOM's commit-time throw both leave the instruction in place; Concordia's `& ~exception` is an
arithmetic suppression on a commit that happens anyway. That is why a misattributed stamp
destroys state instead of merely trapping: the innocent victim pops, and nothing re-executes it.

## 4. One index driving many effects

`rob.sv:632-650` — a single block, indexed by `rob_id_mem`, drives **seven entry fields plus the
flush range, `tail` and `num_entries`**:

```systemverilog
if (pc_sel_mem | sfencevmaM | fenceiM | exception_mem | trap_mret_mem | trap_sret_mem) begin
  rob_entries[rob_id_mem].pc_select      <= pc_sel_mem;
  rob_entries[rob_id_mem].exception      <= exception_mem;   // ASSIGNED, not set
  rob_entries[rob_id_mem].next_pc        <= next_pc_mem;
  rob_entries[rob_id_mem].trap_mret      <= trap_mret_mem;
  rob_entries[rob_id_mem].trap_sret      <= trap_sret_mem;
  rob_entries[rob_id_mem].exception_code <= exception_code_mem;
  rob_entries[rob_id_mem].mtval_value    <= mtval_mem;
  for (int i = 0; i < DEPTH; i++)
    if ((i[PTR_WIDTH-1:0] - head) > (rob_id_mem - head)) rob_entries[i] <= '0;
  tail <= (rob_id_mem + 1) % DEPTH;
end
```

| core | separation |
|---|---|
| BOOM v4 | distinct channels, each with its own `Valid(UInt(robAddrSz.W))`: `brupdate`, `io.lxcpt`, `io.csr_replay` |
| CVA6 | distinct: `resolved_branch_i` (branch), `ex_i`+`trans_id_i` (exception), `commit_ack` (retire) |
| CVW | distinct `FlushD/E/M/W` per stage |
| **Concordia-2** | **one** `rob_id_mem` for branch redirect, sfence, fence.i, exception, mret and sret |

Consequence measured: with `rob_id_mem` forced to `rob_head`, `(rob_id_mem - head)` is 0, so the
flush condition becomes `(i - head) > 0` and **every entry except the head is wiped**, with
`tail = head+1`. `DFAULT_ATTRIB_FIX` changes this to wipe only entries younger than the faulting
store. That is a large behavioural change beyond moving the exception bit, and it is the leading
explanation for why the fix shifts the Linux failure point.

Reachability of the *other* events inside the window was measured and is **zero**:
`[DFCB] branch/xret=0  fence/sfence=0  exception=6000` over several workloads, with `jalr` and
adjacent-`sfence` controls. MEM is single-occupancy and `pf_q` clears on `mem_wb_reg_en|_clr`, so
no second MEM event can coexist. The hazard is real in the expression but unreachable.

## 5. Concurrent exception arbitration

| core | mechanism |
|---|---|
| BOOM v4 | `rob.scala:670  IsOlder(io.lxcpt.bits.uop.rob_idx, io.csr_replay.bits.uop.rob_idx, rob_head_idx)` |
| CVA6 | in-order commit stage inspects `commit_instr_i[0]` first; ports are age-ordered by construction |
| CVW | single M stage |
| **Concordia-2** | **none** |

Untested, and probably untestable by directed test: `robgap_age2.S`/`age3.S` show the older
exception always traps before the younger memop is served, so two exceptions never coexist —
one fault per iteration, both phase orders. So the missing arbitration has no demonstrated
consequence.

## 6. Trap flush scope

| core | scope |
|---|---|
| BOOM v4 | flush with a redirect PC; the ROB is reset but the trap is thrown *from* commit, so nothing older is in flight |
| CVA6 | `commit_ack` withheld, controller flushes younger entries |
| CVW | per-stage flush |
| **Concordia-2** | `rob.sv:538` — a trap clears the **whole** ROB (`head/tail/num_entries <= 0`, all entries zeroed) |

Safe only because commit is in-order, so nothing older than the head exists. It becomes unsafe
the moment an exception is stamped on an entry that is *not* the oldest — which is exactly what
the `rob_head` forcing did.

## 7. Other LSU→ROB / RST messages

| message | Concordia-2 | reference practice |
|---|---|---|
| `complete_wb` | `rob.sv` writes `rob_entries[rob_id_wb].complete/rd_data` — guarded only under `STQ_ROBUST` | BOOM/CVA6 index by carried id and assert validity |
| `lsu_amo_set_store` | `rob_entries[lsu_amo_rob_id].is_store <= 1'b1` — carries its own id ✓ | same |
| store completion | `` `ROB_ST_READY (lsu_st_rob_id == head && lsu_st_comp_valid) `` — a bare compare against `head` | CVA6 `commit_lsu_o` handshake with `commit_lsu_ready_i` |
| RST commit guard | `rst.sv:87` — bare `rob_id` compare | BOOM's rename map is indexed by explicit id |

Measured on `complete_wb`: 44,089 out-of-range/already-complete writes, **0** data clobbers — so
the missing guard has not corrupted state on the workloads run, but nothing prevents it.

## Summary of gaps

| gap | status |
|---|---|
| exception not addressed to the faulting instruction | **fixed in sim** by `DFAULT_ATTRIB_FIX`; unvalidated on silicon |
| excepting entry retires instead of holding at the head | **open** — unique to Concordia among the four |
| one index for six different MEM-stage events | **open**, but measured unreachable for all events except the exception |
| no `rob_unsafe`-style invariant | **open** — cheap to add as an assertion, would have caught the original defect immediately |
| no concurrent-exception arbitration | open, no demonstrated consequence |
| `complete_wb` unguarded | open, 0 clobbers measured |

The cheapest high-value item is the **assertion**: BOOM's `assert(rob_unsafe(...))` is one line
and would have failed on the very first `auipc_pf.S` iteration.
