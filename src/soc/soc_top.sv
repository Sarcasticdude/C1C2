`ifndef SOC
    `ifndef PD_BUILD
        `ifdef VCS_SIM
            `include "pads/tpz018nv_270a/tpz018nv.v"
            `include "soc/sram/tsmc_32k_rtl.v"
            `include "soc/sram/tsmc_8k_rtl.v"
            `include "soc/rom/tsmc_rom_1k_rtl.v"
            `include "S25fl128s/model/s25fl128s.v"
        `endif
    `endif
`endif


// Added a comment
module soc_top import cvw::*; #(
    parameter cvw_t P,
    parameter DMEM_DEPTH = 8*256,
    parameter IMEM_DEPTH = 32*256,  
    parameter NO_OF_GPIO_PINS = 32,
    parameter NO_OF_SHARED_PINS = 15
) (
    input logic clk, 
    input logic reset_n,
        
    // gpio signals
    input  logic [NO_OF_GPIO_PINS - 1:0] i_gpio, 
    output logic [NO_OF_GPIO_PINS - 1:0] o_gpio,
    output logic [NO_OF_GPIO_PINS - 1:0] en_gpio,
    
    // uart signal
    output logic        o_uart1_tx,
    input logic         i_uart1_rx
    
`ifndef USE_FPGA_JTAG
    , 
    input logic tck_i,
    input logic tdi_i,
    input logic tms_i,
    output logic tdo_o
`endif

`ifdef USE_MIG_DDR2
    // DDR2 physical interface (directly to DDR2 model in testbench)
    ,
    inout  wire [15:0]  ddr2_dq,
    inout  wire [1:0]   ddr2_dqs_p,
    inout  wire [1:0]   ddr2_dqs_n,
    output wire [12:0]  ddr2_addr,
    output wire [2:0]   ddr2_ba,
    output wire         ddr2_ras_n,
    output wire         ddr2_cas_n,
    output wire         ddr2_we_n,
    output wire [0:0]   ddr2_ck_p,
    output wire [0:0]   ddr2_ck_n,
    output wire [0:0]   ddr2_cke,
    output wire [0:0]   ddr2_cs_n,
    output wire [1:0]   ddr2_dm,
    output wire [0:0]   ddr2_odt,

    // MIG system interface — stock Nexys A7-100T board preset (Vivado 2018.2
    // board_files/nexys-a7-100t/D.0/1.3/mig.prj) with two project-specific
    // tweaks: ReferenceClock=Use System Clock (MIG self-generates IDELAYCTRL
    // 200 MHz ref from sys_clk_i internally — no clk_ref_i pin) and
    // UIExtraClocks=0 (drops the downstream MMCM that's otherwise unstable
    // with our pll_clk3 retarget). See Common Issues #29 and #30.
    input  wire         sys_clk_i,
    input  wire         sys_rst,

    // MIG status
    output wire         init_calib_complete,
    output wire         ui_clk_o,
    output wire         ui_clk_sync_rst_o,
    output wire         mmcm_locked_o
`endif
);


    // spi signals to the spi-flash
    logic       o_flash_sclk;     // serial clock output
    logic [1:0] o_flash_cs_n;     // slave select (active low)
    logic       o_flash_mosi;     // MasterOut SlaveIN
    logic       i_flash_miso;     // MasterIn SlaveOut 

    // spi signals to the spi-2
    logic       o_sclk;     // serial clock output
    logic [1:0] o_cs_n;     // slave select (active low)
    logic       o_mosi;     // MasterOut SlaveIN
    logic       i_miso;     // MasterIn SlaveOut    


    // i2c signals 
    logic         i_scl;
    logic        o_scl;
    logic        o_scl_oen;
    logic         i_sda;
    logic        o_sda;
    logic        o_sda_oen;

    //  ptc signals 
    logic pwm_pad_o;

    // uart 2 signals 
    logic        o_uart2_tx;
    logic        i_uart2_rx;

    logic [NO_OF_GPIO_PINS - 1:0] i_gpio_;
    logic [NO_OF_GPIO_PINS - 1:0] o_gpio_;
    logic [NO_OF_GPIO_PINS - 1:0] en_gpio_;

    // ============================================
    //                    IO MUX
    // ============================================   
       
    logic [NO_OF_SHARED_PINS- 1:0] io_sel; 
    logic pwm_padoen_o;

    io_mux #(
        .NO_OF_SHARED_PINS  (NO_OF_SHARED_PINS),
        .NO_OF_GPIO_PINS    (NO_OF_GPIO_PINS)
    ) io_mux_instance (
        // Control
        .io_sel           (io_sel),

        // SPI Flash
        .o_flash_sclk     (o_flash_sclk),
        .o_flash_cs_n     (o_flash_cs_n),
        .o_flash_mosi     (o_flash_mosi),
        .i_flash_miso     (i_flash_miso),

        // SPI2
        .o_sclk           (o_sclk),
        .o_cs_n           (o_cs_n),
        .o_mosi           (o_mosi),
        .i_miso           (i_miso),

        // I2C
        .i_scl            (i_scl),
        .o_scl            (o_scl),
        .o_scl_oen        (o_scl_oen),
        .i_sda            (i_sda),
        .o_sda            (o_sda),
        .o_sda_oen        (o_sda_oen),

        // PTC
        .pwm_pad_o        (pwm_pad_o),
        .pwm_padoen_o     (pwm_padoen_o),

        // UART 2
        .o_uart2_tx       (o_uart2_tx),
        .i_uart2_rx       (i_uart2_rx),

        // GPIO core <-> pad mux
        .i_gpio_          (i_gpio_),
        .o_gpio_          (o_gpio_),
        .en_gpio_         (en_gpio_),

        // GPIO <-> actual pads
        .i_gpio           (i_gpio),
        .o_gpio           (o_gpio),
        .en_gpio          (en_gpio)
    );



    // Debug Signals 
    logic core_resumeack;
    logic core_running;
    logic core_halted;

    logic dbg_haltreq;
    logic dbg_resumereq;
    logic dbg_ndmreset;

    logic        dbg_ar_en;
    logic        dbg_ar_wr;
    logic [15:0] dbg_ar_ad;
    logic        dbg_ar_done;
    logic [63:0] dbg_ar_di;                     // changed to 64 bits
    logic [63:0] dbg_ar_do;                     // changed to 64 bits

    logic        dbg_am_en;
    logic        dbg_am_wr;
    logic [2:0]  dbg_am_st;
    logic [31:0] dbg_am_ad;
    logic [63:0] dbg_am_di;                     // changed to 64 bits
    logic [63:0] dbg_am_do;                     // changed to 64 bits
    logic        dbg_am_done;


    // Memory bus signals
    logic [63:0] mem_addr_mem;                  // even though this is 64 bits but we will be using the lower 32 bits as our address space is not that big!
    logic [63:0] mem_wdata_mem;                 // changed to 64 bits
    logic        mem_write_mem;
    logic [2:0]  mem_op_mem;
    logic [63:0] mem_rdata_mem;                 // changed to 64 bits
    logic        mem_read_mem;
    logic [7:0]  mem_wsel_mem;
    logic        mem_ack_mem;
    logic        mem_err_mem;

    logic stall_pipl;
    // Tie off legacy mem bus inputs to core (no longer used - peripheral access is via uncached AXI)
    assign mem_rdata_mem = 64'b0;
    assign mem_ack_mem   = 1'b0;
    assign mem_err_mem   = 1'b0;
    assign stall_pipl    = 1'b0;

    logic [63:0] current_pc;                    // pc becomes 64 bit wide
    logic [31:0] inst;                          // inst remains 32
    logic sel_boot_rom, sel_boot_rom_ff;

    logic [63:0] imem_addr;                     // changed to 64 bits

`ifndef PD_BUILD
    `ifndef USE_SRAM
        logic if_id_reg_en;
    `endif
