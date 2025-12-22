# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Concordia-2 is a RISC-V processor implementation featuring a 64-bit (RV64IMAC) pipelined core with out-of-order execution support. The design includes a Reorder Buffer (ROB), Load/Store Unit (LSU) with queue-based memory operations, and a complete SoC with peripherals connected via Wishbone bus.

## Build and Simulation

### VCS Simulation (Primary)
```bash
cd src
make                    # Build and run VCS simulation
make simv               # Build simulator only
make run_simv           # Run existing simulator
make simv_synth         # Build for post-synthesis simulation
make kill               # Kill running simulations
```

### Verilator Simulation
```bash
cd src
make -f verilator.mk           # Build and run Verilator simulation
make -f verilator.mk build_verilator_sim  # Build only
make -f verilator.mk run       # Run only
make -f verilator.mk clean     # Clean build artifacts
```

### Regression Testing
```bash
cd src
make -f c2.mk all              # Run full regression: build, simulate, trace, compare
make -f c2.mk run_sim          # Run test iterations
make -f c2.mk trace            # Generate core trace CSVs
make -f c2.mk compare          # Compare with Spike traces
make -f c2.mk only_compare     # Compare only (skip simulation)
make -f c2.mk summarize        # Generate summary report
```

Configure tests in `src/c2.mk`:
- `TEST_LIST`: Space-separated test names (default: `riscv_arithmetic_basic_test`)
- `ITER`: Number of iterations per test (default: 1)
- `TESTS_DIR`: Path to test binaries with `.mem` files

### JTAG Debugging
```bash
cd src
make simv              # Terminal 1: Build and run simulator
make openocd           # Terminal 2: Launch OpenOCD
make run_gdb           # Terminal 3: Launch GDB (edit GDB_ELF path in Makefile first)
```

## Architecture

### Core Pipeline (src/soc/core/)

The processor uses a 5-stage pipeline with out-of-order execution support:

1. **IF (Instruction Fetch)**: Fetches from instruction memory
2. **ID (Instruction Decode)**: Decodes and allocates ROB entries
3. **EXE (Execute)**: ALU, branch resolution, multiply/divide units
4. **MEM (Memory)**: LSU processes loads/stores from queues
5. **WB (Writeback)**: Completes instructions, updates ROB

**Key Files:**
- `rv64imac_top.sv`: Top-level core module
- `data_path.sv`: Main datapath (~1500 lines)
- `control_unit.sv`: Pipeline control and hazard handling
- `pipeline_controller.sv`: Stage control signals

### Reorder Buffer (ROB) (src/soc/core/rob/)

The ROB enables out-of-order execution with in-order commit:
- Default depth: 64 entries (configurable parameter)
- Tracks instruction completion, exceptions, and branch redirects
- Provides operand forwarding via rob_rs1_data/rob_rs2_data
- Commits instructions in program order
- Handles precise exceptions and trap returns

**Key Files:**
- `rob.sv`: Main reorder buffer logic
- `rst.sv`: Register status table for tracking ROB IDs

**Integration Points:**
- ID stage: Allocates ROB entries, checks for stalls
- EXE/MEM stages: Update completion status
- WB stage: Commits and deallocates entries
- LSU: Coordinates load/store commits

### Load/Store Unit (LSU) (src/soc/core/lsu/)

The LSU implements queue-based out-of-order memory operations:
- Load Queue: Depth 8 (configurable)
- Store Queue: Depth 8 (configurable)
- Store-to-load forwarding for memory disambiguation
- Handles misaligned accesses and byte selection
- Coordinates with ROB for in-order commit of stores

**Key Files:**
- `lsu.sv`: Top-level LSU module with load/store queues
- `load_unit.sv`: Load queue and completion logic
- `store_unit.sv`: Store queue, forwarding, and commit logic (~600 lines)
- `lsu_controller.sv`: Arbitration between loads and stores
- `load_bsel_decoder.sv`: Byte select generation for loads

**LSU Flow:**
1. MEM stage enqueues loads/stores into respective queues
2. LSU controller arbitrates between pending loads/stores
3. Load unit checks store queue for forwarding opportunities
4. Completed loads signal ROB immediately
5. Stores remain in queue until ROB commits them

### Forwarding and Hazards

