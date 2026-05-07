// =============================================================================
// tb_mig_top.sv — Testbench for Concordia-2 SoC with MIG DDR2
// =============================================================================
// Replaces tb_top.sv for Vivado XSIM simulation with real MIG + DDR2 model.
// Generates MIG clocks (sys_clk 3077ps, clk_ref 200MHz), reset, DDR2 model,
// hex preloading via memory_write, and register file display.
// =============================================================================

`timescale 1ps/100fs

`ifdef tracer
    `include "tb/pkg.sv"
    `include "tb/tracer_pkg.sv"
    `include "tb/tracer.sv"
`endif

`define DUT_PATH DUT
`define DATA_PATH `DUT_PATH.rv64imac_core_inst.data_path_inst
`define CTRL_UNIT `DUT_PATH.rv64imac_core_inst.controller_inst

import cvw::*;

`include "soc/core/shared/BranchPredictorType.vh"
`include "soc/core/rv64gc/config.vh"
`include "soc/core/shared/config-shared.vh"
`include "soc/core/shared/parameter-defs.vh"

module tb_mig_top;

    // ========================================================================
    // DDR2 Parameters (must match sim_tb_top.v and ddr2_model_parameters.vh)
    // ========================================================================
    parameter BANK_WIDTH           = 3;
    parameter CK_WIDTH             = 1;
    parameter COL_WIDTH            = 10;
    parameter CS_WIDTH             = 1;
    parameter nCS_PER_RANK         = 1;
    parameter CKE_WIDTH            = 1;
    parameter DM_WIDTH             = 2;
    parameter DQ_WIDTH             = 16;
    parameter DQS_WIDTH            = 2;
    parameter ROW_WIDTH            = 13;
    parameter ODT_WIDTH            = 1;

    parameter CLKIN_PERIOD         = 3077;     // MIG sys_clk period in ps
    parameter REFCLK_FREQ          = 200.0;    // IODELAYCTRL ref clock MHz
    localparam real REFCLK_PERIOD  = (1000000.0/(2*REFCLK_FREQ)); // 2500 ps half-period
    parameter RESET_PERIOD         = 200000;   // Reset hold time in ps

    parameter MEMORY_WIDTH         = 16;
    localparam NUM_COMP            = DQ_WIDTH/MEMORY_WIDTH; // =1

    // PCB trace delays (set to 0 for simulation)
    localparam real TPROP_DQS      = 0.00;
    localparam real TPROP_DQS_RD   = 0.00;
    localparam real TPROP_PCB_CTRL = 0.00;
    localparam real TPROP_PCB_DATA = 0.00;
    localparam real TPROP_PCB_DATA_RD = 0.00;

    // SoC parameters
    parameter DMEM_DEPTH           = 8*256;
    parameter IMEM_DEPTH           = 32*256;
    parameter NO_OF_GPIO_PINS      = 32;

    // DDR2 BL_MAX and DQ_BITS for memory_write (from ddr2_model_parameters.vh, x1Gb x16)
    parameter BL_MAX               = 8;
    parameter DQ_BITS              = 16;
    parameter BA_BITS              = 3;
    parameter ROW_BITS             = 13;
    parameter COL_BITS             = 10;

    // ========================================================================
    // Clock and Reset Generation
    // ========================================================================
    reg sys_rst_n;
    reg sys_clk_i;
    reg clk_ref_i;

    wire sys_clk_p, sys_clk_n;
    wire clk_ref_p, clk_ref_n;
    wire sys_rst;

    initial begin
        sys_rst_n = 1'b0;
        #RESET_PERIOD;
        sys_rst_n = 1'b1;
    end

    // RST_ACT_LOW=1 in MIG config, so sys_rst active-low → pass through
    assign sys_rst = sys_rst_n;

    // MIG system clock (3077 ps period = ~325 MHz)
    initial sys_clk_i = 1'b0;
    always sys_clk_i = #(CLKIN_PERIOD/2.0) ~sys_clk_i;

    assign sys_clk_p =  sys_clk_i;
    assign sys_clk_n = ~sys_clk_i;

    // Reference clock (200 MHz for IODELAYCTRL)
    initial clk_ref_i = 1'b0;
    always clk_ref_i = #REFCLK_PERIOD ~clk_ref_i;

    assign clk_ref_p =  clk_ref_i;
    assign clk_ref_n = ~clk_ref_i;

    // ========================================================================
    // SoC-side clock: use MIG's ui_clk output
    // ========================================================================
    wire ui_clk;
    wire ui_clk_sync_rst;
    wire mmcm_locked;
    wire init_calib_complete;

    // SoC uses clk and reset_n — drive from MIG outputs
    wire soc_clk;
    wire soc_reset_n;
    assign soc_clk     = ui_clk;
    assign soc_reset_n = ~ui_clk_sync_rst & init_calib_complete;

    // ========================================================================
    // DDR2 Physical Wires
    // ========================================================================
    wire [DQ_WIDTH-1:0]   ddr2_dq_fpga;
    wire [DQS_WIDTH-1:0]  ddr2_dqs_p_fpga;
    wire [DQS_WIDTH-1:0]  ddr2_dqs_n_fpga;
    wire [ROW_WIDTH-1:0]  ddr2_addr_fpga;
    wire [BANK_WIDTH-1:0] ddr2_ba_fpga;
    wire                  ddr2_ras_n_fpga;
    wire                  ddr2_cas_n_fpga;
    wire                  ddr2_we_n_fpga;
    wire [CKE_WIDTH-1:0]  ddr2_cke_fpga;
    wire [CK_WIDTH-1:0]   ddr2_ck_p_fpga;
    wire [CK_WIDTH-1:0]   ddr2_ck_n_fpga;
    wire [(CS_WIDTH*nCS_PER_RANK)-1:0] ddr2_cs_n_fpga;
    wire [DM_WIDTH-1:0]   ddr2_dm_fpga;
    wire [ODT_WIDTH-1:0]  ddr2_odt_fpga;

    // DDR2 SDRAM side (after PCB trace delay)
    wire [DQ_WIDTH-1:0]   ddr2_dq_sdram;
    reg  [ROW_WIDTH-1:0]  ddr2_addr_sdram;
    reg  [BANK_WIDTH-1:0] ddr2_ba_sdram;
    reg                   ddr2_ras_n_sdram;
    reg                   ddr2_cas_n_sdram;
    reg                   ddr2_we_n_sdram;
    wire [(CS_WIDTH*nCS_PER_RANK)-1:0] ddr2_cs_n_sdram;
    wire [ODT_WIDTH-1:0]  ddr2_odt_sdram;
    reg  [CKE_WIDTH-1:0]  ddr2_cke_sdram;
    wire [DM_WIDTH-1:0]   ddr2_dm_sdram;
    wire [DQS_WIDTH-1:0]  ddr2_dqs_p_sdram;
    wire [DQS_WIDTH-1:0]  ddr2_dqs_n_sdram;
    reg  [CK_WIDTH-1:0]   ddr2_ck_p_sdram;
    reg  [CK_WIDTH-1:0]   ddr2_ck_n_sdram;

    reg [(CS_WIDTH*nCS_PER_RANK)-1:0] ddr2_cs_n_sdram_tmp;
    reg [DM_WIDTH-1:0]   ddr2_dm_sdram_tmp;
    reg [ODT_WIDTH-1:0]  ddr2_odt_sdram_tmp;

    // ========================================================================
    // SoC Signals
    // ========================================================================
    wire [NO_OF_GPIO_PINS-1:0] en_gpio;
    reg  [NO_OF_GPIO_PINS-1:0] i_gpio;
    wire [NO_OF_GPIO_PINS-1:0] o_gpio;
    wire O_UART_TX_PAD;
    reg  I_UART_RX_PAD;
    reg  I_TCK_PAD;
    reg  I_TMS_PAD;
    reg  I_TDI_PAD;
    wire O_TDO_PAD;

    // ========================================================================
    // DUT: soc_top with MIG DDR2 inside
    // ========================================================================
    soc_top #(
        .P(P),
        .DMEM_DEPTH(DMEM_DEPTH),
        .IMEM_DEPTH(IMEM_DEPTH)
    ) DUT (
        .clk            (soc_clk),
        .reset_n        (soc_reset_n),
        .i_gpio         (i_gpio),
        .o_gpio         (o_gpio),
        .en_gpio        (en_gpio),
        .o_uart1_tx     (O_UART_TX_PAD),
        .i_uart1_rx     (I_UART_RX_PAD),
        .tck_i          (I_TCK_PAD),
        .tdi_i          (I_TDI_PAD),
        .tms_i          (I_TMS_PAD),
        .tdo_o          (O_TDO_PAD),

        // DDR2 MIG ports
        .ddr2_dq        (ddr2_dq_fpga),
        .ddr2_dqs_p     (ddr2_dqs_p_fpga),
        .ddr2_dqs_n     (ddr2_dqs_n_fpga),
        .ddr2_addr      (ddr2_addr_fpga),
        .ddr2_ba        (ddr2_ba_fpga),
        .ddr2_ras_n     (ddr2_ras_n_fpga),
        .ddr2_cas_n     (ddr2_cas_n_fpga),
        .ddr2_we_n      (ddr2_we_n_fpga),
        .ddr2_ck_p      (ddr2_ck_p_fpga),
        .ddr2_ck_n      (ddr2_ck_n_fpga),
        .ddr2_cke       (ddr2_cke_fpga),
        .ddr2_cs_n      (ddr2_cs_n_fpga),
        .ddr2_dm        (ddr2_dm_fpga),
        .ddr2_odt       (ddr2_odt_fpga),

        .sys_clk_p      (sys_clk_p),
        .sys_clk_n      (sys_clk_n),
        .clk_ref_p      (clk_ref_p),
        .clk_ref_n      (clk_ref_n),
        .sys_rst        (sys_rst),

        .init_calib_complete (init_calib_complete),
        .ui_clk_o            (ui_clk),
        .ui_clk_sync_rst_o   (ui_clk_sync_rst),
        .mmcm_locked_o       (mmcm_locked)
    );

    // ========================================================================
    // PCB Trace Delays (from sim_tb_top.v, all 0 for simulation)
    // ========================================================================
    always @(*) begin
        ddr2_ck_p_sdram   <= #(TPROP_PCB_CTRL) ddr2_ck_p_fpga;
        ddr2_ck_n_sdram   <= #(TPROP_PCB_CTRL) ddr2_ck_n_fpga;
        ddr2_addr_sdram   <= #(TPROP_PCB_CTRL) ddr2_addr_fpga;
        ddr2_ba_sdram     <= #(TPROP_PCB_CTRL) ddr2_ba_fpga;
        ddr2_ras_n_sdram  <= #(TPROP_PCB_CTRL) ddr2_ras_n_fpga;
        ddr2_cas_n_sdram  <= #(TPROP_PCB_CTRL) ddr2_cas_n_fpga;
        ddr2_we_n_sdram   <= #(TPROP_PCB_CTRL) ddr2_we_n_fpga;
        ddr2_cke_sdram    <= #(TPROP_PCB_CTRL) ddr2_cke_fpga;
    end

    always @(*)
        ddr2_cs_n_sdram_tmp <= #(TPROP_PCB_CTRL) ddr2_cs_n_fpga;
    assign ddr2_cs_n_sdram = ddr2_cs_n_sdram_tmp;

    always @(*)
        ddr2_dm_sdram_tmp <= #(TPROP_PCB_DATA) ddr2_dm_fpga;
    assign ddr2_dm_sdram = ddr2_dm_sdram_tmp;

    always @(*)
        ddr2_odt_sdram_tmp <= #(TPROP_PCB_CTRL) ddr2_odt_fpga;
    assign ddr2_odt_sdram = ddr2_odt_sdram_tmp;

    // Bidirectional DQ/DQS with WireDelay
    genvar dqwd;
    generate
        for (dqwd = 1; dqwd < DQ_WIDTH; dqwd = dqwd+1) begin : dq_delay
            WireDelay #(
                .Delay_g    (TPROP_PCB_DATA),
                .Delay_rd   (TPROP_PCB_DATA_RD),
                .ERR_INSERT ("OFF")
            ) u_delay_dq (
                .A             (ddr2_dq_fpga[dqwd]),
                .B             (ddr2_dq_sdram[dqwd]),
                .reset         (sys_rst_n),
                .phy_init_done (init_calib_complete)
            );
        end
        // DQ[0] separate (for ECC error injection support)
        WireDelay #(
            .Delay_g    (TPROP_PCB_DATA),
            .Delay_rd   (TPROP_PCB_DATA_RD),
            .ERR_INSERT ("OFF")
        ) u_delay_dq_0 (
            .A             (ddr2_dq_fpga[0]),
            .B             (ddr2_dq_sdram[0]),
            .reset         (sys_rst_n),
            .phy_init_done (init_calib_complete)
        );
    endgenerate

    genvar dqswd;
    generate
        for (dqswd = 0; dqswd < DQS_WIDTH; dqswd = dqswd+1) begin : dqs_delay
            WireDelay #(
                .Delay_g    (TPROP_DQS),
                .Delay_rd   (TPROP_DQS_RD),
                .ERR_INSERT ("OFF")
            ) u_delay_dqs_p (
                .A             (ddr2_dqs_p_fpga[dqswd]),
                .B             (ddr2_dqs_p_sdram[dqswd]),
                .reset         (sys_rst_n),
                .phy_init_done (init_calib_complete)
            );

            WireDelay #(
                .Delay_g    (TPROP_DQS),
                .Delay_rd   (TPROP_DQS_RD),
                .ERR_INSERT ("OFF")
            ) u_delay_dqs_n (
                .A             (ddr2_dqs_n_fpga[dqswd]),
                .B             (ddr2_dqs_n_sdram[dqswd]),
                .reset         (sys_rst_n),
                .phy_init_done (init_calib_complete)
            );
        end
    endgenerate

    // ========================================================================
    // DDR2 Memory Model
    // ========================================================================
    genvar r, i;
    generate
        for (r = 0; r < CS_WIDTH; r = r + 1) begin: mem_rnk
            if (DQ_WIDTH/16) begin: mem
                for (i = 0; i < NUM_COMP; i = i + 1) begin: gen_mem
                    ddr2_model u_comp_ddr2 (
                        .ck      (ddr2_ck_p_sdram[0+(NUM_COMP*r)]),
                        .ck_n    (ddr2_ck_n_sdram[0+(NUM_COMP*r)]),
                        .cke     (ddr2_cke_sdram[0+(NUM_COMP*r)]),
                        .cs_n    (ddr2_cs_n_sdram[0+(NUM_COMP*r)]),
                        .ras_n   (ddr2_ras_n_sdram),
                        .cas_n   (ddr2_cas_n_sdram),
                        .we_n    (ddr2_we_n_sdram),
                        .dm_rdqs (ddr2_dm_sdram[(2*(i+1)-1):(2*i)]),
                        .ba      (ddr2_ba_sdram),
                        .addr    (ddr2_addr_sdram),
                        .dq      (ddr2_dq_sdram[16*(i+1)-1:16*(i)]),
                        .dqs     (ddr2_dqs_p_sdram[(2*(i+1)-1):(2*i)]),
                        .dqs_n   (ddr2_dqs_n_sdram[(2*(i+1)-1):(2*i)]),
                        .rdqs_n  (),
                        .odt     (ddr2_odt_sdram[0+(NUM_COMP*r)])
                    );
                end
            end
        end
    endgenerate

    // ========================================================================
    // Hex Preload into DDR2 Model via memory_write task
    // ========================================================================
    //
    // DDR2 model memory_write(bank, row, col, data[BL_MAX*DQ_BITS-1:0])
    // For x1Gb x16: BL_MAX=8, DQ_BITS=16, data = 128 bits = 16 bytes
    // addr = {bank, row, col}/BL_MAX
    //
    // MIG address mapping (BANK_ROW_COLUMN, x16 DDR2, 64-bit AXI):
    // AXI byte address → DDR2 address. With 16-bit DDR2, each byte address
    // increment of 2 is one column. BL=8 gives 16 bytes per burst.
    //
    // For linear preload: We write 16 bytes at a time into the DDR2 model.
    // The column advances by BL_MAX (8) each memory_write call.
    // With COL_WIDTH=10, there are 1024 columns. After 1024/8=128 writes,
    // we advance to the next row.
    //
    // memory_write address = sequential_index
    // where sequential_index = byte_offset / 16
    //
    // To decompose into {bank, row, col}:
    //   col = (sequential_index * BL_MAX) % (1 << COL_WIDTH)
    //       = (sequential_index * 8) & 10'h3FF
    //   Remaining = sequential_index / (1 << COL_WIDTH / BL_MAX)
    //             = sequential_index / 128
    //   row = remaining % (1 << ROW_WIDTH)
    //   bank = remaining / (1 << ROW_WIDTH)
    //
    // BANK_ROW_COLUMN means address increments go through columns first,
    // then rows, then banks. This matches the decomposition above.
    // ========================================================================

    // Temporary storage for hex data
    // NOTE: sized to match riscv-dv link.ld layout: .text @ 0x80000000, .data @ 0x80020000
    localparam int IMEM_BYTES_TB = 1 << 17;        // 128KB instruction space (max .text seen: ~67KB)
    localparam int DMEM_BYTES_TB = 1 << 15;        // 32KB data+bss+stacks
    localparam int DMEM_OFFSET   = 32'h20000;      // .data base = 0x80020000
    localparam int UNIFIED_MEM_BYTES = 1 << 18;    // 256KB total (covers text + gap + data/stacks)

    reg [7:0] initial_imem [0:IMEM_BYTES_TB-1];
    reg [7:0] initial_dmem [0:DMEM_BYTES_TB-1];
    reg [7:0] unified_mem  [0:UNIFIED_MEM_BYTES-1];

    // Task to preload hex files into DDR2 model
    task preload_ddr2;
        reg [BL_MAX*DQ_BITS-1:0] wr_data;  // 128 bits = 16 bytes
        reg [BA_BITS-1:0]  bank;
        reg [ROW_BITS-1:0] row;
        reg [COL_BITS-1:0] col;
        integer byte_addr;
        integer seq_idx;
        integer remaining;
        integer num_writes;
        integer w;
        integer b;
        begin
            // Load hex files
            $readmemh("tb/inst_formatted.hex", initial_imem);
            $readmemh("tb/data_formatted.hex", initial_dmem);

            // Zero-initialize
            for (int idx = 0; idx < UNIFIED_MEM_BYTES; idx++)
                unified_mem[idx] = 8'h00;

            // Copy instructions at offset 0x0 (AXI 0x80000000)
            for (int idx = 0; idx < IMEM_BYTES_TB; idx++)
                unified_mem[idx] = initial_imem[idx];

            // Copy data at DMEM_OFFSET (AXI 0x80020000 — matches riscv-dv link.ld)
            for (int idx = 0; idx < DMEM_BYTES_TB; idx++)
                unified_mem[DMEM_OFFSET + idx] = initial_dmem[idx];

            // Write to DDR2 model in 16-byte chunks
            num_writes = UNIFIED_MEM_BYTES / 16;  // 64K / 16 = 4096 writes

            for (w = 0; w < num_writes; w = w + 1) begin
                byte_addr = w * 16;

                // Pack 16 bytes into 128-bit wr_data (little-endian)
                // DDR2 memory_write stores BL_MAX beats of DQ_BITS
                // Beat 0 is the lowest DQ_BITS, which is the lowest address
                wr_data = 128'd0;
                for (b = 0; b < 16; b = b + 1) begin
                    wr_data[b*8 +: 8] = unified_mem[byte_addr + b];
                end

                // Decompose linear address into {bank, row, col}
                // col increments by BL_MAX per write
                // writes_per_row = (1 << COL_WIDTH) / BL_MAX = 1024/8 = 128
                seq_idx = w;
                col  = (seq_idx % ((1 << COL_WIDTH) / BL_MAX)) * BL_MAX;
                remaining = seq_idx / ((1 << COL_WIDTH) / BL_MAX);
                row  = remaining % (1 << ROW_BITS);
                bank = remaining / (1 << ROW_BITS);

                mem_rnk[0].mem.gen_mem[0].u_comp_ddr2.memory_write(bank, row, col, wr_data);
            end

            $display("[TB_MIG] DDR2 preload complete: %0d x 16-byte writes (%0d KB)",
                     num_writes, UNIFIED_MEM_BYTES/1024);

            // Display first few bytes for verification
            for (int a = 0; a < 55; a++)
                $display("[TB_MIG] MEM[%0d] = %h", a, unified_mem[a]);
        end
    endtask

    // ========================================================================
    // Boot-mode preload: stream a binary file directly to the DDR2 model at
    // a given offset (DDR2 base = AXI 0x80000000). Uses chunked $fread so we
    // don't need a giant unified_mem buffer for multi-MB files (kernel image,
    // initramfs, etc.). Address decomposition matches preload_ddr2.
    // ========================================================================
    task automatic preload_file(input string path, input int byte_base);
        int fd;
        int bytes_read;
        reg [7:0] chunk_buf [0:15];
        reg [BL_MAX*DQ_BITS-1:0] wr_data;
        int byte_addr;
        int seq_idx;
        int remaining;
        int b;
        int chunk_count;
        reg [BA_BITS-1:0]  bank;
        reg [ROW_BITS-1:0] row;
        reg [COL_BITS-1:0] col;
        begin
            fd = $fopen(path, "rb");
            if (fd == 0) begin
                $display("[TB_MIG] FATAL: cannot open boot file %s", path);
                $fatal;
            end
            byte_addr   = byte_base;
            chunk_count = 0;
            forever begin
                // Zero-fill chunk so a partial last read yields 0 padding.
                for (b = 0; b < 16; b++) chunk_buf[b] = 8'h00;
                bytes_read = $fread(chunk_buf, fd);
                if (bytes_read == 0) break;  // EOF

                // Pack 16 bytes (little-endian byte order — matches preload_ddr2).
                wr_data = '0;
                for (b = 0; b < 16; b++)
                    wr_data[b*8 +: 8] = chunk_buf[b];

                // Address decompose: same scheme as preload_ddr2.
                seq_idx   = byte_addr / 16;
                col       = (seq_idx % ((1 << COL_WIDTH) / BL_MAX)) * BL_MAX;
                remaining = seq_idx / ((1 << COL_WIDTH) / BL_MAX);
                row       = remaining % (1 << ROW_BITS);
                bank      = remaining / (1 << ROW_BITS);

                mem_rnk[0].mem.gen_mem[0].u_comp_ddr2.memory_write(bank, row, col, wr_data);
                byte_addr   += 16;
                chunk_count += 1;
                if (bytes_read < 16) break;  // last partial chunk
            end
            $fclose(fd);
            $display("[TB_MIG] preload %s -> DDR offset 0x%08h: %0d chunks (~%0d KB)",
                     path, byte_base, chunk_count, (chunk_count * 16) / 1024);
        end
    endtask

    // ========================================================================
    // Initialization sequence
    // ========================================================================
    initial begin
        I_UART_RX_PAD = 1'b1;
        I_TCK_PAD     = 1'b0;
        I_TMS_PAD     = 1'b0;
        I_TDI_PAD     = 1'b0;
        i_gpio        = '0;
        i_gpio[9]     = 1'b1;
    end

    // Plusarg-controlled boot mode. Pass +boot_image_dir=/abs/path to load
    // OpenSBI fw_jump + Linux Image-initramfs + DTB at the standard offsets
    // instead of the riscv-dv-style 256 KB inst/data hex pair.
    string  boot_image_dir;
    bit     boot_mode;

    initial boot_mode = $value$plusargs("boot_image_dir=%s", boot_image_dir);

    // OpenSBI's fw_jump expects: a0 = hartid (0), a1 = DTB physical address.
    // Renode's boot.resc sets these via SetRegister; do the equivalent in
    // simulation by forcing the regfile shortly after reset deasserts in
    // boot mode. We force-then-release on the next cycle so the core is free
    // to use the registers normally afterwards.
    initial begin
        if ($value$plusargs("boot_image_dir=%s", boot_image_dir)) begin
            wait(soc_reset_n === 1'b1);
            @(posedge ui_clk);
            force `DATA_PATH.reg_file_inst.reg_file[10] = 64'h0000_0000_0000_0000; // a0 = hartid
            force `DATA_PATH.reg_file_inst.reg_file[11] = 64'h0000_0000_87F0_0000; // a1 = DTB PA
            @(posedge ui_clk);
            release `DATA_PATH.reg_file_inst.reg_file[10];
            release `DATA_PATH.reg_file_inst.reg_file[11];
            $display("[TB_MIG] BOOT_MODE: a0=0 a1=0x87F00000 (DTB) injected after reset");
        end
    end

    // ====================================================================
    // PLIC source injection hook — Plan F A4 / B-series tests.
    // +plic_inject_source=N picks PLIC source 1..7 (1=ptc, ..., 7=uart2 per
    // soc_top.sv:1648 wire order). +plic_inject_at=cycles delays the
    // injection N cycles after soc_reset_n deasserts.
    // We force `gateway_pending[N]` for one cycle; the plic_core's ip_reg
    // ff samples and latches it into the persistent pending register.
    // After release the gateway resumes its normal value (0 for an idle
    // peripheral); the core sees mip.MEIP rise and traps to mtvec when
    // mie.MEIE+mstatus.MIE allow it. The handler claims+completes, which
    // clears ip_reg through the normal claim path.
    // ====================================================================
    int plic_inject_src, plic_inject_at;
    logic [7:1] plic_inject_mask;
    bit plic_inject_have_src, plic_inject_have_at;
    initial begin
        plic_inject_have_src = $value$plusargs("plic_inject_source=%d", plic_inject_src);
        plic_inject_have_at  = $value$plusargs("plic_inject_at=%d",     plic_inject_at);
        $display("[TB_MIG] plic_inject probe: have_src=%b src=%0d  have_at=%b at=%0d",
                 plic_inject_have_src, plic_inject_src, plic_inject_have_at, plic_inject_at);
        if (plic_inject_have_src && plic_inject_have_at) begin
            plic_inject_mask = '0;
            plic_inject_mask[plic_inject_src] = 1'b1;
            wait (soc_reset_n === 1'b1);
            repeat (plic_inject_at) @(posedge ui_clk);
            force DUT.plic_inst.gateway_pending = plic_inject_mask;
            @(posedge ui_clk);
            release DUT.plic_inst.gateway_pending;
            $display("[TB_MIG] PLIC source %0d injected after %0d cycles",
                     plic_inject_src, plic_inject_at);
        end
    end

    // ====================================================================
    // PLIC state monitor — print transitions on irq_o[0] (M-context) and
    // dump ip_reg / max_id when irq_o[0] rises. Active in any test; only
    // produces output when PLIC actually reports an IRQ.
    // ====================================================================
    logic plic_irq0_prev;
    initial plic_irq0_prev = 1'b0;
    always @(posedge ui_clk) begin
        automatic logic irq0_now = DUT.plic_inst.core_i.irq_o[0];
        if (irq0_now && !plic_irq0_prev) begin
            $display("[TB_PLIC] @t=%0t irq_o[0] RISE: ip_reg=%b en_reg[0]=%b max_id[0]=%0d max_priority[0]=%0d thr[0]=%0d",
                     $time,
                     DUT.plic_inst.core_i.ip_reg,
                     DUT.plic_inst.core_i.en_reg[0],
                     DUT.plic_inst.core_i.max_id[0],
                     DUT.plic_inst.core_i.max_priority[0],
                     DUT.plic_inst.core_i.thr_reg[0]);
        end else if (!irq0_now && plic_irq0_prev) begin
            $display("[TB_PLIC] @t=%0t irq_o[0] FALL: ip_reg=%b en_reg[0]=%b",
                     $time,
                     DUT.plic_inst.core_i.ip_reg,
                     DUT.plic_inst.core_i.en_reg[0]);
        end
        plic_irq0_prev <= irq0_now;
    end

    // ====================================================================
    // UART TX monitor — print every byte the core writes to the UART THR
    // register (offset 0 of the UART16550 at 0x20000000). Hook is at the
    // wishbone interconnect output to the UART so we see the data after
    // address-decode + byte-swizzle have already run. Only fires on a
    // completed wishbone transfer (cyc & stb & we & ack & sel[0]) with
    // adr[3:0]==0 (THR / RBR), so it ignores writes to LCR/IER/etc.
    // Active in any mode (boot or test) — no extra plusarg needed; Plan E
    // tests don't touch UART so they get no spurious output.
    // ====================================================================
    always @(posedge ui_clk) begin
        if (DUT.wb_m2s_uart1_cyc && DUT.wb_m2s_uart1_stb &&
            DUT.wb_m2s_uart1_we  && DUT.wb_s2m_uart1_ack &&
            (DUT.wb_m2s_uart1_adr[3:0] == 4'h0) &&
            DUT.wb_m2s_uart1_sel[0]) begin
            $write("%c", DUT.wb_m2s_uart1_dat[7:0]);
            $fflush();
            // Also tag in the simlog with a known prefix for `grep -E '^\[UART\]'`
            // recovery; keep the raw write so terminal-style emission works.
        end
    end

    // Preload DDR2 memory before calibration starts (at time 0)
    // The memory_write task writes directly to the model's internal array,
    // it doesn't need the DDR2 protocol to be active.
    initial begin
        #1;  // Small delay to let model initialize
        if (boot_mode) begin
            $display("[TB_MIG] BOOT_MODE: loading from %s", boot_image_dir);
            // OpenSBI fw_jump @ DDR offset 0x00000000 (= AXI 0x80000000)
            preload_file({boot_image_dir, "/fw_jump.bin"},                 32'h0000_0000);
            // Linux kernel + embedded initramfs @ DDR offset 0x00200000 (= AXI 0x80200000)
            preload_file({boot_image_dir, "/Image-initramfs-my-soc.bin"},  32'h0020_0000);
            // Flat device tree @ DDR offset 0x07F00000 (= AXI 0x87F00000)
            preload_file({boot_image_dir, "/my-soc-custom.dtb"},           32'h07F0_0000);
        end else begin
            preload_ddr2();
        end
    end

    // ========================================================================
    // Tracer Instance (generates trace_core_00000001.log)
    // ========================================================================
    `ifdef tracer
        tracer tracer_inst (
            .clk_i(ui_clk),
            .rst_ni(soc_reset_n),
            .hart_id_i(1),
            .rvfi_insn_t(`DATA_PATH.rvfi_insn),
            .rvfi_rs1_addr_t(`DATA_PATH.rvfi_rs1_addr),
            .rvfi_rs2_addr_t(`DATA_PATH.rvfi_rs2_addr),
            .rvfi_rs3_addr_t(),
            .rvfi_rs3_rdata_t(),
            .rvfi_mem_rmask(),
            .rvfi_mem_wmask(),
            .rvfi_rs1_rdata_t(`DATA_PATH.rvfi_rs1_rdata),
            .rvfi_rs2_rdata_t(`DATA_PATH.rvfi_rs2_rdata),
            .rvfi_rd_addr_t  (`DATA_PATH.rvfi_rd_addr),
            .rvfi_rd_wdata_t (`DATA_PATH.rvfi_rd_wdata),
            .rvfi_pc_rdata_t (`DATA_PATH.rvfi_pc_rdata),
            .rvfi_pc_wdata_t (`DATA_PATH.rvfi_pc_wdata),
            .rvfi_mem_addr   (`DATA_PATH.rvfi_mem_addr),
            .rvfi_mem_wdata  (`DATA_PATH.rvfi_mem_wdata),
            .rvfi_mem_rdata  (`DATA_PATH.rvfi_mem_rdata),
            .rvfi_valid( (`DATA_PATH.rvfi_valid) && ~&`DATA_PATH.rvfi_pc_rdata[31:12])
        );
    `endif

    // ========================================================================
    // Simulation Control & Register Display
    // ========================================================================
    initial begin : sim_control
        // Wait for calibration
        fork
            begin : wait_calib
                wait (init_calib_complete);
                $display("[TB_MIG] ============================================");
                $display("[TB_MIG] MIG Calibration Complete at time %0t", $time);
                $display("[TB_MIG] ============================================");
            end
            begin : calib_timeout
                #1000000000;  // 1ms timeout
                if (!init_calib_complete) begin
                    $display("[TB_MIG] ERROR: Calibration did not complete within 1ms");
                    $finish;
                end
            end
        join_any
        disable calib_timeout;
        disable wait_calib;

        // Re-preload DDR2 model to fix calibration corruption
        // MIG calibration writes test patterns (9999,3333,7777...) to bank 0, row 0.
        // In boot mode, re-stream the boot files (not the riscv-dv 256 KB unified
        // hex pair, which would clobber the OpenSBI image with stale test code).
        $display("[TB_MIG] Re-preloading DDR2 after calibration to fix corruption...");
        if (boot_mode) begin
            preload_file({boot_image_dir, "/fw_jump.bin"},                 32'h0000_0000);
            preload_file({boot_image_dir, "/Image-initramfs-my-soc.bin"},  32'h0020_0000);
            preload_file({boot_image_dir, "/my-soc-custom.dtb"},           32'h07F0_0000);
        end else begin
            preload_ddr2();
        end
        $display("[TB_MIG] Re-preload complete");

        // Monitor first N committed instructions
        fork
            begin : early_monitor
                integer mon_count;
                mon_count = 0;
                forever begin
                    @(posedge ui_clk);
                    if (`DATA_PATH.rvfi_valid) begin
                        $display("[TB_MIG] COMMIT #%0d: PC=%h INSN=%h RD=%0d WDATA=%h",
                                 mon_count,
                                 `DATA_PATH.rvfi_pc_rdata,
                                 `DATA_PATH.rvfi_insn,
                                 `DATA_PATH.rvfi_rd_addr,
                                 `DATA_PATH.rvfi_rd_wdata);
                        mon_count = mon_count + 1;
                        if (mon_count >= 50) disable early_monitor;
                    end
                end
            end
        join_none

        // ========== DEBUG: Monitor uncached AXI transactions ==========
        fork
            begin : uc_axi_monitor
                forever begin
                    @(posedge ui_clk);
                    // Monitor uncached AXI write
                    if (`DATA_PATH.uncached_axi_awvalid_o && `DATA_PATH.uncached_axi_awready_i)
                        $display("[UC_AXI] t=%0t AW handshake: addr=%h", $time, `DATA_PATH.uncached_axi_awaddr_o);
                    if (`DATA_PATH.uncached_axi_wvalid_o && `DATA_PATH.uncached_axi_wready_i)
                        $display("[UC_AXI] t=%0t W handshake: data=%h strb=%h", $time, `DATA_PATH.uncached_axi_wdata_o, `DATA_PATH.uncached_axi_wstrb_o);
                    if (`DATA_PATH.uncached_axi_bvalid_i && `DATA_PATH.uncached_axi_bready_o)
                        $display("[UC_AXI] t=%0t B response: resp=%b", $time, `DATA_PATH.uncached_axi_bresp_i);
                    // Monitor uncached AXI read
                    if (`DATA_PATH.uncached_axi_arvalid_o && `DATA_PATH.uncached_axi_arready_i)
                        $display("[UC_AXI] t=%0t AR handshake: addr=%h", $time, `DATA_PATH.uncached_axi_araddr_o);
                    if (`DATA_PATH.uncached_axi_rvalid_i && `DATA_PATH.uncached_axi_rready_o)
                        $display("[UC_AXI] t=%0t R response: data=%h resp=%b", $time, `DATA_PATH.uncached_axi_rdata_i, `DATA_PATH.uncached_axi_rresp_i);
                    // Monitor FSM state
                    if (`DATA_PATH.uncached_rd_req || `DATA_PATH.uncached_wr_req)
                        $display("[UC_AXI] t=%0t UC req: rd=%b wr=%b cacheable=%b addr=%h state=%0d",
                                 $time, `DATA_PATH.uncached_rd_req, `DATA_PATH.uncached_wr_req,
                                 `DATA_PATH.is_dcacheable, `DATA_PATH.mem_addr_mem[31:0],
                                 `DATA_PATH.uc_state_q);
                end
            end
        join_none

        // ---- Per-cycle SIM_DEBUG monitors (ported from tb_top.sv) ----