`endif
    logic timer_irq;
    logic ptc_irq;
    logic spi_flash_irq;
    logic spi2_irq;
    logic i2c_irq;
    logic uart1_irq;
    logic uart2_irq;
    logic gpio_irq;

    // ============================================
    //         D-Cache AXI Signals (from rv32i_top)
    // ============================================
    // Write Address Channel
    wire         dcache_axi_awvalid_o;
    wire         dcache_axi_awready_i;
    wire  [31:0] dcache_axi_awaddr_o;
    wire   [3:0] dcache_axi_awid_o;
    wire   [7:0] dcache_axi_awlen_o;
    wire   [2:0] dcache_axi_awsize_o;
    wire   [1:0] dcache_axi_awburst_o;
    wire         dcache_axi_awlock_o;
    wire   [3:0] dcache_axi_awcache_o;
    wire   [2:0] dcache_axi_awprot_o;
    
    // Write Data Channel
    wire         dcache_axi_wvalid_o;
    wire         dcache_axi_wready_i;
    wire  [63:0] dcache_axi_wdata_o;
    wire   [7:0] dcache_axi_wstrb_o;
    wire         dcache_axi_wlast_o;
    
    // Write Response Channel
    wire         dcache_axi_bvalid_i;
    wire         dcache_axi_bready_o;
    wire   [1:0] dcache_axi_bresp_i;
    wire   [3:0] dcache_axi_bid_i;
    
    // Read Address Channel
    wire         dcache_axi_arvalid_o;
    wire         dcache_axi_arready_i;
    wire  [31:0] dcache_axi_araddr_o;
    wire   [3:0] dcache_axi_arid_o;
    wire   [7:0] dcache_axi_arlen_o;
    wire   [2:0] dcache_axi_arsize_o;
    wire   [1:0] dcache_axi_arburst_o;
    wire         dcache_axi_arlock_o;
    wire   [3:0] dcache_axi_arcache_o;
    wire   [2:0] dcache_axi_arprot_o;
    
    // Read Data Channel
    wire         dcache_axi_rvalid_i;
    wire         dcache_axi_rready_o;
    wire  [63:0] dcache_axi_rdata_i;
    wire   [3:0] dcache_axi_rid_i;
    wire         dcache_axi_rlast_i;
    wire   [1:0] dcache_axi_rresp_i;

    // ============================================
    //       I-Cache AXI Signals (from rv32i_top)
    // ============================================
    // Read Address Channel
    wire         icache_axi_arvalid_o;
    wire         icache_axi_arready_i;
    wire  [31:0] icache_axi_araddr_o;
    wire   [3:0] icache_axi_arid_o;
    wire   [7:0] icache_axi_arlen_o;
    wire   [1:0] icache_axi_arburst_o;
    
    // Read Data Channel
    wire         icache_axi_rvalid_i;
    wire         icache_axi_rready_o;
    wire  [63:0] icache_axi_rdata_i;
    wire   [1:0] icache_axi_rresp_i;
    wire   [3:0] icache_axi_rid_i;
    wire         icache_axi_rlast_i;

    // ============================================
    //  Uncached AXI Signals (peripheral bypass)
    // ============================================
    // Write Address Channel
    wire         uncached_axi_awvalid_o;
    wire         uncached_axi_awready_i;
    wire  [31:0] uncached_axi_awaddr_o;
    wire   [3:0] uncached_axi_awid_o;
    wire   [7:0] uncached_axi_awlen_o;
    wire   [1:0] uncached_axi_awburst_o;
    // Write Data Channel
    wire         uncached_axi_wvalid_o;
    wire         uncached_axi_wready_i;
    wire  [63:0] uncached_axi_wdata_o;
    wire   [7:0] uncached_axi_wstrb_o;
    wire         uncached_axi_wlast_o;
    // Write Response Channel
    wire         uncached_axi_bvalid_i;
    wire         uncached_axi_bready_o;
    wire   [1:0] uncached_axi_bresp_i;
    wire   [3:0] uncached_axi_bid_i;
    // Read Address Channel
    wire         uncached_axi_arvalid_o;
    wire         uncached_axi_arready_i;
    wire  [31:0] uncached_axi_araddr_o;
    wire   [3:0] uncached_axi_arid_o;
    wire   [7:0] uncached_axi_arlen_o;
    wire   [1:0] uncached_axi_arburst_o;
    // Read Data Channel
    wire         uncached_axi_rvalid_i;
    wire         uncached_axi_rready_o;
    wire  [63:0] uncached_axi_rdata_i;
    wire   [1:0] uncached_axi_rresp_i;
    wire   [3:0] uncached_axi_rid_i;
    wire         uncached_axi_rlast_i;

    // ============================================
    //              RISC-V Processor Core
    // ============================================ 
    rv64imac_top #(
        .P(P),
        .DMEM_DEPTH(DMEM_DEPTH),
        .IMEM_DEPTH(IMEM_DEPTH)
    ) rv64imac_core_inst (
        .reset_n(reset_n & ~dbg_ndmreset),
        .*
    );

  // ============================================
    //         AXI Interconnect for D-Cache
    // ============================================

    // Include AXI interconnect wire declarations and crossbar instantiation
    `include "soc/AxiInterconnect/axi_intercon.vh"

    // Connect D-Cache AXI master signals to LSU master port of axi_intercon
    // Write Address Channel
    assign lsu_awvalid  = dcache_axi_awvalid_o;
    assign dcache_axi_awready_i = lsu_awready;
    assign lsu_awaddr   = dcache_axi_awaddr_o;
    assign lsu_awid     = dcache_axi_awid_o;
    assign lsu_awlen    = dcache_axi_awlen_o;
    assign lsu_awsize   = 3'b011;                   // 8 bytes (64-bit AXI data width)
    assign lsu_awburst  = dcache_axi_awburst_o;
    assign lsu_awlock   = 1'b0;
    assign lsu_awcache  = 4'b0;
    assign lsu_awprot   = 3'b0;
    assign lsu_awregion = 4'b0;
    assign lsu_awqos    = 4'b0;
    
    // Write Data Channel
    assign lsu_wvalid   = dcache_axi_wvalid_o;
    assign dcache_axi_wready_i = lsu_wready;
    assign lsu_wdata    = dcache_axi_wdata_o;
    assign lsu_wstrb    = dcache_axi_wstrb_o;
    assign lsu_wlast    = dcache_axi_wlast_o;
    
    // Write Response Channel
    assign dcache_axi_bvalid_i = lsu_bvalid;
    assign lsu_bready   = dcache_axi_bready_o;
    assign dcache_axi_bresp_i  = lsu_bresp;
    assign dcache_axi_bid_i    = lsu_bid;
    
    // Read Address Channel
    assign lsu_arvalid  = dcache_axi_arvalid_o;
    assign dcache_axi_arready_i = lsu_arready;
    assign lsu_araddr   = dcache_axi_araddr_o;
    assign lsu_arid     = dcache_axi_arid_o;
    assign lsu_arlen    = dcache_axi_arlen_o;
    assign lsu_arsize   = 3'b011;                   // 8 bytes (64-bit AXI data width)
    assign lsu_arburst  = dcache_axi_arburst_o;
    assign lsu_arlock   = 1'b0;
    assign lsu_arcache  = 4'b0;
    assign lsu_arprot   = 3'b0;
    assign lsu_arregion = 4'b0;
    assign lsu_arqos    = 4'b0;
    
    // Read Data Channel
    assign dcache_axi_rvalid_i = lsu_rvalid;
    assign lsu_rready   = dcache_axi_rready_o;
    assign dcache_axi_rdata_i  = lsu_rdata;
    assign dcache_axi_rid_i    = lsu_rid;
    assign dcache_axi_rlast_i  = lsu_rlast;
    assign dcache_axi_rresp_i  = lsu_rresp;

    // ============================================
    //  Connect I-Cache AXI to IFU master port
    // ============================================
    // Read Address Channel (4-bit arid from l2_cache_32 → 3-bit ifu_arid, truncate MSB)
    assign ifu_arvalid  = icache_axi_arvalid_o;
    assign icache_axi_arready_i = ifu_arready;
    assign ifu_araddr   = icache_axi_araddr_o;
    assign ifu_arid     = icache_axi_arid_o[2:0];  // truncate 4→3 bits
    assign ifu_arlen    = icache_axi_arlen_o;
    assign ifu_arsize   = 3'b011;                   // 8 bytes (64-bit AXI data width)
    assign ifu_arburst  = icache_axi_arburst_o;
    assign ifu_arlock   = 1'b0;
    assign ifu_arcache  = 4'b0;
    assign ifu_arprot   = 3'b0;
    assign ifu_arregion = 4'b0;
    assign ifu_arqos    = 4'b0;
    
    // Read Data Channel (3-bit ifu_rid → 4-bit icache rid, pad with 0)
    assign icache_axi_rvalid_i = ifu_rvalid;
    assign ifu_rready   = icache_axi_rready_o;
    assign icache_axi_rdata_i  = ifu_rdata;
    assign icache_axi_rid_i    = {1'b0, ifu_rid};   // pad 3→4 bits
    assign icache_axi_rlast_i  = ifu_rlast;
    assign icache_axi_rresp_i  = ifu_rresp;

    // ============================================
    //    AXI Memory Slave / MIG DDR2 Controller
    // ============================================

`ifdef USE_MIG_DDR2
    // --- MIG DDR2 mode: ID adapter + MIG controller ---

    // Internal AXI wires between ID adapter and MIG (6-bit IDs)
    wire [5:0]  mig_awid;
    wire [31:0] mig_awaddr;
    wire [7:0]  mig_awlen;
    wire [2:0]  mig_awsize;
    wire [1:0]  mig_awburst;
    wire        mig_awlock;
    wire [3:0]  mig_awcache;
    wire [2:0]  mig_awprot;
    wire [3:0]  mig_awqos;
    wire        mig_awvalid;
    wire        mig_awready;

    wire [63:0] mig_wdata;
    wire [7:0]  mig_wstrb;
    wire        mig_wlast;
    wire        mig_wvalid;
    wire        mig_wready;

    wire [5:0]  mig_bid;
    wire [1:0]  mig_bresp;
    wire        mig_bvalid;
    wire        mig_bready;

    wire [5:0]  mig_arid;
    wire [31:0] mig_araddr;
    wire [7:0]  mig_arlen;
    wire [2:0]  mig_arsize;
    wire [1:0]  mig_arburst;
    wire        mig_arlock;
    wire [3:0]  mig_arcache;
    wire [2:0]  mig_arprot;
    wire [3:0]  mig_arqos;
    wire        mig_arvalid;
    wire        mig_arready;

    wire [5:0]  mig_rid;
    wire [63:0] mig_rdata;
    wire [1:0]  mig_rresp;
    wire        mig_rlast;
    wire        mig_rvalid;
    wire        mig_rready;

    // MIG application signals
    wire        ui_clk;
    wire        ui_clk_sync_rst;
    wire        mmcm_locked;
    wire        aresetn;
    wire        app_sr_active;
    wire        app_ref_ack;
    wire        app_zq_ack;

    assign ui_clk_o          = ui_clk;
    assign ui_clk_sync_rst_o = ui_clk_sync_rst;
    assign mmcm_locked_o     = mmcm_locked;

    // Generate aresetn from ui_clk_sync_rst
    reg aresetn_r;
    always @(posedge ui_clk)
        aresetn_r <= ~ui_clk_sync_rst;
    assign aresetn = aresetn_r;

    // AXI Adapter (address masking + AR duplicate filtering)
    axi_mig_id_adapter u_id_adapter (
        .clk        (ui_clk),
        .rst        (ui_clk_sync_rst),

        // Slave side (from crossbar, 6-bit IDs)
        .s_awid     (ram_awid),
        .s_awaddr   (ram_awaddr),
        .s_awlen    (ram_awlen),
        .s_awsize   (ram_awsize),
        .s_awburst  (ram_awburst),
        .s_awlock   (ram_awlock),
        .s_awcache  (ram_awcache),
        .s_awprot   (ram_awprot),
        .s_awqos    (ram_awqos),
        .s_awvalid  (ram_awvalid),
        .s_awready  (ram_awready),

        .s_wdata    (ram_wdata),
        .s_wstrb    (ram_wstrb),
        .s_wlast    (ram_wlast),
        .s_wvalid   (ram_wvalid),
        .s_wready   (ram_wready),

        .s_bid      (ram_bid),
        .s_bresp    (ram_bresp),
        .s_bvalid   (ram_bvalid),
        .s_bready   (ram_bready),

        .s_arid     (ram_arid),
        .s_araddr   (ram_araddr),
        .s_arlen    (ram_arlen),
        .s_arsize   (ram_arsize),
        .s_arburst  (ram_arburst),
        .s_arlock   (ram_arlock),
        .s_arcache  (ram_arcache),
        .s_arprot   (ram_arprot),
        .s_arqos    (ram_arqos),
        .s_arvalid  (ram_arvalid),
        .s_arready  (ram_arready),

        .s_rid      (ram_rid),
        .s_rdata    (ram_rdata),
        .s_rresp    (ram_rresp),
        .s_rlast    (ram_rlast),
        .s_rvalid   (ram_rvalid),
        .s_rready   (ram_rready),

        // Master side (to MIG, 6-bit IDs)
        .m_awid     (mig_awid),
        .m_awaddr   (mig_awaddr),
        .m_awlen    (mig_awlen),
        .m_awsize   (mig_awsize),
        .m_awburst  (mig_awburst),
        .m_awlock   (mig_awlock),
        .m_awcache  (mig_awcache),
        .m_awprot   (mig_awprot),
        .m_awqos    (mig_awqos),
        .m_awvalid  (mig_awvalid),
        .m_awready  (mig_awready),

        .m_wdata    (mig_wdata),
        .m_wstrb    (mig_wstrb),
        .m_wlast    (mig_wlast),
        .m_wvalid   (mig_wvalid),
        .m_wready   (mig_wready),

        .m_bid      (mig_bid),
        .m_bresp    (mig_bresp),
        .m_bvalid   (mig_bvalid),
        .m_bready   (mig_bready),

        .m_arid     (mig_arid),
        .m_araddr   (mig_araddr),
        .m_arlen    (mig_arlen),
        .m_arsize   (mig_arsize),
        .m_arburst  (mig_arburst),
        .m_arlock   (mig_arlock),
        .m_arcache  (mig_arcache),
        .m_arprot   (mig_arprot),
        .m_arqos    (mig_arqos),
        .m_arvalid  (mig_arvalid),
        .m_arready  (mig_arready),

        .m_rid      (mig_rid),
        .m_rdata    (mig_rdata),
        .m_rresp    (mig_rresp),
        .m_rlast    (mig_rlast),
        .m_rvalid   (mig_rvalid),
        .m_rready   (mig_rready)
    );

`ifdef BEHAVIORAL_DDR
    // ================================================================
    // SIM-ONLY behavioral memory path. Replaces the MIG protocol model
    // and DDR2 timing model with a sparse-storage AXI slave so boot
    // sims aren't bottlenecked by MIG/DDR2 (~3.5 cyc/sec → 1k+ cyc/sec).
    // FPGA synthesis MUST NOT define BEHAVIORAL_DDR — see guard in
    // nexys_a7_fpga_top.sv.
    // ================================================================

    // Use sys_clk_i directly as the SoC clock (sim only — no PLL).
    assign ui_clk          = sys_clk_i;
    assign mmcm_locked     = 1'b1;
    assign ui_clk_sync_rst = ~sys_rst;       // sys_rst is active-low; sync_rst is active-high
    assign app_sr_active   = 1'b0;
    assign app_ref_ack     = 1'b0;
    assign app_zq_ack      = 1'b0;

    // Calibration delay so the SoC reset chain releases cleanly (mirrors MIG behaviour).
    logic [6:0] behavioral_calib_cnt;
    logic       behavioral_calib_done;
    always_ff @(posedge ui_clk or posedge ui_clk_sync_rst) begin
        if (ui_clk_sync_rst) begin
            behavioral_calib_cnt  <= '0;
            behavioral_calib_done <= 1'b0;
        end else begin
            if (behavioral_calib_cnt < 7'd64) behavioral_calib_cnt <= behavioral_calib_cnt + 1;
            behavioral_calib_done <= (behavioral_calib_cnt >= 7'd50);
        end
    end
    assign init_calib_complete = behavioral_calib_done;

    // Tie off DDR2 physical pins (unused in sim).
    assign ddr2_addr  = '0;
    assign ddr2_ba    = '0;
    assign ddr2_cas_n = 1'b1;
    assign ddr2_ck_n  = '0;
    assign ddr2_ck_p  = '0;
    assign ddr2_cke   = '0;
    assign ddr2_ras_n = 1'b1;
    assign ddr2_we_n  = 1'b1;
    assign ddr2_cs_n  = '1;
    assign ddr2_dm    = '0;
    assign ddr2_odt   = '0;
    // ddr2_dq, ddr2_dqs_p, ddr2_dqs_n are inout — leave undriven.

    // Behavioral AXI memory wired to the same mig_* nets the real MIG would have used.
    // Note: axi_behavioral_mem ignores awsize/awcache/awprot/awqos/awlock and the
    // matching ar* fields (subset port set, same as axi_mem_slave); they don't affect
    // functional behavior of the memory.
    // EXPECTED_CLK_PERIOD_PS is the surrogate of MIG's PHASER_REF clock-period
    // check — must match the TB's sys_clk_i period (stock-board MIG = 100 MHz).
    axi_behavioral_mem #(
        .EXPECTED_CLK_PERIOD_PS   (10000),
        .CLK_PERIOD_TOLERANCE_PCT (5)
    ) u_behavioral_mem (
        .clk         (ui_clk),
        .rst         (ui_clk_sync_rst),
        .init_calib_complete (),  // not used externally; provided for module symmetry

        .awvalid     (mig_awvalid),
        .awready     (mig_awready),
        .awaddr      (mig_awaddr),
        .awid        (mig_awid),
        .awlen       (mig_awlen),
        .awburst     (mig_awburst),

        .wvalid      (mig_wvalid),
        .wready      (mig_wready),
        .wdata       (mig_wdata),
        .wstrb       (mig_wstrb),
        .wlast       (mig_wlast),

        .bvalid      (mig_bvalid),
        .bready      (mig_bready),
        .bresp       (mig_bresp),
        .bid         (mig_bid),

        .arvalid     (mig_arvalid),
        .arready     (mig_arready),
        .araddr      (mig_araddr),
        .arid        (mig_arid),
        .arlen       (mig_arlen),
        .arburst     (mig_arburst),

        .rvalid      (mig_rvalid),
        .rready      (mig_rready),
        .rdata       (mig_rdata),
        .rid         (mig_rid),
        .rlast       (mig_rlast),
        .rresp       (mig_rresp)
    );
`else
    // MIG 7-Series DDR2 Controller
    mig_7series_0 u_mig (
        // DDR2 Physical Interface
        .ddr2_addr              (ddr2_addr),
        .ddr2_ba                (ddr2_ba),
        .ddr2_cas_n             (ddr2_cas_n),
        .ddr2_ck_n              (ddr2_ck_n),
        .ddr2_ck_p              (ddr2_ck_p),
        .ddr2_cke               (ddr2_cke),
        .ddr2_ras_n             (ddr2_ras_n),
        .ddr2_we_n              (ddr2_we_n),
        .ddr2_dq                (ddr2_dq),
        .ddr2_dqs_n             (ddr2_dqs_n),
        .ddr2_dqs_p             (ddr2_dqs_p),
        .ddr2_cs_n              (ddr2_cs_n),
        .ddr2_dm                (ddr2_dm),
        .ddr2_odt               (ddr2_odt),
        .init_calib_complete    (init_calib_complete),

        // Application Interface
        .ui_clk                 (ui_clk),
        .ui_clk_sync_rst        (ui_clk_sync_rst),
        .mmcm_locked            (mmcm_locked),
        .aresetn                (aresetn),
        .app_sr_req             (1'b0),
        .app_ref_req            (1'b0),
        .app_zq_req             (1'b0),
        .app_sr_active          (app_sr_active),
        .app_ref_ack            (app_ref_ack),
        .app_zq_ack             (app_zq_ack),

        // AXI Slave Interface (4-bit IDs from adapter)
        .s_axi_awid             (mig_awid),
        .s_axi_awaddr           (mig_awaddr),
        .s_axi_awlen            (mig_awlen),
        .s_axi_awsize           (mig_awsize),
        .s_axi_awburst          (mig_awburst),
        .s_axi_awlock           (mig_awlock),
        .s_axi_awcache          (mig_awcache),
        .s_axi_awprot           (mig_awprot),
        .s_axi_awqos            (mig_awqos),
        .s_axi_awvalid          (mig_awvalid),
        .s_axi_awready          (mig_awready),

        .s_axi_wdata            (mig_wdata),
        .s_axi_wstrb            (mig_wstrb),
        .s_axi_wlast            (mig_wlast),
        .s_axi_wvalid           (mig_wvalid),
        .s_axi_wready           (mig_wready),

        .s_axi_bid              (mig_bid),
        .s_axi_bresp            (mig_bresp),
        .s_axi_bvalid           (mig_bvalid),
        .s_axi_bready           (mig_bready),

        .s_axi_arid             (mig_arid),
        .s_axi_araddr           (mig_araddr),
        .s_axi_arlen            (mig_arlen),
        .s_axi_arsize           (mig_arsize),
        .s_axi_arburst          (mig_arburst),
        .s_axi_arlock           (mig_arlock),
        .s_axi_arcache          (mig_arcache),
        .s_axi_arprot           (mig_arprot),
        .s_axi_arqos            (mig_arqos),
        .s_axi_arvalid          (mig_arvalid),
        .s_axi_arready          (mig_arready),

        .s_axi_rid              (mig_rid),
        .s_axi_rdata            (mig_rdata),
        .s_axi_rresp            (mig_rresp),
        .s_axi_rlast            (mig_rlast),
        .s_axi_rvalid           (mig_rvalid),
        .s_axi_rready           (mig_rready),

        // System Clock & Reset (stock Nexys A7-100T board preset)
        // ReferenceClock = "Use System Clock" → MIG self-generates the
        // IDELAYCTRL 200 MHz ref internally from sys_clk_i; no clk_ref_i pin.
        // UIExtraClocks = 0 → no ui_addn_clk_* outputs.
        .sys_clk_i              (sys_clk_i),
        .sys_rst                (sys_rst)
    );
`endif // BEHAVIORAL_DDR

`else
    // --- Behavioral memory mode (original axi_mem_slave) ---
    // 256KB (1<<18) contiguous memory, addr masking gives:
    //   IMEM 0x80000000 & 0x3FFFF = offset 0x00000
    //   DMEM 0x80020000 & 0x3FFFF = offset 0x20000
    // (riscv-dv link.ld puts .text @ 0x80000000, .data @ 0x80020000;
    //  64KB aliased both to offset 0 → data writes corrupted instructions.)
    axi_mem_slave #(
        .MEM_BYTES(1 << 18)  // 256KB unified memory
    ) axi_mem_slave_inst (
        .clk        (clk),
        .rst        (~reset_n | dbg_ndmreset),

        // Write Address Channel
        .awvalid    (ram_awvalid),
        .awready    (ram_awready),
        .awaddr     (ram_awaddr),
        .awid       (ram_awid),
        .awlen      (ram_awlen),
        .awburst    (ram_awburst),

        // Write Data Channel
        .wvalid     (ram_wvalid),
        .wready     (ram_wready),
        .wdata      (ram_wdata),
        .wstrb      (ram_wstrb),
        .wlast      (ram_wlast),

        // Write Response Channel
        .bvalid     (ram_bvalid),
        .bready     (ram_bready),
        .bresp      (ram_bresp),
        .bid        (ram_bid),

        // Read Address Channel
        .arvalid    (ram_arvalid),
        .arready    (ram_arready),
        .araddr     (ram_araddr),
        .arid       (ram_arid),
        .arlen      (ram_arlen),
        .arburst    (ram_arburst),

        // Read Data Channel
        .rvalid     (ram_rvalid),
        .rready     (ram_rready),
        .rdata      (ram_rdata),
        .rid        (ram_rid),
        .rlast      (ram_rlast),
        .rresp      (ram_rresp)
    );
`endif

    // ============================================
    //       Wishbone Controller & Interconnect
    // ============================================   

    // changed all _dat to 64 bits, kept adr as 32 as we would be using lower 32 bits of addr generated by CPU

    wire   wb_clk;
    wire   wb_rst;
    assign wb_clk = clk;
    assign wb_rst = ~reset_n  | dbg_ndmreset;

    // IO
    wire [31:0] wb_m2s_io_adr;
    wire [63:0] wb_m2s_io_dat;                  
    wire  [7:0] wb_m2s_io_sel;
    wire        wb_m2s_io_we;
    wire        wb_m2s_io_cyc;
    wire        wb_m2s_io_stb;
    wire [63:0] wb_s2m_io_dat;                  
    wire        wb_s2m_io_ack;
    wire        wb_s2m_io_err;
    wire        wb_s2m_io_rty;

    // SPI FLASH
    wire [31:0] wb_m2s_spi_flash_adr;
    wire [63:0] wb_m2s_spi_flash_dat;           
    wire  [3:0] wb_m2s_spi_flash_sel;
    wire        wb_m2s_spi_flash_we;
    wire        wb_m2s_spi_flash_cyc;
    wire        wb_m2s_spi_flash_stb;
    wire [63:0] wb_s2m_spi_flash_dat;
    wire        wb_s2m_spi_flash_ack;
    wire        wb_s2m_spi_flash_err;
    wire        wb_s2m_spi_flash_rty;
    
    // SPI 2
    wire [31:0] wb_m2s_spi_adr;
    wire [63:0] wb_m2s_spi_dat;
    wire  [3:0] wb_m2s_spi_sel;
    wire        wb_m2s_spi_we;
    wire        wb_m2s_spi_cyc;
    wire        wb_m2s_spi_stb;
    wire [63:0] wb_s2m_spi_dat;
    wire        wb_s2m_spi_ack;
    wire        wb_s2m_spi_err;
    wire        wb_s2m_spi_rty;

    // UART
    wire [31:0] wb_m2s_uart1_adr;
    wire [63:0] wb_m2s_uart1_dat;
    wire  [3:0] wb_m2s_uart1_sel;
    wire        wb_m2s_uart1_we;
    wire        wb_m2s_uart1_cyc;
    wire        wb_m2s_uart1_stb;
    wire [63:0] wb_s2m_uart1_dat;
    wire        wb_s2m_uart1_ack;
    wire        wb_s2m_uart1_err;
    wire        wb_s2m_uart1_rty;

    // UART
    wire [31:0] wb_m2s_uart2_adr;
    wire [63:0] wb_m2s_uart2_dat;
    wire  [3:0] wb_m2s_uart2_sel;
    wire        wb_m2s_uart2_we;
    wire        wb_m2s_uart2_cyc;
    wire        wb_m2s_uart2_stb;
    wire [63:0] wb_s2m_uart2_dat;
    wire        wb_s2m_uart2_ack;
    wire        wb_s2m_uart2_err;
    wire        wb_s2m_uart2_rty;


    // GPIO
    wire [31:0] wb_m2s_gpio_adr;
    wire [63:0] wb_m2s_gpio_dat;
    wire  [3:0] wb_m2s_gpio_sel;
    wire        wb_m2s_gpio_we;
    wire        wb_m2s_gpio_cyc;
    wire        wb_m2s_gpio_stb;
    wire [63:0] wb_s2m_gpio_dat;
    wire        wb_s2m_gpio_ack;
    wire        wb_s2m_gpio_err;
    wire        wb_s2m_gpio_rty;

    // I2C
    wire [31:0] wb_m2s_i2c_adr;
    wire [63:0] wb_m2s_i2c_dat;
    wire  [3:0] wb_m2s_i2c_sel;
    wire        wb_m2s_i2c_we;
    wire        wb_m2s_i2c_cyc;
    wire        wb_m2s_i2c_stb;
    wire [63:0] wb_s2m_i2c_dat;
    wire        wb_s2m_i2c_ack;
    wire        wb_s2m_i2c_err;
    wire        wb_s2m_i2c_rty;


    // IMEM
    // m2s and s2m dat remain 32 bits as insts can be at max 32 bit wide!
    wire [31:0] wb_m2s_imem_adr;
    wire [63:0] wb_m2s_imem_dat;
    wire  [3:0] wb_m2s_imem_sel;
    wire        wb_m2s_imem_we;
    wire        wb_m2s_imem_cyc;
    wire        wb_m2s_imem_stb;
    wire [63:0] wb_s2m_imem_dat;
    wire        wb_s2m_imem_ack;
    wire        wb_s2m_imem_err;
    wire        wb_s2m_imem_rty;


    // DMEM
    wire [31:0] wb_m2s_dmem_adr;
    wire [63:0] wb_m2s_dmem_dat;
    wire  [7:0] wb_m2s_dmem_sel;
    wire        wb_m2s_dmem_we;
    wire        wb_m2s_dmem_cyc;
    wire        wb_m2s_dmem_stb;
    wire [63:0] wb_s2m_dmem_dat;
    wire        wb_s2m_dmem_ack;
    wire        wb_s2m_dmem_err;
    wire        wb_s2m_dmem_rty;


    // CLINT
    wire [31:0] wb_m2s_clint_adr;
    wire [63:0] wb_m2s_clint_dat;
    wire  [3:0] wb_m2s_clint_sel;
    wire        wb_m2s_clint_we;
    wire        wb_m2s_clint_cyc;
    wire        wb_m2s_clint_stb;
    wire [63:0] wb_s2m_clint_dat;
    wire        wb_s2m_clint_ack;
    wire        wb_s2m_clint_err;
    wire        wb_s2m_clint_rty;


    // PTC
    wire [31:0] wb_m2s_ptc_adr;
    wire [63:0] wb_m2s_ptc_dat;
    wire  [3:0] wb_m2s_ptc_sel;
    wire        wb_m2s_ptc_we;
    wire        wb_m2s_ptc_cyc;
    wire        wb_m2s_ptc_stb;
    wire [63:0] wb_s2m_ptc_dat;
    wire        wb_s2m_ptc_ack;
    wire        wb_s2m_ptc_err;
    wire        wb_s2m_ptc_rty;


    // PTC
    wire [31:0] wb_m2s_plic_adr;
    wire [63:0] wb_m2s_plic_dat;
    wire  [3:0] wb_m2s_plic_sel;
    wire        wb_m2s_plic_we;
    wire        wb_m2s_plic_cyc;
    wire        wb_m2s_plic_stb;
    wire [63:0] wb_s2m_plic_dat;
    wire        wb_s2m_plic_ack;
    wire        wb_s2m_plic_err;
    wire        wb_s2m_plic_rty;


    // ============================================
    //  AXI-to-WB Bridge (replaces wishbone_controller)
    //  IO slave of AXI interconnect -> axim2wbsp -> wb_intercon
    // ============================================

    // Bridge WB master signals (29-bit word address for 64-bit data width)
    wire [28:0] bridge_wb_addr;    // Word address from bridge (32 - log2(8) = 29 bits)
    wire [63:0] bridge_wb_data_o;
    wire  [7:0] bridge_wb_sel;
    wire        bridge_wb_we;
    wire        bridge_wb_cyc;
    wire        bridge_wb_stb;
    wire [63:0] bridge_wb_data_i;
    wire        bridge_wb_ack;
    wire        bridge_wb_err;
    wire        bridge_wb_stall;

    // No stall for simple WB classic peripherals
    assign bridge_wb_stall = 1'b0;

    axim2wbsp #(
        .C_AXI_ID_WIDTH(6),         // IO slave has 6-bit IDs
        .C_AXI_DATA_WIDTH(64),      // 64-bit data bus
        .C_AXI_ADDR_WIDTH(32),      // 32-bit address
        .LGFIFO(4)
    ) axi2wb_bridge_inst (
        .S_AXI_ACLK(clk),
        .S_AXI_ARESETN(reset_n & ~dbg_ndmreset),

        // AXI slave port (connected to IO slave of AXI interconnect)
        .S_AXI_AWVALID(io_awvalid),
        .S_AXI_AWREADY(io_awready),
        .S_AXI_AWID(io_awid),
        .S_AXI_AWADDR(io_awaddr),
        .S_AXI_AWLEN(io_awlen),
        .S_AXI_AWSIZE(io_awsize),
        .S_AXI_AWBURST(io_awburst),
        .S_AXI_AWLOCK(io_awlock),
        .S_AXI_AWCACHE(io_awcache),
        .S_AXI_AWPROT(io_awprot),
        .S_AXI_AWQOS(io_awqos),

        .S_AXI_WVALID(io_wvalid),
        .S_AXI_WREADY(io_wready),
        .S_AXI_WDATA(io_wdata),
        .S_AXI_WSTRB(io_wstrb),
        .S_AXI_WLAST(io_wlast),

        .S_AXI_BVALID(io_bvalid),
        .S_AXI_BREADY(io_bready),
        .S_AXI_BID(io_bid),
        .S_AXI_BRESP(io_bresp),

        .S_AXI_ARVALID(io_arvalid),
        .S_AXI_ARREADY(io_arready),
        .S_AXI_ARID(io_arid),
        .S_AXI_ARADDR(io_araddr),
        .S_AXI_ARLEN(io_arlen),
        .S_AXI_ARSIZE(io_arsize),
        .S_AXI_ARBURST(io_arburst),
        .S_AXI_ARLOCK(io_arlock),
        .S_AXI_ARCACHE(io_arcache),
        .S_AXI_ARPROT(io_arprot),
        .S_AXI_ARQOS(io_arqos),

        .S_AXI_RVALID(io_rvalid),
        .S_AXI_RREADY(io_rready),
        .S_AXI_RID(io_rid),
        .S_AXI_RDATA(io_rdata),
        .S_AXI_RLAST(io_rlast),
        .S_AXI_RRESP(io_rresp),

        // WB master port
        .o_reset(),
        .o_wb_cyc(bridge_wb_cyc),
        .o_wb_stb(bridge_wb_stb),
        .o_wb_we(bridge_wb_we),
        .o_wb_addr(bridge_wb_addr),
        .o_wb_data(bridge_wb_data_o),
        .o_wb_sel(bridge_wb_sel),
        .i_wb_stall(bridge_wb_stall),
        .i_wb_ack(bridge_wb_ack),
        .i_wb_data(bridge_wb_data_i),
        .i_wb_err(bridge_wb_err)
    );

    // Capture full AXI byte address when IO AW/AR handshakes occur.
    // The bridge drops the lower 3 bits (64-bit word address), but WB
    // peripherals expect the full byte address for sub-word register selection.
    reg [31:0] io_captured_addr;
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            io_captured_addr <= 32'd0;
        end else begin
            if (io_awvalid & io_awready)
                io_captured_addr <= io_awaddr;
            else if (io_arvalid & io_arready)
                io_captured_addr <= io_araddr;
        end
    end

    // Use captured full byte address instead of bridge word address
    wire [31:0] bridge_wb_byte_addr = io_captured_addr;

    // ============================================
    //  Debug Unit WB Access (when core_halted)
    //  MUX between AXI bridge WB master and debug WB master
    // ============================================

    // Debug WB master signals
    wire [63:0] dbg_wb_aligned_wdata;
    wire  [7:0] dbg_wb_sel;
    wire [63:0] dbg_wb_aligned_rdata;

    store_aligner dbg_store_align (
        .wdata      (dbg_am_do),
        .store_type (store_t'(dbg_am_st[1:0])),
        .addr       (dbg_am_ad[2:0]),
        .mem_write  (dbg_am_wr),
        .wsel       (dbg_wb_sel),
        .aligned_data(dbg_wb_aligned_wdata)
    );

    load_aligner dbg_load_align (
        .addr       (dbg_am_ad[2:0]),
        .fun3       (dbg_am_st[2:0]),
        .rdata      (wb_s2m_io_dat),
        .aligned_data(dbg_wb_aligned_rdata)
    );

    assign dbg_am_di   = dbg_wb_aligned_rdata;
    assign dbg_am_done = core_halted ? (wb_s2m_io_ack | wb_s2m_io_err) : 1'b0;

    // MUX: debug takes WB bus when core is halted
    assign wb_m2s_io_adr = core_halted ? dbg_am_ad            : bridge_wb_byte_addr;
    assign wb_m2s_io_we  = core_halted ? dbg_am_wr            : bridge_wb_we;
    assign wb_m2s_io_cyc = core_halted ? dbg_am_en            : bridge_wb_cyc;
    assign wb_m2s_io_stb = core_halted ? dbg_am_en            : bridge_wb_stb;

    // Data alignment for 32-bit peripherals on 64-bit WB bus:
    // When address bit [2]=1, the 32-bit data is in the upper half of the 64-bit
    // word (bytes 4-7), but 32-bit peripherals only see the lower 32 bits.
    // Swap halves so peripheral always sees data in lower 32 bits.
    wire bridge_upper_word = bridge_wb_byte_addr[2];
    wire [63:0] bridge_wb_data_swizzled = bridge_upper_word ?
        {bridge_wb_data_o[31:0], bridge_wb_data_o[63:32]} : bridge_wb_data_o;
    wire  [7:0] bridge_wb_sel_swizzled = bridge_upper_word ?
        {bridge_wb_sel[3:0], bridge_wb_sel[7:4]} : bridge_wb_sel;
    wire [63:0] wb_rdata_deswizzled = bridge_upper_word ?
        {wb_s2m_io_dat[31:0], wb_s2m_io_dat[63:32]} : wb_s2m_io_dat;

    assign wb_m2s_io_dat = core_halted ? dbg_wb_aligned_wdata : bridge_wb_data_swizzled;
    assign wb_m2s_io_sel = core_halted ? dbg_wb_sel           : bridge_wb_sel_swizzled;

    // WB responses go back to both (only one is active at a time)
    assign bridge_wb_data_i = core_halted ? wb_s2m_io_dat : wb_rdata_deswizzled;
    assign bridge_wb_ack    = core_halted ? 1'b0 : wb_s2m_io_ack;
    assign bridge_wb_err    = core_halted ? 1'b0 : wb_s2m_io_err;


    // wishbone interconnect, // later we should use interfaces to reduces number of lines
    wb_intercon wb_intercon0
   (.wb_clk_i           (wb_clk),
    .wb_rst_i           (wb_rst),
    .wb_io_adr_i        (wb_m2s_io_adr),
    .wb_io_dat_i        (wb_m2s_io_dat),
    .wb_io_sel_i        (wb_m2s_io_sel),
    .wb_io_we_i         (wb_m2s_io_we),
    .wb_io_cyc_i        (wb_m2s_io_cyc),
    .wb_io_stb_i        (wb_m2s_io_stb),
    .wb_io_dat_o        (wb_s2m_io_dat),
    .wb_io_ack_o        (wb_s2m_io_ack),
    .wb_io_err_o        (wb_s2m_io_err),
    .wb_io_rty_o        (wb_s2m_io_rty),

    .wb_spi_flash_adr_o (wb_m2s_spi_flash_adr),
    .wb_spi_flash_dat_o (wb_m2s_spi_flash_dat),
    .wb_spi_flash_sel_o (wb_m2s_spi_flash_sel),
    .wb_spi_flash_we_o  (wb_m2s_spi_flash_we),
    .wb_spi_flash_cyc_o (wb_m2s_spi_flash_cyc),
    .wb_spi_flash_stb_o (wb_m2s_spi_flash_stb),
    .wb_spi_flash_dat_i (wb_s2m_spi_flash_dat),
    .wb_spi_flash_ack_i (wb_s2m_spi_flash_ack),
    .wb_spi_flash_err_i (wb_s2m_spi_flash_err),
    .wb_spi_flash_rty_i (wb_s2m_spi_flash_rty),


// SPI 2
    .wb_spi_adr_o (wb_m2s_spi_adr),
    .wb_spi_dat_o (wb_m2s_spi_dat),
    .wb_spi_sel_o (wb_m2s_spi_sel),
    .wb_spi_we_o  (wb_m2s_spi_we),
    .wb_spi_cyc_o (wb_m2s_spi_cyc),
    .wb_spi_stb_o (wb_m2s_spi_stb),
    .wb_spi_dat_i (wb_s2m_spi_dat),
    .wb_spi_ack_i (wb_s2m_spi_ack),
    .wb_spi_err_i (wb_s2m_spi_err),
    .wb_spi_rty_i (wb_s2m_spi_rty),

    .wb_dmem_adr_o       (wb_m2s_dmem_adr),
    .wb_dmem_dat_o       (wb_m2s_dmem_dat),
    .wb_dmem_sel_o       (wb_m2s_dmem_sel),
    .wb_dmem_we_o        (wb_m2s_dmem_we),
    .wb_dmem_cyc_o       (wb_m2s_dmem_cyc),
    .wb_dmem_stb_o       (wb_m2s_dmem_stb),
    .wb_dmem_dat_i       (wb_s2m_dmem_dat),
    .wb_dmem_ack_i       (0),
    .wb_dmem_err_i       (wb_s2m_dmem_err),
    .wb_dmem_rty_i       (wb_s2m_dmem_rty),

    .wb_imem_adr_o       (wb_m2s_imem_adr),
    .wb_imem_dat_o       (wb_m2s_imem_dat),
    .wb_imem_sel_o       (wb_m2s_imem_sel),
    .wb_imem_we_o        (wb_m2s_imem_we),
    .wb_imem_cyc_o       (wb_m2s_imem_cyc),
    .wb_imem_stb_o       (wb_m2s_imem_stb),
    .wb_imem_dat_i       (wb_s2m_imem_dat),
    .wb_imem_ack_i       (wb_s2m_imem_ack),
    .wb_imem_err_i       (wb_s2m_imem_err),
    .wb_imem_rty_i       (wb_s2m_imem_rty),

    .wb_uart1_adr_o      (wb_m2s_uart1_adr),
    .wb_uart1_dat_o      (wb_m2s_uart1_dat),
    .wb_uart1_sel_o      (wb_m2s_uart1_sel),
    .wb_uart1_we_o       (wb_m2s_uart1_we),
    .wb_uart1_cyc_o      (wb_m2s_uart1_cyc),
    .wb_uart1_stb_o      (wb_m2s_uart1_stb),
    .wb_uart1_dat_i      (wb_s2m_uart1_dat),
    .wb_uart1_ack_i      (wb_s2m_uart1_ack),
    .wb_uart1_err_i      (wb_s2m_uart1_err),
    .wb_uart1_rty_i      (wb_s2m_uart1_rty),

    .wb_uart2_adr_o      (wb_m2s_uart2_adr),
    .wb_uart2_dat_o      (wb_m2s_uart2_dat),
    .wb_uart2_sel_o      (wb_m2s_uart2_sel),
    .wb_uart2_we_o       (wb_m2s_uart2_we),
    .wb_uart2_cyc_o      (wb_m2s_uart2_cyc),
    .wb_uart2_stb_o      (wb_m2s_uart2_stb),
    .wb_uart2_dat_i      (wb_s2m_uart2_dat),
    .wb_uart2_ack_i      (wb_s2m_uart2_ack),
    .wb_uart2_err_i      (wb_s2m_uart2_err),
    .wb_uart2_rty_i      (wb_s2m_uart2_rty),

// GPIO
    .wb_gpio_adr_o      (wb_m2s_gpio_adr),
    .wb_gpio_dat_o      (wb_m2s_gpio_dat),
    .wb_gpio_sel_o      (wb_m2s_gpio_sel),
    .wb_gpio_we_o       (wb_m2s_gpio_we), 
    .wb_gpio_cyc_o      (wb_m2s_gpio_cyc),
    .wb_gpio_stb_o      (wb_m2s_gpio_stb),
    .wb_gpio_dat_i      (wb_s2m_gpio_dat),
    .wb_gpio_ack_i      (wb_s2m_gpio_ack),
    .wb_gpio_err_i      (wb_s2m_gpio_err),
    .wb_gpio_rty_i      (wb_s2m_gpio_rty), 

// I2C
    .wb_i2c_adr_o       (wb_m2s_i2c_adr),
    .wb_i2c_dat_o       (wb_m2s_i2c_dat),
    .wb_i2c_sel_o       (wb_m2s_i2c_sel),
    .wb_i2c_we_o        (wb_m2s_i2c_we), 
    .wb_i2c_cyc_o       (wb_m2s_i2c_cyc),
    .wb_i2c_stb_o       (wb_m2s_i2c_stb),
    .wb_i2c_dat_i       (wb_s2m_i2c_dat),
    .wb_i2c_ack_i       (wb_s2m_i2c_ack),
    .wb_i2c_err_i       (wb_s2m_i2c_err),
    .wb_i2c_rty_i       (wb_s2m_i2c_rty), 
    
// CLINT   
    .wb_clint_adr_o      (wb_m2s_clint_adr),
    .wb_clint_dat_o      (wb_m2s_clint_dat),
    .wb_clint_sel_o      (wb_m2s_clint_sel),
    .wb_clint_we_o       (wb_m2s_clint_we), 
    .wb_clint_cyc_o      (wb_m2s_clint_cyc),
    .wb_clint_stb_o      (wb_m2s_clint_stb),
    .wb_clint_dat_i      (wb_s2m_clint_dat),
    .wb_clint_ack_i      (wb_s2m_clint_ack),
    .wb_clint_err_i      (wb_s2m_clint_err),
    .wb_clint_rty_i      (wb_s2m_clint_rty),
    
// PTC
    .wb_ptc_adr_o       (wb_m2s_ptc_adr),
    .wb_ptc_dat_o       (wb_m2s_ptc_dat),
    .wb_ptc_sel_o       (wb_m2s_ptc_sel),
    .wb_ptc_we_o        (wb_m2s_ptc_we),
    .wb_ptc_cyc_o       (wb_m2s_ptc_cyc),
    .wb_ptc_stb_o       (wb_m2s_ptc_stb),
    .wb_ptc_dat_i       (wb_s2m_ptc_dat),
    .wb_ptc_ack_i       (wb_s2m_ptc_ack),
    .wb_ptc_err_i       (wb_s2m_ptc_err),
    .wb_ptc_rty_i       (wb_s2m_ptc_rty),

// PLIC
    .wb_plic_adr_o       (wb_m2s_plic_adr),
    .wb_plic_dat_o       (wb_m2s_plic_dat),
    .wb_plic_sel_o       (wb_m2s_plic_sel),
    .wb_plic_we_o        (wb_m2s_plic_we),
    .wb_plic_cyc_o       (wb_m2s_plic_cyc),
    .wb_plic_stb_o       (wb_m2s_plic_stb),
    .wb_plic_dat_i       (wb_s2m_plic_dat),
    .wb_plic_ack_i       (wb_s2m_plic_ack),
    .wb_plic_err_i       (wb_s2m_plic_err),
    .wb_plic_rty_i       (wb_s2m_plic_rty));


    assign wb_s2m_imem_err  = 1'b0;
    assign wb_s2m_imem_rty  = 1'b0;
    assign wb_s2m_dmem_err  = 1'b0;
    assign wb_s2m_dmem_rty  = 1'b0;
    assign wb_s2m_clint_err = 1'b0;
    assign wb_s2m_clint_rty = 1'b0;
    assign wb_s2m_plic_err  = 1'b0;
    assign wb_s2m_plic_rty  = 1'b0;

    // ZERO EXTENDED ALL S2M SIGNALS TO 64 BITS!

    // ============================================
    //                  SPI Flash
    // ============================================   

   wire [7:0] 		       spi_rdt;
   assign wb_s2m_spi_flash_dat = {56'd0,spi_rdt};          
   simple_spi spi1
     (// Wishbone slave interface
      .clk_i  (clk),
      .rst_i  (wb_rst),
      .adr_i  (wb_m2s_spi_flash_adr[4:2]),
      .dat_i  (wb_m2s_spi_flash_dat[7:0]),
      .we_i   (wb_m2s_spi_flash_we),
      .cyc_i  (wb_m2s_spi_flash_cyc),
      .stb_i  (wb_m2s_spi_flash_stb),
      .dat_o  (spi_rdt),
      .ack_o  (wb_s2m_spi_flash_ack),
      .inta_o (spi_flash_irq),
      // SPI interface
      .sck_o  (o_flash_sclk),
      .ss_o   (o_flash_cs_n),
      .mosi_o (o_flash_mosi),
      .miso_i (i_flash_miso));
   
   assign wb_s2m_spi_flash_err = 1'b0;
   assign wb_s2m_spi_flash_rty = 1'b0;


    // ============================================
    //                  SPI 2
    // ============================================   

   wire [7:0] 		       spi_rdt_2;
   assign wb_s2m_spi_dat = {56'd0,spi_rdt_2};
   simple_spi spi2
     (// Wishbone slave interface
      .clk_i  (clk),
      .rst_i  (wb_rst),
      .adr_i  (wb_m2s_spi_adr[4:2]),
      .dat_i  (wb_m2s_spi_dat[7:0]),
      .we_i   (wb_m2s_spi_we),
      .cyc_i  (wb_m2s_spi_cyc),
      .stb_i  (wb_m2s_spi_stb),
      .dat_o  (spi_rdt_2),
      .ack_o  (wb_s2m_spi_ack),
      .inta_o (spi2_irq),
      // SPI interface
      .sck_o  (o_sclk),
      .ss_o   (o_cs_n),
      .mosi_o (o_mosi),
      .miso_i (i_miso));
   
   assign wb_s2m_spi_err = 1'b0;
   assign wb_s2m_spi_rty = 1'b0;



    // ============================================
    //                  UART 1
    // ============================================  

   wire [7:0] 		       uart1_rdt;
   assign wb_s2m_uart1_dat = {56'd0, uart1_rdt};
   assign wb_s2m_uart1_err = 1'b0;
   assign wb_s2m_uart1_rty = 1'b0;

   uart_top uart16550_0
     (// Wishbone slave interface

      .wb_clk_i	(clk),
      .wb_rst_i	(wb_rst),
      .wb_adr_i	(wb_m2s_uart1_adr[4:2]),
      .wb_dat_i	(wb_m2s_uart1_dat[7:0]),
      .wb_we_i	(wb_m2s_uart1_we),
      .wb_cyc_i	(wb_m2s_uart1_cyc),
      .wb_stb_i	(wb_m2s_uart1_stb),
      .wb_dat_o	(uart1_rdt),
      .wb_ack_o	(wb_s2m_uart1_ack),

      // Outputs
      .int_o     (uart1_irq),
      .stx_pad_o (o_uart1_tx),
      .rts_pad_o (), // intentionally left unconnected
      .dtr_pad_o (), // intentionally left unconnected

      // Inputs
      .srx_pad_i (i_uart1_rx),
      .cts_pad_i (1'b0),
      .dsr_pad_i (1'b0),
      .ri_pad_i  (1'b0),
      .dcd_pad_i (1'b0));


    // ============================================
    //                  UART 2
    // ============================================  

   wire [7:0] 		       uart2_rdt;
   assign wb_s2m_uart2_dat = {56'd0, uart2_rdt};
   assign wb_s2m_uart2_err = 1'b0;
   assign wb_s2m_uart2_rty = 1'b0;

   uart_top uart16550_1
     (// Wishbone slave interface

      .wb_clk_i	(clk),
      .wb_rst_i	(wb_rst),
      .wb_adr_i	(wb_m2s_uart2_adr[4:2]),
      .wb_dat_i	(wb_m2s_uart2_dat[7:0]),
      .wb_we_i	(wb_m2s_uart2_we),
      .wb_cyc_i	(wb_m2s_uart2_cyc),
      .wb_stb_i	(wb_m2s_uart2_stb),
      .wb_dat_o	(uart2_rdt),
      .wb_ack_o	(wb_s2m_uart2_ack),

      // Outputs
      .int_o     (uart2_irq),
      .stx_pad_o (o_uart2_tx),
      .rts_pad_o (), // intentionally left unconnected
      .dtr_pad_o (), // intentionally left unconnected

      // Inputs
      .srx_pad_i (i_uart2_rx),
      .cts_pad_i (1'b0),
      .dsr_pad_i (1'b0),
      .ri_pad_i  (1'b0),
      .dcd_pad_i (1'b0));

    // ============================================
    //                  GPIO
    // ============================================  

    // kept as 32 bits for now!

    wire [31:0]         gpio_rdt;
    assign wb_s2m_gpio_dat = {32'd0, gpio_rdt};


   gpio_top #(
    .NO_OF_GPIO_PINS(NO_OF_GPIO_PINS),
    .NO_OF_SHARED_PINS(NO_OF_SHARED_PINS)
   ) gpio_module (
        .wb_clk_i     (clk), 
        .wb_rst_i     (wb_rst), 
        .wb_cyc_i     (wb_m2s_gpio_cyc), 
        .wb_adr_i     ({wb_m2s_gpio_adr[4:2],2'b0}), 
        .wb_dat_i     (wb_m2s_gpio_dat[31:0]),                  // sent 32 bits!
        .wb_sel_i     (wb_m2s_gpio_sel),
        .wb_we_i      (wb_m2s_gpio_we), 
        .wb_stb_i     (wb_m2s_gpio_stb), 
        .wb_dat_o     (gpio_rdt),                               // data out side is also 32 bits!
        .wb_ack_o     (wb_s2m_gpio_ack), 
        .wb_err_o     (wb_s2m_gpio_err),
        .wb_inta_o    (gpio_irq),
        // gpio signals 
        .i_gpio(i_gpio_),
        .o_gpio(o_gpio_),
        .en_gpio(en_gpio_),
        .io_sel(io_sel)
        );
    assign wb_s2m_gpio_rty = 1'b0;

    assign wb_s2m_i2c_dat[63:8] = 'h0;
    i2c_master_top  i2c_master_inst (
        .wb_clk_i     (clk), 
        .wb_rst_i     (1'b0), 
        .arst_i       (reset_n),
        .wb_cyc_i     (wb_m2s_i2c_cyc), 
        .wb_adr_i      ({wb_m2s_i2c_adr[4:2]}), 
        .wb_dat_i     (wb_m2s_i2c_dat[7:0]), 
        .wb_we_i      (wb_m2s_i2c_we), 
        .wb_stb_i     (wb_m2s_i2c_stb), 
        .wb_dat_o     (wb_s2m_i2c_dat[7:0]),
        .wb_ack_o     (wb_s2m_i2c_ack), 
        .wb_inta_o    (i2c_irq),
        // i2c signals 
        .scl_pad_i (i_scl),
        .scl_pad_o (o_scl),
        .scl_padoen_o (o_scl_oen),
        .sda_pad_i (i_sda),
        .sda_pad_o (o_sda),
        .sda_padoen_o (o_sda_oen)
        );
        assign wb_s2m_i2c_err = 1'b0;
        assign wb_s2m_i2c_rty = 1'b0;



    // ============================================
    //            SRAM Memory Instances
    // ============================================    

    // needs to be changed internally the module to accomodate 64 bits!! [for dat_i, dat_o]

// `ifdef USE_SRAM
//     sram_8k_wrapper data_mem_inst (
// `elsif PD_BUILD
//     sram_8k_wrapper data_mem_inst (
// `else 
//     data_mem_cache #(
//         .DEPTH(DMEM_DEPTH)
//     ) data_mem_inst (
// `endif
//         .clk_i       (clk            ),
//         .rst_i       (wb_rst         ),
//         .cyc_i       (wb_m2s_dmem_cyc), 
//         .stb_i       (wb_m2s_dmem_stb),
// `ifdef USE_SRAM
//         .adr_i       (wb_m2s_dmem_adr[12:2]),
// `elsif PD_BUILD
//         .adr_i       (wb_m2s_dmem_adr[12:2]),
// `else
//         .adr_i       (wb_m2s_dmem_adr),
// `endif
//         .we_i        (wb_m2s_dmem_we ),
//         .sel_i       (wb_m2s_dmem_sel),
//         .dat_i       (wb_m2s_dmem_dat),
//         .dat_o       (wb_s2m_dmem_dat),
//         .ack_o       (wb_s2m_dmem_ack)
//     );


// TODO: revision
logic [31:0] imem_inst;

// inconsistency here wb signal is 32 bits [extend to 64], current_pc is 64 bits!
assign imem_addr = (sel_boot_rom | core_halted) ? {32'd0 , wb_m2s_imem_adr} : current_pc;
          
// `ifdef USE_SRAM
//     sram_32k_wrapper inst_mem_inst (
// `elsif PD_BUILD
//     sram_32k_wrapper inst_mem_inst (
// `else 
//     data_mem #(
//         .DEPTH(IMEM_DEPTH)
//     ) inst_mem_inst (
// `endif
//         .clk_i       (clk            ),
//         .rst_i       (wb_rst         ),
//         .cyc_i       ((sel_boot_rom | core_halted) ?  wb_m2s_imem_cyc : 1'b1), 
//         .stb_i       ((sel_boot_rom | core_halted) ?  wb_m2s_imem_stb : 1'b1),
// `ifdef USE_SRAM
//         .adr_i       (imem_addr[14:2]),
// `elsif PD_BUILD
//         .adr_i       (imem_addr[14:2]),
// `else
//         .adr_i       (imem_addr),
// `endif
//         .we_i        ((sel_boot_rom | core_halted) & wb_m2s_imem_we),
//         .sel_i       (wb_m2s_imem_sel),
//         .dat_i       (wb_m2s_imem_dat),
//         .dat_o       (wb_s2m_imem_dat),
//         .ack_o       (wb_s2m_imem_ack)
//     );

    logic [31:0] imem_addr2_ff;

    always_ff @(posedge clk, negedge reset_n) begin 
        if(~reset_n)
            imem_addr2_ff <=  'b0;
        else 
            imem_addr2_ff <=  imem_addr[2];
    end
    assign imem_inst = imem_addr2_ff ? wb_s2m_imem_dat[63:32] : wb_s2m_imem_dat[31:0];

    // Modules would most likely need to be updated internally to accomodate 64 bit wide _dat signals!


    // ============================================
    //                 CLINT INSTANCE
    // ============================================

    logic msip_out;
    clint_top clint_inst (
        .clk_i       (clk            ),
        .rst_i       (wb_rst),
        .cyc_i       (wb_m2s_clint_cyc), 
        .stb_i       (wb_m2s_clint_stb),
        .adr_i       (wb_m2s_clint_adr),
        .we_i        (wb_m2s_clint_we ),
        .sel_i       (wb_m2s_clint_sel),
        .dat_i       (wb_m2s_clint_dat),
        .dat_o       (wb_s2m_clint_dat),
        .ack_o       (wb_s2m_clint_ack),
        .halt        (core_halted),
        .msip_out    (msip_out),
        .timer_irq   (timer_irq)
    );



    // ============================================
    //                 PTC INSTANCE
    // ============================================


    ptc_top ptc_top_inst(

            // Wishbone Interface
            .wb_clk_i     (clk), 
            .wb_rst_i     (wb_rst        ), 
            .wb_cyc_i     (wb_m2s_ptc_cyc), 
            .wb_adr_i     ({10'b0,wb_m2s_ptc_adr[5:2],2'b0}), 
            .wb_dat_i     (wb_m2s_ptc_dat), 
            .wb_sel_i     (4'b1111),
            .wb_we_i      (wb_m2s_ptc_we), 
            .wb_stb_i     (wb_m2s_ptc_stb), 
            .wb_dat_o     (wb_s2m_ptc_dat),
            .wb_ack_o     (wb_s2m_ptc_ack), 
            .wb_err_o     (wb_s2m_ptc_err),
            .wb_inta_o    (ptc_irq),

            // External PTC Interface
            .gate_clk_pad_i (1'b0), // not using external clk
            .pwm_pad_o      (pwm_pad_o),
            .oen_padoen_o   (pwm_padoen_o)
    );
    assign wb_s2m_ptc_rty = 1'b0;


    // ============================================
    //                   BOOT ROM
    // ============================================

	logic [31:0] rom_inst_ff;
	`ifdef USE_SRAM
	    tsmc_rom_1k #(
		.PreloadFilename("/home/qamar/Desktop/RivRtos/src/tb/rom.hex")		
		)tsmc_rom_inst (
		.Q(rom_inst_ff),
		.ADR(current_pc[9:2]),
		.ME(sel_boot_rom),
		.OE(reset_n),
		.CLK(clk)
		);
	`elsif PD_BUILD
	    tsmc_rom_1k #(
		.PreloadFilename("/home/qamar/Desktop/RivRtos/src/tb/rom.hex")		
		)tsmc_rom_inst (
		.Q(rom_inst_ff),
		.ADR(current_pc[9:2]),
		.ME(sel_boot_rom),
		.OE(reset_n),
		.CLK(clk)
		);
	`else
	    logic [31:0] rom_inst;
	    rom rom_instance(
		.addr     (current_pc[11:0]),
		.inst     (rom_inst)
	    );

	    // register after boot rom (to syncronize with the pipeline and inst mem)
	    n_bit_reg #(
		.n(32)
	    ) rom_inst_reg (
		.clk(clk),
		.reset_n(reset_n & ~dbg_ndmreset),
		.data_i(rom_inst),
		.data_o(rom_inst_ff),
		.wen(if_id_reg_en)
	    );

	`endif

    // needs to be changed? or no? [current_pc width?]

    // Inst selection mux
    assign sel_boot_rom = &current_pc[31:12]; // 0xfffff000 - to - 0xffffffff 
    always @(posedge clk, negedge reset_n) begin 
        if(~reset_n) sel_boot_rom_ff <= 'b0;
        else         sel_boot_rom_ff <= sel_boot_rom;
    end
    mux2x1 #(
        .n(32)
    ) rom_imem_inst_sel_mux (
        .in0    (imem_inst      ),
        .in1    (rom_inst_ff    ),
        .sel    (sel_boot_rom_ff),
        .out_   (inst           )
    );


    // module needs to be changed internally to accomodate 64 bit _dat signals!


    // ============================================
    //                   Debug Unit
    // ============================================
		debug_top debug_top_inst
			(
            `ifndef USE_FPGA_JTAG
				.tms_i		(tms_i),
				.tck_i		(tck_i),
				.trstn_i	(reset_n),
				.tdi_i		(tdi_i),
				.tdo_o		(tdo_o),
            `endif

				.rst_i		(~reset_n),
				.clk_i		(clk),

				.resumeack_i(onebit_sig_e'(core_resumeack)),
				.running_i	(onebit_sig_e'(core_running)),
				.halted_i	(onebit_sig_e'(core_halted)),

				.haltreq_o	(dbg_haltreq),
				.resumereq_o(dbg_resumereq),
				.ndmreset_o	(dbg_ndmreset),

				.ar_en_o	(dbg_ar_en),
				.ar_wr_o	(dbg_ar_wr),
				.ar_ad_o	(dbg_ar_ad),
				.ar_di_i	(dbg_ar_di),
				.ar_do_o	(dbg_ar_do),
				.ar_done_i	(onebit_sig_e'(dbg_ar_done)),

				.am_en_o	(dbg_am_en),
				.am_wr_o	(dbg_am_wr),
				.am_st_o	(dbg_am_st),
				.am_ad_o	(dbg_am_ad),
				.am_di_i	(dbg_am_di),
				.am_do_o	(dbg_am_do),
				.am_done_i	(onebit_sig_e'(dbg_am_done))
			);


    // module needs to be changed internally to accomodate 64 bit _dat signals!


    // ============================================
    //                      PLIC
    // ============================================
    localparam int PLIC_NUM_CONTEXTS = 2;
    logic [PLIC_NUM_CONTEXTS-1:0] irq_mode_vec;
    logic m_external_irq;
    logic s_external_irq;
    assign m_external_irq = irq_mode_vec[0]; // M-mode external interrupt to core (MEIP)
    assign s_external_irq = irq_mode_vec[1]; // S-mode external interrupt to core (SEIP)
    // Platform Level Interrupt Controller, according the riscv spec
    plic_top #(
        .NUM_SOURCES_P (7),
        .NUM_CONTEXTS_P(PLIC_NUM_CONTEXTS)
    ) plic_inst (
        .wb_clk_i    (clk             ),
        .wb_rst_i    (wb_rst          ),
        .wb_cyc_i    (wb_m2s_plic_cyc),
        .wb_stb_i    (wb_m2s_plic_stb),
        .wb_adr_i    (wb_m2s_plic_adr[23:0]),
        .wb_we_i     (wb_m2s_plic_we ),
        .wb_sel_i    (wb_m2s_plic_sel),
        .wb_dat_i    (wb_m2s_plic_dat),
        .wb_dat_o    (wb_s2m_plic_dat),
        .wb_ack_o    (wb_s2m_plic_ack),
        .int_sources({uart2_irq,uart1_irq, spi_flash_irq, spi2_irq, gpio_irq, i2c_irq, ptc_irq}), // lsb has the small id number so high priority incase of priority clash
        .irq_pending_vec(irq_mode_vec)
    );
    
endmodule : soc_top