The core implements extensive forwarding paths:
- Standard EXE→EXE, MEM→EXE, WB→EXE forwarding
- ROB-based forwarding for out-of-order results
- Multi-cycle multiply/divide forwarding
- Store-to-load forwarding within LSU

**Hazard Detection:**
- Load-use hazards (stalls for non-forwardable cases)
- ROB full stalls (backpressure to IF/ID)
- LSU queue full stalls
- Multiply/divide busy stalls

### Multiply/Divide Units

- **Multiply**: Multi-cycle operation with stage-by-stage forwarding (mul_rd_stage2, mul_rd_stage3, mul_rd_stage4)
- **Divide**: Iterative divider with busy/ready handshaking
- Both units integrate with ROB for completion signaling

### SoC Integration (src/soc/)

**Top-Level:**
- `soc_top.sv`: Integrates core, wishbone interconnect, and peripherals (~1000 lines)
- `nexys_a7_fpga_top.sv`: FPGA-specific top wrapper

**Wishbone Interconnect (src/soc/WishboneInterconnect/):**
- `wb_intercon.sv`: Address-based routing to peripherals
- `wishbone_controller.sv`: Core to Wishbone bridge
- Memory map defined by interconnect address decoding

**Peripherals (src/soc/uncore/):**
- GPIO: `gpio/gpio_top.sv`
- UART: `uart/uart_top.v`
- SPI: `spi/simple_spi.sv` (includes SPI flash controller)
- I2C: `i2c/rtl/i2c_master_top.v`
- CLINT: `clint/clint_top.sv` (timer interrupts)
- PLIC: `plic/plic_top.sv` (external interrupts)
- PTC: `ptc/ptc_top.v` (PWM timer)

**IO Multiplexing:**
- `io_mux.sv`: Multiplexes shared pins between peripherals based on `io_sel` register

### Debug System (src/soc/debug/)

RISC-V Debug Module with JTAG interface:
- `debug_top.sv`: Top-level debug wrapper
- `dtm.sv`: Debug Transport Module (JTAG)
- `dm.sv`: Debug Module (abstract commands, CSR access)
- Supports halt/resume, register access, memory access
- OpenOCD compatible via remote bitbang protocol (simulation)

**Debug Flow:**
1. OpenOCD connects via JTAG (SimJTAG for VCS simulation)
2. DM communicates with core via abstract register interface
3. Core responds to haltreq/resumereq signals
4. Debug FSM in `core_dbg_fsm.sv` manages core halt state

### Memory System

**Simulation Models:**
- `core/inst_mem.sv`: Instruction memory (SystemVerilog model)
- `core/data_mem.sv`: Data memory (SystemVerilog model)

**SRAM Integration:**
- `core/sram_32k_wrapper.sv`: Wrapper for TSMC SRAM (physical design)
- Controlled by `USE_SRAM` define

**Memory Interface:**
- 64-bit address and data paths
- Byte-level write selects (8-bit wsel for 64-bit data)
- Handshake via mem_ack/mem_err signals

### Crypto Extensions (Optional)

Enabled via `+define+crypto` and `+define+pqc`:
- **Crypto Unit (src/soc/core/crypto/):**
  - `crypto_unit.sv`: Top-level crypto execution unit
  - `aes_unit.sv`: AES encryption support
  - `crypto_bitmanip_lib.sv`: Bit manipulation instructions
- **PQC Unit (src/soc/core/pqc/):**
  - `pqc_top.sv`: Post-quantum cryptography accelerator
  - `montgomery.sv`: Montgomery multiplication
  - Verilog arithmetic modules (adder, subtractor, multiplier)

## Testbench and Verification

### Testbench Structure (src/tb/)

- `tb_top.sv`: Top-level testbench module
- `core_logger.sv`: Logs core instruction execution
- `tracer.sv`: Detailed instruction trace generation (enabled with `+define+tracer`)
- `SimJTAG.sv/cc`: JTAG simulation interface

**Test Directories:**
- `assembly_tests/`: Basic assembly tests (ALU, memory, interrupts, crypto)
- `jtag_tests/`: JTAG debug interface tests
- `drivers/`: Device driver tests (GPIO, SPI, UART)
- `blinky/`: Simple GPIO blinky test

### Trace-Based Verification