`ifdef SIM_DEBUG
        fork
            begin : sim_debug_monitor
                integer trap_countdown;
                integer stall_cycles;
                integer stall_print_next;
                integer cycle_count;
                trap_countdown   = 0;
                stall_cycles     = 0;
                stall_print_next = 0;
                cycle_count      = 0;
                // Wait until core is out of reset
                wait(soc_reset_n === 1'b1);
                forever @(posedge ui_clk) begin
                    cycle_count = cycle_count + 1;

                    if (`DATA_PATH.exception_mem)
                        $display("DBG @%0t cyc=%0d: exception_mem! code=%0d pc=%h rob_id=%0d | entry_pc=%h entry_valid=%b entry_exc=%b",
                            $time, cycle_count, `DATA_PATH.e_code_mem, `DATA_PATH.current_pc_mem, `DATA_PATH.rob_id_mem,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_id_mem].pc,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_id_mem].valid,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_id_mem].exception);

                    if (`DATA_PATH.commit_exception)
                        $display("DBG @%0t cyc=%0d: commit_exception! code=%0d pc=%h rob_head_pc=%h commit_mtval=%h",
                            $time, cycle_count, `DATA_PATH.commit_exception_code, `DATA_PATH.commit_exception_pc,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].pc, `DATA_PATH.commit_mtval);

                    if (`DATA_PATH.trap)
                        $display("DBG @%0t cyc=%0d: TRAP fired! trap_pc=%h tvec=%h cinst_pc=%h",
                            $time, cycle_count, `DATA_PATH.trap_pc, `DATA_PATH.tvec, `DATA_PATH.commit_exception_pc);

                    if (`DATA_PATH.trap) trap_countdown = 10;
                    if (trap_countdown > 0) begin
                        $display("DBG @%0t cyc=%0d: POST-TRAP[%0d] mepc=%h fetch_pc=%h | rob h=%0d t=%0d n=%0d full=%b empty=%b | head_v=%b head_c=%b head_e=%b | trap=%b no_jump=%b",
                            $time, cycle_count, trap_countdown,
                            `DATA_PATH.csr_file_inst.mepc_reg, `DATA_PATH.current_pc_if,
                            `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.tail, `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.rob_stall, `DATA_PATH.rob_empty,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].valid,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].complete,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].exception,
                            `DATA_PATH.trap, `DATA_PATH.no_jump);
                        trap_countdown = trap_countdown - 1;
                    end

                    if (`DATA_PATH.lsu_inst.store_unit_inst.do_enq)
                        $display("ST_ENQ @cyc=%0d: comp_cnt=%0d->%0d rob_id=%0d pc_mem=%h rob_valid=%b rob_is_store=%b rob_head=%0d rob_n=%0d flush_stale=%b",
                            cycle_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count + 1,
                            `DATA_PATH.lsu_inst.store_unit_inst.st_rob_id_i,
                            `DATA_PATH.current_pc_mem,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.lsu_inst.store_unit_inst.st_rob_id_i].valid,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.lsu_inst.store_unit_inst.st_rob_id_i].is_store,
                            `DATA_PATH.rob_inst.head,
                            `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.flush_stale_mem);

                    if (`DATA_PATH.lsu_inst.store_unit_inst.do_commit_move)
                        $display("ST_COMMIT @cyc=%0d: comp_cnt=%0d->%0d rob_id=%0d",
                            cycle_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count - 1,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_q_head_rob_id);

                    if (`DATA_PATH.lsu_inst.store_unit_inst.flush_i && `DATA_PATH.lsu_inst.store_unit_inst.comp_count > 0)
                        $display("COMP_FLUSH @cyc=%0d: flush_i=%b trap_i=%b comp_cnt=%0d flush_cnt=%0d flush_rob_id=%0d rob_head=%0d",
                            cycle_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.flush_i,
                            `DATA_PATH.lsu_inst.store_unit_inst.trap_i,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_flush_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.flush_rob_id_i,
                            `DATA_PATH.lsu_inst.store_unit_inst.rob_head_i);

                    if ((`DATA_PATH.rob_inst.flush_rst || `DATA_PATH.trap) && `DATA_PATH.rob_inst.num_entries > 0)
                        $display("ROB_FLUSH @cyc=%0d: flush_rst=%b trap=%b rob_n=%0d rob_head=%0d rob_tail=%0d rob_id_mem=%0d comp_cnt=%0d next_pc=%h",
                            cycle_count,
                            `DATA_PATH.rob_inst.flush_rst, `DATA_PATH.trap,
                            `DATA_PATH.rob_inst.num_entries, `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.tail,
                            `DATA_PATH.rob_id_mem,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.pc_jump_mem);

                    if (`DATA_PATH.rob_inst.commit && (`DATA_PATH.lsu_inst.store_unit_inst.comp_count > 0 || `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].is_store))
                        $display("ROB_CMT @cyc=%0d: head=%0d is_store=%b commit_store=%b complete=%b exception=%b comp_cnt=%0d comp_head_rob=%0d rob_n=%0d",
                            cycle_count,
                            `DATA_PATH.rob_inst.head,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].is_store,
                            `DATA_PATH.rob_inst.commit_store,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].complete,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].exception,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_q[`DATA_PATH.lsu_inst.store_unit_inst.comp_head_ptr].rob_id,
                            `DATA_PATH.rob_inst.num_entries);

                    if (`DATA_PATH.rob_inst.num_entries == 0 && `DATA_PATH.lsu_inst.store_unit_inst.comp_count > 0)
                        $display("ROB_EMPTY_COMPQ @cyc=%0d: comp_cnt=%0d flush_rst=%b trap=%b commit=%b",
                            cycle_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.rob_inst.flush_rst, `DATA_PATH.trap, `DATA_PATH.rob_inst.commit);

                    if (`DATA_PATH.rob_inst.num_entries == 1 && (`DATA_PATH.rob_inst.commit || `DATA_PATH.trap))
                        $display("ROB_GOING_EMPTY @cyc=%0d: head=%0d is_store=%b complete=%b exception=%b commit=%b commit_store=%b trap=%b flush_rst=%b lsu_comp=%b comp_cnt=%0d",
                            cycle_count,
                            `DATA_PATH.rob_inst.head,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].is_store,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].complete,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].exception,
                            `DATA_PATH.rob_inst.commit, `DATA_PATH.rob_inst.commit_store,
                            `DATA_PATH.trap, `DATA_PATH.rob_inst.flush_rst,
                            `DATA_PATH.lsu_inst.lsu_st_comp_valid_o,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count);

                    if (`DATA_PATH.flush_stale_mem && `DATA_PATH.lsu_inst.mem_write_i == 0 && `DATA_PATH.mem_write_req_mem)
                        $display("FLUSH_STALE_BLOCKED @cyc=%0d: pc_mem=%h rob_id=%0d",
                            cycle_count, `DATA_PATH.current_pc_mem, `DATA_PATH.rob_id_mem);

                    if (`DATA_PATH.rob_inst.num_entries == 0 && stall_cycles == 0)
                        $display("ROB_EMPTY @cyc=%0d: comp_cnt=%0d flush_rst=%b trap=%b pc_sel_mem=%b exception_mem=%b pc_mem=%h",
                            cycle_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.rob_inst.flush_rst, `DATA_PATH.trap,
                            `DATA_PATH.rob_inst.pc_sel_mem, `DATA_PATH.rob_inst.exception_mem,
                            `DATA_PATH.current_pc_mem);

                    if (`DATA_PATH.lsu_stall && stall_cycles == 0)
                        $display("LSU_STALL_START @cyc=%0d: mem_write_i=%b st_ready=%b comp_cnt=%0d rob_n=%0d trap=%b pc_mem=%h",
                            cycle_count,
                            `DATA_PATH.lsu_inst.mem_write_i, `DATA_PATH.lsu_inst.st_ready,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.rob_inst.num_entries, `DATA_PATH.trap,
                            `DATA_PATH.current_pc_mem);

                    if (`DATA_PATH.rob_inst.commit) begin
                        stall_cycles     = 0;
                        stall_print_next = 0;
                    end else
                        stall_cycles = stall_cycles + 1;

                    if (stall_cycles > 100 && cycle_count >= stall_print_next) begin
                        $display("STALL @cyc=%0d stall_for=%0d: if_id=%b rob_empty=%b rob_n=%0d fetch_pc=%h | lsu=%b mul=%b div=%b icache=%b atomic=%b rob_stall_id=%b load_haz=%b exception_inflight=%b",
                            cycle_count, stall_cycles,
                            `DATA_PATH.if_id_reg_en, `DATA_PATH.rob_empty, `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.current_pc_if,
                            `DATA_PATH.lsu_stall, `CTRL_UNIT.mul_hazard, `CTRL_UNIT.div_hazard,
                            `CTRL_UNIT.icache_stall, `DATA_PATH.atomic_unit_stall,
                            `DATA_PATH.rob_stall_id, `DATA_PATH.load_hazard,
                            `DATA_PATH.exception_inflight);
                        if (`DATA_PATH.lsu_stall)
                            $display("  LSU_DETAIL: mem_read_i=%b ld_ready=%b mem_write_i=%b st_ready=%b amo_active=%b amo_at_head=%b ld_has_entry=%b | ld_in_prog=%b st_in_prog=%b comm_empty=%b amo_state=%0d | ld_full=%b txn_in_prog=%b mem_to_reg=%b st_comp_full=%b",
                                `DATA_PATH.lsu_inst.mem_read_i, `DATA_PATH.lsu_inst.ld_ready,
                                `DATA_PATH.lsu_inst.mem_write_i, `DATA_PATH.lsu_inst.st_ready,
                                `DATA_PATH.lsu_inst.amo_active, `DATA_PATH.lsu_inst.ld_is_amo,
                                `DATA_PATH.lsu_inst.ld_has_entry,
                                `DATA_PATH.lsu_inst.load_in_progress, `DATA_PATH.lsu_inst.store_in_progress,
                                `DATA_PATH.lsu_inst.lsu_controller_inst.comm_empty_i,
                                `DATA_PATH.lsu_inst.lsu_controller_inst.amo_state,
                                `DATA_PATH.lsu_inst.load_unit_inst.full_o,
                                `DATA_PATH.lsu_inst.lsu_controller_inst.transaction_in_progress,
                                `DATA_PATH.mem_to_reg_req_mem,
                                `DATA_PATH.lsu_inst.store_unit_inst.comp_full);
                        // Bypass/direct path debug for store-commit deadlock
                        if (`DATA_PATH.lsu_stall && `DATA_PATH.lsu_inst.mem_write_i && `DATA_PATH.lsu_inst.store_unit_inst.comp_full)
                            $display("  BYPASS_DBG: mem_rob_id=%0d rob_head=%0d direct_valid=%b commit_store=%b bypass_direct=%b commit_slot_found=%b commit_rob_id_i=%0d comp_cnt=%0d",
                                `DATA_PATH.rob_id_mem,
                                `DATA_PATH.rob_inst.head,
                                `DATA_PATH.lsu_inst.lsu_st_direct_valid_o,
                                `DATA_PATH.commit_store,
                                `DATA_PATH.lsu_inst.store_unit_inst.bypass_direct,
                                `DATA_PATH.lsu_inst.store_unit_inst.commit_slot_found,
                                `DATA_PATH.lsu_inst.store_unit_inst.commit_rob_id_i,
                                `DATA_PATH.lsu_inst.store_unit_inst.comp_count);
                        if (`DATA_PATH.rob_stall_id && !`DATA_PATH.rob_stall) begin
                            for (int ri = 0; ri < 3; ri++) begin
                                automatic int idx = (`DATA_PATH.rob_inst.head + ri) % 32;
                                $display("  ROB_STUCK[%0d] id=%0d: valid=%b complete=%b is_store=%b exception=%b pc=%h",
                                    ri, idx,
                                    `DATA_PATH.rob_inst.rob_entries[idx].valid,
                                    `DATA_PATH.rob_inst.rob_entries[idx].complete,
                                    `DATA_PATH.rob_inst.rob_entries[idx].is_store,
                                    `DATA_PATH.rob_inst.rob_entries[idx].exception,
                                    `DATA_PATH.rob_inst.rob_entries[idx].pc);
                            end
                            $display("  CSR_STALL: csr_inst_id=%b rob_empty=%b rob_read_stall=%b",
                                `DATA_PATH.csr_inst_id, `DATA_PATH.rob_empty, `DATA_PATH.rob_read_stall);
                            $display("  STORE_UNIT: comp_cnt=%0d comm_cnt=%0d lsu_rob_id=%0d lsu_st_comp_valid=%b commit_store=%b",
                                `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                                `DATA_PATH.lsu_inst.store_unit_inst.comm_count,
                                `DATA_PATH.lsu_inst.lsu_rob_id_o,
                                `DATA_PATH.lsu_inst.lsu_st_comp_valid_o,
                                `DATA_PATH.commit_store);
                        end
                        // ROB_FULL_STUCK: diagnose deadlock when ROB stays full for >1k cycles.
                        // The existing ROB_STUCK gate (rob_stall_id && !rob_stall) never fires when
                        // rob_n==DEPTH because rob_stall=rob_full=1 then.
                        if (`DATA_PATH.rob_inst.num_entries == 32) begin
                            for (int ri = 0; ri < 4; ri++) begin
                                automatic int idx = (`DATA_PATH.rob_inst.head + ri) % 32;
                                $display("  ROB_FULL_STUCK[%0d] id=%0d: valid=%b complete=%b is_store=%b is_atomic=%b exception=%b reg_write=%b rd=%0d pc=%h",
                                    ri, idx,
                                    `DATA_PATH.rob_inst.rob_entries[idx].valid,
                                    `DATA_PATH.rob_inst.rob_entries[idx].complete,
                                    `DATA_PATH.rob_inst.rob_entries[idx].is_store,
                                    `DATA_PATH.rob_inst.rob_entries[idx].is_atomic,
                                    `DATA_PATH.rob_inst.rob_entries[idx].exception,
                                    `DATA_PATH.rob_inst.rob_entries[idx].reg_write,
                                    `DATA_PATH.rob_inst.rob_entries[idx].rd,
                                    `DATA_PATH.rob_inst.rob_entries[idx].pc);
                            end
                            $display("  LSU_FULL: ld_has_entry=%b ld_full=%b ld_rob=%0d ld_addr=%h | st_has_entry=%b comp_cnt=%0d comm_cnt=%0d | ld_in_prog=%b st_in_prog=%b amo_state=%0d | mem_read=%b mem_write=%b lsu_stall=%b mem_ack=%b",
                                `DATA_PATH.lsu_inst.ld_has_entry,
                                `DATA_PATH.lsu_inst.load_unit_inst.full_o,
                                `DATA_PATH.lsu_inst.ld_rob_id_o,
                                `DATA_PATH.lsu_inst.ld_addr_o,
                                `DATA_PATH.lsu_inst.st_has_entry,
                                `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                                `DATA_PATH.lsu_inst.store_unit_inst.comm_count,
                                `DATA_PATH.lsu_inst.load_in_progress,
                                `DATA_PATH.lsu_inst.store_in_progress,
                                `DATA_PATH.lsu_inst.lsu_controller_inst.amo_state,
                                `DATA_PATH.lsu_inst.mem_read_i,
                                `DATA_PATH.lsu_inst.mem_write_i,
                                `DATA_PATH.lsu_stall,
                                `DATA_PATH.lsu_inst.mem_ack_mem_i);
                            $display("  MEM_STAGE: rob_id_mem=%0d mem_pc=%h mem_to_reg_req=%b mem_write_req=%b is_atomic_mem=%b ld_misalign_raw=%b st_misalign_raw=%b zicclsm_suppress=%b mem_stage_cacheable=%b | load_addr_malign=%b load_access_fault=%b store_amo_addr_malign=%b store_amo_access_fault=%b flush_stale_mem=%b exception_mem=%b inst_valid_mem=%b",
                                `DATA_PATH.rob_id_mem,
                                `DATA_PATH.current_pc_mem,
                                `DATA_PATH.mem_to_reg_req_mem,
                                `DATA_PATH.mem_write_req_mem,
                                `DATA_PATH.is_atomic_mem,
                                `DATA_PATH.ld_misalign_raw,
                                `DATA_PATH.st_misalign_raw,
                                `DATA_PATH.zicclsm_suppress,
                                `DATA_PATH.mem_stage_cacheable,
                                `DATA_PATH.load_addr_malign_mem,
                                `DATA_PATH.load_access_fault_mem,
                                `DATA_PATH.store_amo_addr_malign_mem,
                                `DATA_PATH.store_amo_access_fault_mem,
                                `DATA_PATH.flush_stale_mem,
                                `DATA_PATH.exception_mem,
                                `DATA_PATH.inst_valid_mem);
                        end
                        stall_print_next = cycle_count + 1000;
                    end

                    // Periodic PC monitor: fire every 20 cycles after cycle 121700
                    if (cycle_count > 121700 && (cycle_count % 20) == 0)
                        $display("PC_MON @cyc=%0d: fetch_pc=%h mem_pc=%h if_id=%b lsu=%b amo_active=%b icache=%b atomic=%b rob_n=%0d comp_cnt=%0d | ar_state=%0d fifo_empty=%b inflight_v=%b inflight_addr=%h | m_arv=%b m_arr=%b m_rv=%b m_rr=%b m_rl=%b | ic_state=%0d redir_pend=%b redir_now=%b",
                            cycle_count,
                            `DATA_PATH.current_pc_if,
                            `DATA_PATH.current_pc_mem,
                            `DATA_PATH.if_id_reg_en,
                            `DATA_PATH.lsu_stall,
                            `DATA_PATH.lsu_inst.amo_active,
                            `CTRL_UNIT.icache_stall,
                            `DATA_PATH.atomic_unit_stall,
                            `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            DUT.u_id_adapter.ar_state_q,
                            DUT.u_id_adapter.ar_fifo_empty,
                            DUT.u_id_adapter.inflight_valid_q,
                            DUT.u_id_adapter.inflight_addr_q,
                            DUT.u_id_adapter.m_arvalid,
                            DUT.u_id_adapter.m_arready,
                            DUT.u_id_adapter.m_rvalid,
                            DUT.u_id_adapter.m_rready,
                            DUT.u_id_adapter.m_rlast,
                            DUT.rv64imac_core_inst.ic_state_q,
                            DUT.rv64imac_core_inst.redirect_pending_q,
                            DUT.rv64imac_core_inst.redirect_now);

                    // LOST_LOAD: a load is in MEM but mem_read_i is 0 with no exception.
                    // Also catch the corresponding store case. Limited to test code region.
                    if (`DATA_PATH.inst_valid_mem &&
                        (`DATA_PATH.mem_to_reg_req_mem || `DATA_PATH.mem_write_req_mem) &&
                        !`DATA_PATH.lsu_inst.mem_read_i && !`DATA_PATH.lsu_inst.mem_write_i &&
                        !`DATA_PATH.exception_mem &&
                        `DATA_PATH.current_pc_mem[63:32] == 32'h0 &&
                        `DATA_PATH.current_pc_mem[31:28] == 4'h8)
                        $display("LOST_OP @cyc=%0d: pc_mem=%h rob_id=%0d mem_to_reg=%b mem_write=%b is_amo=%b | malign_ld=%b malign_st=%b acc_ld=%b acc_st=%b zicclsm=%b cacheable=%b flush_stale=%b ld_mis=%b st_mis=%b",
                            cycle_count,
                            `DATA_PATH.current_pc_mem,
                            `DATA_PATH.rob_id_mem,
                            `DATA_PATH.mem_to_reg_req_mem,
                            `DATA_PATH.mem_write_req_mem,
                            `DATA_PATH.is_atomic_mem,
                            `DATA_PATH.load_addr_malign_mem,
                            `DATA_PATH.store_amo_addr_malign_mem,
                            `DATA_PATH.load_access_fault_mem,
                            `DATA_PATH.store_amo_access_fault_mem,
                            `DATA_PATH.zicclsm_suppress,
                            `DATA_PATH.mem_stage_cacheable,
                            `DATA_PATH.flush_stale_mem,
                            `DATA_PATH.ld_misalign_raw,
                            `DATA_PATH.st_misalign_raw);

                    if (`DATA_PATH.exception_mem || `DATA_PATH.commit_exception || `DATA_PATH.trap)
                        $display("DBG cyc=%0d: rob head=%0d tail=%0d entries=%0d rob_full=%b | head_valid=%b head_complete=%b head_exception=%b | dont_trap=%b no_jump=%b",
                            cycle_count,
                            `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.tail, `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.rob_stall,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].valid,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].complete,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].exception,
                            `DATA_PATH.dont_trap, `DATA_PATH.no_jump);

                    // Use rob_inst's pre-truncated 5-bit *_rob_dist wires
                    // instead of recomputing the subtraction inline. Inline
                    // would widen the subtraction to 6 bits (the width of
                    // num_entries on the < RHS), wrapping differently than
                    // the 5-bit rtl guard at rob.sv:295-299 — firing this
                    // print on every normal completion where rob_id < head
                    // numerically (post-wrap).
                    if (`DATA_PATH.rob_inst.mul_complete &&
                        !((`DATA_PATH.rob_inst.mul_rob_dist < `DATA_PATH.rob_inst.num_entries) &&
                          `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.mul_rob_id].valid &&
                          !`DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.mul_rob_id].complete))
                        $display("STALE_MUL_BLOCKED @cyc=%0d: mul_rob_id=%0d head=%0d tail=%0d entries=%0d valid=%b complete=%b",
                            cycle_count, `DATA_PATH.rob_inst.mul_rob_id,
                            `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.tail, `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.mul_rob_id].valid,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.mul_rob_id].complete);

                    if (`DATA_PATH.rob_inst.div_complete &&
                        !((`DATA_PATH.rob_inst.div_rob_dist < `DATA_PATH.rob_inst.num_entries) &&
                          `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.div_rob_id].valid &&
                          !`DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.div_rob_id].complete))
                        $display("STALE_DIV_BLOCKED @cyc=%0d: div_rob_id=%0d head=%0d tail=%0d entries=%0d valid=%b complete=%b",
                            cycle_count, `DATA_PATH.rob_inst.div_rob_id,
                            `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.tail, `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.div_rob_id].valid,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.div_rob_id].complete);
                end
            end
        join_none
