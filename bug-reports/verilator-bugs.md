# Verilator bugs encountered

Versions tested: **Verilator 5.028** (2024-08-21 rev v5.028), local install at `~/local/bin/verilator`. Build flags: `--timing --binary -j N --top-module tb_mig_top` plus standard `--Wno-...` set. SystemVerilog 2017 input.

Project: [Concordia-2](https://github.com/mhammad059/Concordia-2) — RV64IMAC SoC. Bugs surfaced while unifying VCS and Verilator on the same testbench (`tb_mig_top.sv`).

All five issues block the testbench from working under Verilator unless worked around in user code. Each one is independently reproducible from a small SystemVerilog snippet.

---

## 1. `always @(*) sig <= #(0) rhs;` codegens an infinite-spin coroutine

**Severity:** simulation hangs at t=0, no output.

### Repro

```sv
`timescale 1ps/100fs
module top;
  logic a, b;
  initial begin a = 0; #100; b = 1; end
  always @(*) b <= #(0) a;   // intra-statement delay = 0
  initial $monitor("[%0t] a=%b b=%b", $time, a, b);
endmodule
```

Build with `verilator --timing --binary -j 4 --top-module top top.sv` and run the binary. No `$monitor` output ever fires; CPU pegged at 100%.

### Generated C++ (offending)

```cpp
VlCoroutine __eval_initial__Vtiming__N(...) {
    while (1U) {
        ...
        __eval_initial__Vtiming__N____Vfork_M__1(vlSelf, ...);   // returns instantly
    }
    co_return;  // never reached
}

VlCoroutine __eval_initial__Vtiming__N____Vfork_M__1(...) {
    co_await VdlySched.delay(0.0, ...);    // delay 0 = no real wait
    vlSelfRef.__VdlyVal_b__v0 = ...;
    vlSelfRef.__VdlySet_b__v0 = 1U;
}
```

The outer `while (1U) { call inner; }` has no `co_await` between iterations. The inner coroutine `co_await`s on a 0-delay (returns immediately). Result: the outer wrapper tight-loops, allocating coroutine state (we observed ~1.6 GB RSS within seconds), and `eval_initial` never returns control to the time-advance loop in `main()`. Stack trace under gdb on the hung process:

```
#0 _int_malloc
#1 malloc
#2 operator new
#3 ___eval_initial__TOP__top__Vtiming__4____Vfork_11__1   (allocating)
#4 ___eval_initial__TOP__top__Vtiming__4
#5 ___eval_initial
#6 Vtop::eval_step
#7 main
```

### Where we hit it

`tb_mig_top.sv:233-260` — the standard MIG7-series PCB-trace-delay block:

```sv
always @(*) begin
    ddr2_ck_p_sdram   <= #(TPROP_PCB_CTRL) ddr2_ck_p_fpga;
    ...
end
```

`TPROP_PCB_CTRL` evaluates to 0 (or "very small") in our config. The MIG-generated `sim_tb_top.v` Xilinx ships uses this same idiom — anyone using a MIG-style TB under Verilator will hit it.

### Suggested fix

Either treat `<= #(0) rhs` as a plain NBA (no coroutine), or insert a `co_await` somewhere on the outer loop so the scheduler yields between iterations. The current codegen makes the outer wrapper appear to be a `forever` loop in the source, which is incorrect for `always @(*)`.

### Workaround

Gate the offending always blocks behind a sim-only ifdef and skip them when the downstream signal sink is also gated.

---

## 2. `disable fork` codegens an infinite-spin coroutine wrapper

**Severity:** simulation hangs after the first `fork ... join_any; disable fork;` site is reached.

### Repro

```sv
module top;
  initial begin
    fork
      begin : a
        #100;
        $display("a done");
      end
      begin : b
        #1000000;
        $display("b done (timeout)");
      end
    join_any
    disable fork;
    $display("after disable fork");
    $finish;
  end
endmodule
```

Build with `--timing --binary`. The `$display "after disable fork"` never fires; "$display a done" prints, then process spins.

### Generated C++

Same shape as bug #1: the outer wrapper for the fork is generated as `while (1U) { call_inner_fork(); }` with no `co_await` to advance time or wait on the inner's completion event. When the inner branch terminates (after `disable fork`), control returns to the wrapper, which calls inner again immediately.

### Workaround

Replace `fork ... join_any; disable fork;` with a single polling loop that explicitly tracks the timeout counter. Verbose but yields cleanly:

```sv
begin : phase
    int timeout_cnt;
    bit completed;
    timeout_cnt = LIMIT;
    completed = 0;
    while (timeout_cnt > 0 && !completed) begin
        @(posedge clk);
        if (signal_to_wait) completed = 1;
        timeout_cnt--;
    end
end
```

---

## 3. `disable <fork-spawned-begin-label>` rejected at elab

**Severity:** elab error — must rewrite to use `disable fork` (which has bug #2).

### Repro

```sv
module top;
  initial begin : sim_control
    fork
      begin : a
        #100; $display("a done");
      end
      begin : b
        #1000000; $display("b done");
      end
    join_any
    disable a;   // <-- error
    disable b;   // <-- error
  end
endmodule
```

Verilator (5.028):
```
%Error-UNSUPPORTED: top.sv:9:5: disable isn't underneath a begin with name: 'a'
```

The `begin : a` IS reachable from the `disable a;` site (sibling within `sim_control`, fork branches are accessible by name from outside the fork). VCS, Xcelium, and the LRM all accept this. Verilator's restrictive scope resolution requires the `disable` to be under a `begin: <label>` ancestor, treating fork-spawned begins as unreachable from sibling code.

Combined with bug #2 (`disable fork` also broken), there is no working pattern for "wait for first to finish, kill the rest" under Verilator `--timing`. Both forms must be replaced with manual polling.

---

## 4. `force` on unpacked-array elements: VlUnpacked operator& / ~ doesn't compile

**Severity:** C++ compile error in generated code; can't `force` array elements.

### Repro

```sv
module sub;
  logic [63:0] reg_file [0:31];
endmodule

module top;
  sub u_sub();
  initial begin
    #1;
    force u_sub.reg_file[10] = 64'h0000_0000_0000_0000;
    #1;
    release u_sub.reg_file[10];
  end
endmodule
```

Verilator builds clean, but the C++ compile fails:

```
Vtop_top__DepSet_h*****__0.cpp:NN:13: error: no match for 'operator&' (operand types are
  'VlUnpacked<long unsigned int, 31>' and 'VlUnpacked<long unsigned int, 31>')

Vtop_top__DepSet_h*****__0.cpp:NN:16: error: no match for 'operator~' (operand type is
  'VlUnpacked<long unsigned int, 31>')
```

### Generated C++ pattern

Verilator emits a force-tracking expression that ANDs and inverts the entire array:

```cpp
vlSymsp->TOP__top__u_sub.reg_file[10U] =
    ((vlSymsp->TOP__top__u_sub.reg_file__VforceEn          // VlUnpacked<>
      & vlSymsp->TOP__top__u_sub.reg_file__VforceVal)      // VlUnpacked<>
     | ((~ vlSymsp->TOP__top__u_sub.reg_file__VforceEn)
        & vlSymsp->TOP__top__u_sub.reg_file))
    [10U];
```

`VlUnpacked` (the runtime type for SystemVerilog unpacked arrays) doesn't define `operator&`, `operator~`, or `operator|`. The codegen needs to either operate element-by-element or use a packed representation for the force-tracking shadow.

### Workaround

Skip the `force`/`release` under Verilator with `\`ifndef VERILATOR`. Drop the visibility into register state during sim — for us this meant Linux boot smoke that needs reg-file pre-injection only works under VCS.

---

## 5. `automatic int x = expr;` inside a fork-nested `for` triggers V3Task internal error

**Severity:** Verilator internal error (`Vassertion failed`); won't build.

### Repro

```sv
module top;
  logic [3:0] head;
  initial begin
    fork
      forever begin
        @(posedge head[0]);
        if (head[3]) begin
          for (int ri = 0; ri < 4; ri++) begin
            automatic int idx = (head + ri) % 16;
            $display("idx=%0d", idx);
          end
        end
      end
    join_none
  end
endmodule
```

Verilator:
```
%Error: Internal Error: top.sv:NN:NN: ../V3Task.cpp:124: No scope for var
```

### Workaround

Hoist the declaration out of the for-loop body (forfeits the `automatic` lifetime, which doesn't matter when the var is purely loop-local):

```sv
int idx;
for (int ri = 0; ri < 4; ri++) begin
    idx = (head + ri) % 16;
    $display("idx=%0d", idx);
end
```

---

## Adjacent rough edges (not blockers, but worth a mention)

- **Bitwise ops on unpacked arrays in `$display` / SIM_DEBUG-style code** generate the same `VlUnpacked operator&` errors as bug #4. We just disabled `+define+SIM_DEBUG` for the Verilator flow.
- **`repeat(N) @(posedge clk)` inside a fork branch** triggers a LIFETIME warning on the implicit `__Vrepeat` counter ("Process might outlive variable"). Replacing with `int cnt; cnt = N; while (cnt > 0) begin @(posedge clk); cnt--; end` works but is ugly.
- **Comments starting with `// Verilator:` are parsed as `verilator <pragma>` pragmas** and reported as `Unknown verilator comment:` errors. Easy to hit accidentally when documenting a Verilator-specific workaround. Should require a leading whitespace gate or a more specific pragma marker (e.g., `verilator_off`) so plain English comments aren't pragmas.
- **Picosecond timescales (`\`timescale 1ps/100fs`) under `--timing`** appear to slow the scheduler significantly even when total sim time is short. Coarsening with `--timescale-override 1ns/1ps` rescales literal delays incorrectly (they're constants in source units). A flag that ONLY changes the scheduler's internal precision without rewriting source-level delays would help simulate MIG-style PHY testbenches.

---

## Project context for the bug reports

- **Concordia-2:** RV64IMAC SoC with MIG DDR2 controller. https://github.com/mhammad059/Concordia-2
- **Triggering testbench:** `src/tb/tb_mig_top.sv` (MIG7-series style with PCB trace delays, DDR2 timing model, fork/join_any sim control).
- **Workarounds documented in:** `CLAUDE.md` Common Issue #27.
- **Verifies under VCS** (X-2025.06_Full64) without modifications, so the patterns are LRM-compliant.