The regression flow compares core execution traces against Spike (RISC-V ISA simulator):

**Scripts (src/scripts/):**
- `core_log_to_trace_csv.py`: Converts core trace logs to CSV
- `instr_trace_compare.py`: Compares core vs. Spike instruction traces
- `regression_summary.py`: Generates pass/fail summary
- `spike_log_to_trace_csv.py`: Converts Spike logs to CSV
- `ovpsim_log_to_trace_csv.py`: Alternative ISS support

**Workflow:**
1. Run simulation → generates `trace_core_00000001.log`
2. Convert to CSV with instruction PC, opcode, operands
3. Compare with pre-generated Spike CSV traces
4. Identify first mismatch (if any)

### RISC-V DV Integration (riscv-dv/)

The repository includes Google's RISC-V DV framework for random instruction generation. See `riscv-dv/README.md` for usage.

## Compilation Defines

Key defines in `filelist.f` and `verilator.f`:

- `VCS_SIM`: VCS-specific simulation paths
- `VIVADO_SIM`: Vivado simulator compatibility
- `USE_SRAM`: Use TSMC SRAM instead of RTL memory models
- `tracer`: Enable detailed instruction tracing
- `crypto`: Enable cryptographic extensions
- `pqc`: Enable post-quantum crypto unit
- `JTAG`: Enable JTAG debug interface
- `POST_SYNTH` / `POST_ROUTE`: Post-synthesis/route simulation

## Working on LSU (Current Branch: LSU_exp)

The current branch focuses on LSU development. Recent commits show:
- Store-to-load forwarding fixes
- Queue management improvements
- ROB integration refinements
- Multiply unit forwarding fixes

**LSU Testing:**
- Use `riscv_mmu_stress_test` for memory ordering validation
- Check store-after-load forwarding in traces
- Monitor queue full stalls in waveforms

**Key LSU Signals to Debug:**
- `lsu_stall_o`: Pipeline stall due to LSU
- `load_hazard_o`: Load-use hazard detection
- `st_fwd_hit`: Store-to-load forwarding hit
- `lsu_rob_complete_o`: Load completion to ROB

## Common Issues and Gotchas

1. **64-bit Transition**: Many comments reference "changed to 64 bits" - this core was upgraded from RV32 to RV64. Be aware of legacy 32-bit assumptions in comments.

2. **ROB Integration**: Instructions complete out-of-order but commit in-order. Always check ROB state when debugging instruction flow.

3. **LSU Queue Depths**: Default 8-entry queues may fill under heavy memory traffic. Adjust `LOAD_QUEUE_DEPTH` and `STORE_QUEUE_DEPTH` parameters if needed.

4. **Forwarding Paths**: The core has complex forwarding including ROB-based, multi-stage multiply, and LSU store-to-load. Check all paths when debugging data hazards.

5. **Memory Alignment**: LSU handles misaligned accesses by adjusting byte selects. Check `load_bsel_decoder.sv` and `store_unit.sv` alignment logic.

6. **Debug Mode**: When core is halted via JTAG, normal pipeline flow is suspended. Check `core_halted` and `core_running` signals.

7. **Wishbone Timing**: Peripherals may take multiple cycles to respond. Check `mem_ack` and handle `stall_pipl` correctly.

## File Organization

```
src/
├── soc/
│   ├── core/           # Processor core
│   │   ├── lsu/        # Load/Store Unit
│   │   ├── rob/        # Reorder Buffer
│   │   ├── crypto/     # Crypto extensions
│   │   └── pqc/        # Post-quantum crypto
│   ├── uncore/         # Peripherals
│   │   ├── gpio/
│   │   ├── uart/
│   │   ├── spi/
│   │   ├── i2c/
│   │   ├── clint/      # Timer
│   │   └── plic/       # Interrupt controller
│   ├── debug/          # Debug module
│   ├── WishboneInterconnect/
│   ├── soc_top.sv
│   └── nexys_a7_fpga_top.sv
├── tb/                 # Testbenches and tests
├── scripts/            # Verification scripts
├── Makefile            # VCS build
├── c2.mk               # Regression framework
├── verilator.mk        # Verilator build
├── filelist.f          # VCS file list
└── verilator.f         # Verilator file list

riscv-dv/               # Google RISC-V DV framework
```