`endif // SIM_DEBUG

        // Wait for test completion (ecall) or timeout
        // riscv-dv tests end with ecall instruction.
        // NOTE: ROB has a port width bug (exception_code_mem is 1-bit instead of 6-bit),
        // so commit_exception_code never reaches 11. Instead, detect ecall via the
        // pipeline ecall signal (exe_mem_bus_o.ecall / ecall_mem) which pulses when
        // ecall reaches the memory stage.
        fork
            begin : wait_ecall
                // Wait until reset is done and core starts
                wait(soc_reset_n === 1'b1);
                // Sample ecall_mem on clock edges to avoid posedge delta-cycle issues
                // (ecall_mem is combinationally driven from exe_mem pipeline register)
                forever @(posedge ui_clk) if (`DATA_PATH.ecall_mem) break;
                @(posedge ui_clk);
                $display("[TB_MIG] ============================================");
                $display("[TB_MIG] Test ECALL detected at time %0t", $time);
                $display("[TB_MIG] ============================================");
                // Drain wait: ecall reaching MEM does NOT mean it has retired.
                // In-flight multi-cycle ops (esp. div_unit, up to ~64 iter on
                // 64-bit signed operands) may still be computing. Without this
                // wait, a div in flight gets cut off mid-compute, ROB head
                // wedges on the in-flight div, and ecall (younger in ROB)
                // can't retire — test reports FAILED even though the hardware
                // would have passed cleanly given a few more cycles.
                //
                // We wait for `trap` to fire — that's the actual signal that
                // the ecall (the only un-retired exception in ROB at this
                // point) has reached the head and traps. Cap at 2000 ui_clk
                // cycles as a safety net; the outer sim_timeout fork (2M
                // cycles) is the ultimate net for genuine hangs.
                fork : drain_grace
                    begin : wait_trap
                        forever @(posedge ui_clk) if (`DATA_PATH.trap) break;
                        $display("[TB_MIG] ECALL trap fired at time %0t", $time);
                    end
                    begin : drain_cap
                        repeat(2000) @(posedge ui_clk);
                        $display("[TB_MIG] WARNING: 2000-cycle drain cap hit without trap — pipeline may be stuck");
                    end
                join_any
                disable drain_grace;
            end
            begin : sim_timeout
                // Safety timeout. 2M cycles default covers full riscv-dv tests
                // (amo/ebreak ~17k-23k instructions × ~10 cycles/instr at the core's
                // typical IPC ~0.10 with DDR2 MIG + ROB_DEPTH=32 + LSU queues=4).
                // Override with `+sim_timeout=N` for boot runs (Linux boot needs
                // tens of millions of cycles).
                int sim_to_cycles;
                if (!$value$plusargs("sim_timeout=%d", sim_to_cycles))
                    sim_to_cycles = 2_000_000;
                repeat(sim_to_cycles) @(posedge ui_clk);
                $display("[TB_MIG] WARNING: Simulation timeout reached (%0d cycles)", sim_to_cycles);
            end
        join_any
        disable wait_ecall;
        disable sim_timeout;

        // Display register file
        $display("[TB_MIG] ============================================");
        $display("[TB_MIG] Register File Contents:");
        $display("[TB_MIG] ============================================");
        for (int i = 0; i < 32; i++) begin
            $display("reg_file[%02d] = 0x%016h", i, `DATA_PATH.reg_file_inst.reg_file[i]);
        end

        $finish;
    end

    // ========================================================================
    // Waveform dump (disabled for speed — enable with +define+DUMP_VCD)
    // ========================================================================
`ifdef DUMP_VCD
    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, DUT.rv64imac_core_inst);
    end
`endif

`ifdef AXI_DEBUG_MON
    // ========================================================================
    // AXI Debug Monitors - watch crossbar→adapter transactions
    // ========================================================================

    // Monitor adapter FIFO pop — what decision was made for each entry
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.u_id_adapter.ar_fifo_pop && !DUT.u_id_adapter.ar_fifo_empty)
            $display("[AXI_MON] t=%0t FIFO_POP: addr=0x%08h id=%0d len=%0d is_x=%0b is_dup=%0b discard=%0b inflight={v=%0b addr=0x%08h id=%0d}",
                     $time, DUT.u_id_adapter.fifo_ar_addr,
                     DUT.u_id_adapter.fifo_ar_id, DUT.u_id_adapter.fifo_ar_len,
                     DUT.u_id_adapter.fifo_is_x_addr,
                     DUT.u_id_adapter.fifo_is_dup,
                     DUT.u_id_adapter.fifo_needs_discard,
                     DUT.u_id_adapter.inflight_valid_q,
                     DUT.u_id_adapter.inflight_addr_q,
                     DUT.u_id_adapter.inflight_id_q);
    end

    // Monitor adapter state transitions
    reg [1:0] prev_ar_state;
    always @(posedge ui_clk) begin
        prev_ar_state <= DUT.u_id_adapter.ar_state_q;
        if (init_calib_complete && DUT.u_id_adapter.ar_state_q != prev_ar_state)
            $display("[AXI_MON] t=%0t AR_STATE: %0d → %0d (m_arv=%0b m_arr=%0b s_rv=%0b s_rr=%0b m_rlast=%0b)",
                     $time, prev_ar_state, DUT.u_id_adapter.ar_state_q,
                     DUT.u_id_adapter.m_arvalid, DUT.u_id_adapter.m_arready,
                     DUT.u_id_adapter.s_rvalid, DUT.u_id_adapter.s_rready,
                     DUT.u_id_adapter.m_rlast);
    end

    // Monitor crossbar RAM AR output (what the crossbar sends to adapter)
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.ram_arvalid)
            $display("[AXI_MON] t=%0t XBAR_RAM_AR: arv=%0b arr=%0b addr=0x%08h id=%0d",
                     $time, DUT.ram_arvalid,
                     DUT.u_id_adapter.s_arready,
                     DUT.ram_araddr, DUT.ram_arid);
    end

    // Monitor AR (Read Address) channel - crossbar side (s_ar)
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.u_id_adapter.s_arvalid && DUT.u_id_adapter.s_arready)
            $display("[AXI_MON] t=%0t AR_IN:  addr=0x%08h id=%0d len=%0d (crossbar→adapter) fifo_full=%0b",
                     $time, DUT.u_id_adapter.s_araddr,
                     DUT.u_id_adapter.s_arid, DUT.u_id_adapter.s_arlen,
                     DUT.u_id_adapter.ar_fifo_full);
    end

    // Monitor AR (Read Address) channel - MIG side (m_ar)
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.u_id_adapter.m_arvalid && DUT.u_id_adapter.m_arready)
            $display("[AXI_MON] t=%0t AR_MIG: addr=0x%08h id=%0d len=%0d (adapter→MIG) state=%0d",
                     $time, DUT.u_id_adapter.m_araddr,
                     DUT.u_id_adapter.m_arid, DUT.u_id_adapter.m_arlen,
                     DUT.u_id_adapter.ar_state_q);
    end

    // Monitor duplicate/X-address detection (now silently discarded, no fake R)
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.u_id_adapter.ar_state_q == 2'd0 && !DUT.u_id_adapter.ar_fifo_empty) begin
            if (DUT.u_id_adapter.fifo_needs_discard)
                $display("[AXI_MON] t=%0t AR_DISCARD: Duplicate/X AR silently discarded! addr=0x%08h id=%0d (is_x=%0b is_dup=%0b)",
                         $time, DUT.u_id_adapter.fifo_ar_addr,
                         DUT.u_id_adapter.fifo_ar_id,
                         DUT.u_id_adapter.fifo_is_x_addr,
                         DUT.u_id_adapter.fifo_is_dup);
        end
    end

    // Monitor R (Read Data) channel
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.u_id_adapter.s_rvalid && DUT.u_id_adapter.s_rready)
            $display("[AXI_MON] t=%0t R:  data=0x%016h id=%0d resp=%0d last=%0b",
                     $time, DUT.u_id_adapter.s_rdata, DUT.u_id_adapter.s_rid,
                     DUT.u_id_adapter.s_rresp, DUT.u_id_adapter.s_rlast);
    end

    // Monitor AW (Write Address) channel
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.u_id_adapter.s_awvalid && DUT.u_id_adapter.s_awready)
            $display("[AXI_MON] t=%0t AW: addr=0x%08h → MIG addr=0x%08h id=%0d len=%0d",
                     $time, DUT.u_id_adapter.s_awaddr, DUT.u_id_adapter.m_awaddr,
                     DUT.u_id_adapter.s_awid, DUT.u_id_adapter.s_awlen);
    end

    // Monitor SoC reset (one-shot)
    reg soc_reset_n_prev;
    always @(posedge ui_clk) begin
        soc_reset_n_prev <= soc_reset_n;
        if (soc_reset_n === 1'b1 && soc_reset_n_prev === 1'b0)
            $display("[TB_MIG] t=%0t SoC reset deasserted (soc_reset_n=1)", $time);
    end

    // Monitor IFU slave port AR (crossbar input)
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.axi_intercon.axi_xbar.slv_ports_req_i[0].ar_valid)
            $display("[XBAR_IFU_AR] t=%0t arv=%0b arr=%0b addr=0x%08h id=%0d",
                $time,
                DUT.axi_intercon.axi_xbar.slv_ports_req_i[0].ar_valid,
                DUT.axi_intercon.axi_xbar.slv_ports_resp_o[0].ar_ready,
                DUT.axi_intercon.axi_xbar.slv_ports_req_i[0].ar.addr,
                DUT.axi_intercon.axi_xbar.slv_ports_req_i[0].ar.id);
    end

    // Monitor IFU R response (crossbar output to IFU)
    always @(posedge ui_clk) begin
        if (init_calib_complete &&
            DUT.axi_intercon.axi_xbar.slv_ports_resp_o[0].r_valid &&
            DUT.axi_intercon.axi_xbar.slv_ports_req_i[0].r_ready)
            $display("[XBAR_IFU_R] t=%0t rid=%0d data=0x%016h last=%0b resp=%0d",
                $time,
                DUT.axi_intercon.axi_xbar.slv_ports_resp_o[0].r.id,
                DUT.axi_intercon.axi_xbar.slv_ports_resp_o[0].r.data,
                DUT.axi_intercon.axi_xbar.slv_ports_resp_o[0].r.last,
                DUT.axi_intercon.axi_xbar.slv_ports_resp_o[0].r.resp);
    end

    // Monitor LSU R response (crossbar output to LSU) 
    always @(posedge ui_clk) begin
        if (init_calib_complete &&
            DUT.axi_intercon.axi_xbar.slv_ports_resp_o[1].r_valid &&
            DUT.axi_intercon.axi_xbar.slv_ports_req_i[1].r_ready)
            $display("[XBAR_LSU_R] t=%0t rid=%0d data=0x%016h last=%0b resp=%0d",
                $time,
                DUT.axi_intercon.axi_xbar.slv_ports_resp_o[1].r.id,
                DUT.axi_intercon.axi_xbar.slv_ports_resp_o[1].r.data,
                DUT.axi_intercon.axi_xbar.slv_ports_resp_o[1].r.last,
                DUT.axi_intercon.axi_xbar.slv_ports_resp_o[1].r.resp);
    end

    // ====================================================================
    // D-Cache / LSU debug monitors
    // ====================================================================

    // Monitor D-Cache AXI AR (dcache → crossbar LSU port)
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.dcache_axi_arvalid_o)
            $display("[DCACHE_AR] t=%0t arvalid=%0b arready=%0b araddr=0x%08h arid=%0d arlen=%0d",
                     $time, DUT.dcache_axi_arvalid_o, DUT.dcache_axi_arready_i,
                     DUT.dcache_axi_araddr_o, DUT.dcache_axi_arid_o, DUT.dcache_axi_arlen_o);
    end

    // Monitor D-Cache AXI AW (dcache writes → crossbar LSU port)
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.dcache_axi_awvalid_o)
            $display("[DCACHE_AW] t=%0t awvalid=%0b awready=%0b awaddr=0x%08h awid=%0d awlen=%0d",
                     $time, DUT.dcache_axi_awvalid_o, DUT.dcache_axi_awready_i,
                     DUT.dcache_axi_awaddr_o, DUT.dcache_axi_awid_o, DUT.dcache_axi_awlen_o);
    end

    // Monitor core mem read/write requests entering the dcache path (limited)
    integer core_mem_cnt;
    always @(posedge ui_clk) begin
        if (!init_calib_complete) core_mem_cnt <= 0;
        else if (`DATA_PATH.core_mem_read || `DATA_PATH.core_mem_write) begin
            core_mem_cnt <= core_mem_cnt + 1;
            if (core_mem_cnt < 5 || (core_mem_cnt % 500 == 0))
                $display("[CORE_MEM] t=%0t cnt=%0d core_mem_read=%0b core_mem_write=%0b addr=0x%016h dcache_rd_gated=%0b dcache_wr_gated=0x%02h DTLBMissM=%0b sel_hptw=%0b dcache_accept=%0b dcache_ack=%0b",
                         $time, core_mem_cnt, `DATA_PATH.core_mem_read, `DATA_PATH.core_mem_write,
                         `DATA_PATH.mem_addr_mem, `DATA_PATH.dcache_rd_gated,
                         `DATA_PATH.dcache_wr_gated, `DATA_PATH.DTLBMissM,
                         `DATA_PATH.sel_hptw, `DATA_PATH.dcache_cpu_accept_o,
                         `DATA_PATH.dcache_ack_o);
        end
    end

    // Monitor the dcache L2 cache core VIPT internal state
    reg [3:0] prev_l2_state;
    always @(posedge ui_clk) begin
        prev_l2_state <= `DATA_PATH.dcache_inst.u_core.state_q;
        if (init_calib_complete && `DATA_PATH.dcache_inst.u_core.state_q != prev_l2_state)
            $display("[DCACHE_L2] t=%0t l2_state: %0d -> %0d rd_m_q=%0b wr_m_q=0x%02h tag_hit=%0b evict=%0b addr_m=0x%08h paddr_m=0x%08h",
                     $time, prev_l2_state, `DATA_PATH.dcache_inst.u_core.state_q,
                     `DATA_PATH.dcache_inst.u_core.inport_rd_m_q,
                     `DATA_PATH.dcache_inst.u_core.inport_wr_m_q,
                     `DATA_PATH.dcache_inst.u_core.tag_hit_any_m_w,
                     `DATA_PATH.dcache_inst.u_core.evict_way_w,
                     `DATA_PATH.dcache_inst.u_core.inport_addr_m_q,
                     `DATA_PATH.dcache_inst.u_core.inport_paddr_m_q);
    end

    // Monitor dcache wrapper FSM in data_path
    reg [1:0] prev_dp_state;
    always @(posedge ui_clk) begin
        prev_dp_state <= `DATA_PATH.state_q;
        if (init_calib_complete && `DATA_PATH.state_q != prev_dp_state)
            $display("[DCACHE_WRAP] t=%0t dp_state: %0d -> %0d dummy_ack=%0b hptw_req_active=%0b lsu_stall=%0b",
                     $time, prev_dp_state, `DATA_PATH.state_q,
                     `DATA_PATH.dummy_ack, `DATA_PATH.hptw_req_active,
                     `DATA_PATH.lsu_stall);
    end

    // Continuous dcache internal state monitor
    integer dc_cyc_cnt;
    always @(posedge ui_clk) begin
        if (!init_calib_complete)
            dc_cyc_cnt <= 0;
        else begin
            dc_cyc_cnt <= dc_cyc_cnt + 1;
            if (dc_cyc_cnt < 50 || (dc_cyc_cnt % 500 == 0) || 
                (`DATA_PATH.dcache_inst.u_core.inport_rd_m_q) ||
                (`DATA_PATH.dcache_inst.u_core.state_q != 4'd3)) begin // Not STATE_LOOKUP
                $display("[DC_DBG] cyc=%0d l2st=%0d ram0[0]=%b ram_rd0_q=%b addr0_i=%b clk1=%b rst1=%b wr1=%b addr1=%b",
                         dc_cyc_cnt,
                         `DATA_PATH.dcache_inst.u_core.state_q,
                         `DATA_PATH.dcache_inst.u_core.u_tag0.ram[0],
                         `DATA_PATH.dcache_inst.u_core.u_tag0.ram_read0_q,
                         `DATA_PATH.dcache_inst.u_core.u_tag0.addr0_i,
                         `DATA_PATH.dcache_inst.u_core.u_tag0.clk1_i,
                         `DATA_PATH.dcache_inst.u_core.u_tag0.rst1_i,
                         `DATA_PATH.dcache_inst.u_core.u_tag0.wr1_i,
                         `DATA_PATH.dcache_inst.u_core.u_tag0.addr1_i);
            end
        end
    end
`endif // AXI_DEBUG_MON

endmodule
