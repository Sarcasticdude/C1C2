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
    parameter NO_OF_SHARED_PINS = 15,
    // Optional BRAM preload for the non-MIG axi_mem_slave path (single-clock
    // BRAM-boot diagnostic). Empty by default = no preload (sim / MIG flows).
    parameter MEM_INIT_FILE = "",
    // Non-MIG axi_mem_slave size. 256KB (1<<18) is the validated sim default
    // (Common Issue #22). The single-clock FPGA diagnostic overrides this to a
    // smaller power-of-2 that Vivado can elaborate as BRAM (the 256KB byte array
    // exceeds Vivado's 1M-bit single-variable RTL limit).
    parameter MEM_SLAVE_BYTES = (1 << 18)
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

    ,
    // SD card, native 4-bit bus (LiteSDCard, sdcard_wrap). The board top owns the IOBUFs:
    // pin = oe ? o : Z, with pull-ups on CMD and DAT[3:0]. The card-detect pin stays on GPIO.
    output logic        sd_clk_o,
    output logic        sd_cmd_o,
    output logic        sd_cmd_oe,
    input  logic        sd_cmd_i,
    output logic [3:0]  sd_dat_o,
    output logic        sd_dat_oe,
    input  logic [3:0]  sd_dat_i
`ifdef ETH_NV
    ,
`ifdef ETH_GMII
    // ETH_NV + ETH_GMII (VC707): the NIC's MAC on an on-chip GMII. The board top owns the Xilinx
    // 1G PCS/PMA (SGMII to the 88E1111) and the MDIO IOBUF; eth_gmii_rst is synchronous to
    // eth_gmii_clk. As on the Concordia-2 multicore VC707 build (feat/ace-interconnect).
    input  logic        eth_gmii_clk,
    input  logic        eth_gmii_rst,
    input  logic        eth_gmii_clk_en,
    input  logic [7:0]  eth_gmii_rxd,
    input  logic        eth_gmii_rx_dv,
    input  logic        eth_gmii_rx_er,
    output logic [7:0]  eth_gmii_txd,
    output logic        eth_gmii_tx_en,
    output logic        eth_gmii_tx_er,
    input  logic [1:0]  eth_gmii_speed,
`else
    // ETH_NV: RTL8211E RGMII PHY. The wrapper owns the 125 MHz MMCM, the RX IDELAYs and the
    // MDIO IOBUF; gtx_rst is synchronous to gtx_clk.
    input  logic        eth_gtx_clk,
    input  logic        eth_gtx_clk90,
    input  logic        eth_gtx_rst,
    input  logic        eth_rgmii_rx_clk,
    input  logic [3:0]  eth_rgmii_rxd,
    input  logic        eth_rgmii_rx_ctl,
    output logic        eth_rgmii_tx_clk,
    output logic [3:0]  eth_rgmii_txd,
    output logic        eth_rgmii_tx_ctl,
`endif
    output logic        eth_mdc,
    output logic        eth_mdio_o,
    output logic        eth_mdio_oe,
    input  logic        eth_mdio_i,
    output logic        eth_phy_rst_n
`endif
`ifdef C1C2
    ,
    // C1C2: the secure zone (src/soc/c1c2/c1c2_zone.sv). Console of the secure core, its
    // alert lines, and the two states it sets at the end of boot (for LEDs).
    output logic        c1_uart_tx_o,
    input  logic        c1_uart_rx_i,
    output logic        c1_alert_fatal_o,
    output logic        c1_alert_recov_o,
    output logic        c1_c2_release_o,
    output logic        c1_app_lock_o
`endif
    
`ifndef USE_FPGA_JTAG
    , 
    input logic tck_i,
    input logic tdi_i,
    input logic tms_i,
    output logic tdo_o
`endif

`ifdef DDR4_AXKU5
    // Alinx AXKU5: DDR4 IP (ddr4_v2_2, src/axku5/create_ddr4_ip.tcl) replaces the
    // 7-series MIG behind the SAME axi_mig_id_adapter / axi_cdc path.
    ,
    output wire         c0_ddr4_act_n,
    output wire [16:0]  c0_ddr4_adr,
    output wire [1:0]   c0_ddr4_ba,
    output wire [0:0]   c0_ddr4_bg,
    output wire [0:0]   c0_ddr4_cke,
    output wire [0:0]   c0_ddr4_odt,
    output wire [0:0]   c0_ddr4_cs_n,
    output wire [0:0]   c0_ddr4_ck_t,
    output wire [0:0]   c0_ddr4_ck_c,
    output wire         c0_ddr4_reset_n,
    inout  wire [3:0]   c0_ddr4_dm_dbi_n,
    inout  wire [31:0]  c0_ddr4_dq,
    inout  wire [3:0]   c0_ddr4_dqs_t,
    inout  wire [3:0]   c0_ddr4_dqs_c,

    // 200 MHz differential reference (K22/K23); the IP owns the IBUFDS.
    input  wire         c0_sys_clk_p,
    input  wire         c0_sys_clk_n,
    // ACTIVE-HIGH. The MIG's sys_rst below is active-LOW; the DDR4 IP's is not.
    input  wire         ddr4_sys_rst,
`elsif DDR3_VC707
    // Xilinx VC707: DDR3 SODIMM MT8JTF12864HZ-1G6 (1 GB, x64) via the 7-series MIG generated
    // from src/vc707/mig_vc707.prj (src/soc/mig_vc707; regen_mig_vc707.tcl). Same AXI contract
    // (64-bit data, 6-bit IDs); 30-bit AXI address. ui_clk = 200 MHz (800 MHz memory clock,
    // 4:1). The MIG takes the board's 200 MHz differential system clock itself (it is also
    // the IDELAY reference) and an ACTIVE-HIGH reset.
    ,
    inout  wire [63:0]  ddr3_dq,
    inout  wire [7:0]   ddr3_dqs_p,
    inout  wire [7:0]   ddr3_dqs_n,
    output wire [13:0]  ddr3_addr,
    output wire [2:0]   ddr3_ba,
    output wire         ddr3_ras_n,
    output wire         ddr3_cas_n,
    output wire         ddr3_we_n,
    output wire         ddr3_reset_n,
    output wire [0:0]   ddr3_ck_p,
    output wire [0:0]   ddr3_ck_n,
    output wire [0:0]   ddr3_cke,
    output wire [0:0]   ddr3_cs_n,
    output wire [7:0]   ddr3_dm,
    output wire [0:0]   ddr3_odt,

    input  wire         sys_clk_p,
    input  wire         sys_clk_n,
    input  wire         sys_rst,
`elsif DDR3_NV
    // Digilent Nexys Video: DDR3 MT41K256M16HA-125 (512 MB, x16) via the 7-series MIG
    // regenerated from mig_nv.prj (src/soc/mig_nv). Same AXI contract as the DDR2 MIG
    // (64-bit data, 6-bit IDs, ROUND_ROBIN, STRICT); 29-bit AXI address. No CS pin.
    // ui_clk = 100 MHz (400 MHz memory clock, 4:1). Clocking as on the A7:
    // SystemClock / ReferenceClock = No Buffer, wrapper owns IBUF + 200 MHz PLLE2.
    ,
    inout  wire [15:0]  ddr3_dq,
    inout  wire [1:0]   ddr3_dqs_p,
    inout  wire [1:0]   ddr3_dqs_n,
    output wire [14:0]  ddr3_addr,
    output wire [2:0]   ddr3_ba,
    output wire         ddr3_ras_n,
    output wire         ddr3_cas_n,
    output wire         ddr3_we_n,
    output wire         ddr3_reset_n,
    output wire [0:0]   ddr3_ck_p,
    output wire [0:0]   ddr3_ck_n,
    output wire [0:0]   ddr3_cke,
    output wire [1:0]   ddr3_dm,
    output wire [0:0]   ddr3_odt,

    input  wire         sys_clk_i,
    input  wire         clk_ref_i,
    input  wire         sys_rst,
`else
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

    // MIG system interface — stock Nexys A7-100T board preset with project
    // tweaks: SystemClock=No Buffer (wrapper-side IBUF feeds both MIG and the
    // refclk PLLE2 from one tap, avoiding double-IBUF on sys_clk_i),
    // ReferenceClock=No Buffer (the 200 MHz IDELAYCTRL refclk arrives via
    // clk_ref_i, generated by a PLLE2 in soc_top_synth_wrapper.sv — fixes
    // WPWS = -4.736 ns that the prior "Use System Clock" mode caused), and
    // UIExtraClocks=0 (no downstream MMCM). See Common Issues #29, #30, #41.
    input  wire         sys_clk_i,
    input  wire         clk_ref_i,
    input  wire         sys_rst,
`endif // DDR4_AXKU5

    // MIG status
    output wire         init_calib_complete,
    output wire         ui_clk_o,
    output wire         ui_clk_sync_rst_o,
    output wire         mmcm_locked_o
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
    (* keep = "true", dont_touch = "true", mark_debug = "true" *) logic core_halted;

    // hw048: mark for ILA — hypothesis is resumereq pulses too briefly,
    // causing core_dbg_fsm to halt after 1 instruction. Need ILA visibility.
    logic dbg_haltreq;
    logic dbg_resumereq;
    logic dbg_ndmreset;
`ifdef C1C2
    // what the debug module asks for; dbg_haltreq / dbg_ndmreset are these gated with
    // the secure core's C2_DEBUG_EN (assigned next to the application core's reset)
    logic dbg_haltreq_dm, dbg_ndmreset_dm;
`endif

    logic        dbg_ar_en;
    logic        dbg_ar_wr;
    logic [15:0] dbg_ar_ad;
    logic        dbg_ar_done;
    logic [63:0] dbg_ar_di;                     // changed to 64 bits
    logic [63:0] dbg_ar_do;                     // changed to 64 bits

    (* keep = "true", dont_touch = "true", mark_debug = "true" *) logic dbg_am_en;
    logic        dbg_am_wr;
    logic [2:0]  dbg_am_st;
    logic [31:0] dbg_am_ad;
    logic [63:0] dbg_am_di;                     // changed to 64 bits
    logic [63:0] dbg_am_do;                     // changed to 64 bits
    logic        dbg_am_done;
    wire  [7:0]  dbg_led_int;   // BSCAN_LED_DEBUG sticky-probe bus from debug_top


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


`ifndef PD_BUILD
        logic if_id_reg_en;
`endif
    logic timer_irq;
    // 64-bit CLINT mtime, driven by clint_top below, consumed by the core's
    // csr_file for the `time` CSR (0xC01 / rdtime). Name matches the
    // rv64imac_top `mtime_i` input port so the `.*` connection binds it.
    logic [63:0] mtime_i;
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
 `define IDBG
    `IDBG wire         icache_axi_arvalid_o;
    `IDBG wire         icache_axi_arready_i;
    `IDBG wire  [31:0] icache_axi_araddr_o;
    wire   [3:0] icache_axi_arid_o;
    `IDBG wire   [7:0] icache_axi_arlen_o;
    `IDBG wire   [1:0] icache_axi_arburst_o;

    // Read Data Channel
    `IDBG wire         icache_axi_rvalid_i;
    `IDBG wire         icache_axi_rready_o;
    `IDBG wire  [63:0] icache_axi_rdata_i;
    `IDBG wire   [1:0] icache_axi_rresp_i;
    wire   [3:0] icache_axi_rid_i;
    `IDBG wire         icache_axi_rlast_i;











    // ============================================
    //  Uncached AXI Signals (peripheral bypass)
    // ============================================
    // UDBG: mark_debug the core's uncached MMIO master + UART wb path nets for
    // the silicon-only UNCACHED-STORE-WEDGE ILA (ILA_UNCSTORE). Gated so
    // production builds stay clean. TEMPORARY — see TEMPORARY_FPGA_CHANGES.md.
 `define UDBG
    // Write Address Channel
    `UDBG wire         uncached_axi_awvalid_o;
    `UDBG wire         uncached_axi_awready_i;
    `UDBG wire  [31:0] uncached_axi_awaddr_o;
    wire   [3:0] uncached_axi_awid_o;
    wire   [7:0] uncached_axi_awlen_o;
    wire   [1:0] uncached_axi_awburst_o;
    // Write Data Channel
    `UDBG wire         uncached_axi_wvalid_o;
    `UDBG wire         uncached_axi_wready_i;
    `UDBG wire  [63:0] uncached_axi_wdata_o;
    `UDBG wire   [7:0] uncached_axi_wstrb_o;
    wire         uncached_axi_wlast_o;
    // Write Response Channel
    `UDBG wire         uncached_axi_bvalid_i;
    `UDBG wire         uncached_axi_bready_o;
    `UDBG wire   [1:0] uncached_axi_bresp_i;
    wire   [3:0] uncached_axi_bid_i;
    // Read Address Channel
    `UDBG wire         uncached_axi_arvalid_o;
    `UDBG wire         uncached_axi_arready_i;
    `UDBG wire  [31:0] uncached_axi_araddr_o;
    wire   [3:0] uncached_axi_arid_o;
    wire   [7:0] uncached_axi_arlen_o;
    wire   [1:0] uncached_axi_arburst_o;
    // Read Data Channel
    `UDBG wire         uncached_axi_rvalid_i;
    `UDBG wire         uncached_axi_rready_o;
    `UDBG wire  [63:0] uncached_axi_rdata_i;
    wire   [1:0] uncached_axi_rresp_i;
    wire   [3:0] uncached_axi_rid_i;
    wire         uncached_axi_rlast_i;

    // ============================================
    //              RISC-V Processor Core
    // ============================================ 
    // C1C2: the application core stays in reset until the secure core releases it
    // (C2_RELEASE in c1s_sysctrl, which the secure core can set only with APP_LOCK). The
    // rest of the SoC runs meanwhile: the secure core loads the images through it.
`ifdef C1C2
    logic c1_c2_release, c1_c2_debug_en, c1_mbx_irq;
    wire  c2_core_reset_n = reset_n & ~dbg_ndmreset & c1_c2_release;
    assign dbg_haltreq  = dbg_haltreq_dm  & c1_c2_debug_en;
    assign dbg_ndmreset = dbg_ndmreset_dm & c1_c2_debug_en;
`else
    wire  c2_core_reset_n = reset_n & ~dbg_ndmreset;
`endif
    rv64imac_top #(
        .P(P),
        .DMEM_DEPTH(DMEM_DEPTH),
        .IMEM_DEPTH(IMEM_DEPTH)
    ) rv64imac_core_inst (
        .reset_n(c2_core_reset_n),
        .*
    );

  // ============================================
    //         AXI Interconnect for D-Cache
    // ============================================

    // Y2: forward-declare MIG-domain CDC clock/reset. Driven later inside
    // the `ifdef USE_MIG_DDR2` block from ui_clk / aresetn_r. When
    // Y2_DUAL_CLOCK is undefined these wires exist but are unused —
    // axi_intercon.vh ties dst_clk_i/dst_rst_ni to clk/reset_n in the
    // `else branch. See CLAUDE.md Common Issue #32.
    wire mig_clk_for_xbar;
    wire mig_aresetn_for_xbar;

    // dbg_sb_* (DM Access-Memory master signals) declared HERE, before the
    // axi_intercon.vh include, because the .vh forward-references them and VCS
    // requires declaration-before-use (Verilator/Vivado tolerate the forward ref).
    // Driven by the DBGA FSM further below. Issue-18 / F-A7 keep+dont_touch attrs preserved.
    (* keep = "true", dont_touch = "true", mark_debug = "true" *) reg dbg_sb_awvalid;
    (* keep = "true", dont_touch = "true", mark_debug = "true" *) reg dbg_sb_wvalid;
    (* keep = "true", dont_touch = "true", mark_debug = "true" *) reg dbg_sb_arvalid;
    (* keep = "true", dont_touch = "true", mark_debug = "true" *) reg dbg_sb_rready;
    (* keep = "true", dont_touch = "true" *)                     reg dbg_sb_wlast;
    (* keep = "true", dont_touch = "true" *)                     reg dbg_sb_bready;
    (* keep = "true", dont_touch = "true" *) reg dbg_sb_arid;
    reg [31:0] dbg_sb_awaddr,  dbg_sb_araddr;
    reg [63:0] dbg_sb_wdata;
    reg  [7:0] dbg_sb_wstrb;
    reg [63:0] dbg_sb_rdata_q;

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

    // --- MIG DDR2 mode: ID adapter + MIG controller ---

    // Internal AXI wires between ID adapter and MIG (6-bit IDs)
    wire [5:0]  mig_awid;
    (* mark_debug = "true" *) wire [31:0] mig_awaddr;
    wire [7:0]  mig_awlen;
    wire [2:0]  mig_awsize;
    wire [1:0]  mig_awburst;
    wire        mig_awlock;
    wire [3:0]  mig_awcache;
    wire [2:0]  mig_awprot;
    wire [3:0]  mig_awqos;
    (* mark_debug = "true" *) wire        mig_awvalid;
    (* mark_debug = "true" *) wire        mig_awready;

    (* mark_debug = "true" *) wire [63:0] mig_wdata;
    (* mark_debug = "true" *) wire [7:0]  mig_wstrb;
    (* mark_debug = "true" *) wire        mig_wlast;
    (* mark_debug = "true" *) wire        mig_wvalid;
    (* mark_debug = "true" *) wire        mig_wready;

    wire [5:0]  mig_bid;
    wire [1:0]  mig_bresp;
    (* mark_debug = "true" *) wire        mig_bvalid;
    (* mark_debug = "true" *) wire        mig_bready;

    wire [5:0]  mig_arid;
    wire [31:0] mig_araddr;
    wire [7:0]  mig_arlen;
    wire [2:0]  mig_arsize;
    wire [1:0]  mig_arburst;
    wire        mig_arlock;
    wire [3:0]  mig_arcache;
    wire [2:0]  mig_arprot;
    wire [3:0]  mig_arqos;
    (* mark_debug = "true" *) wire        mig_arvalid;
    (* mark_debug = "true" *) wire        mig_arready;

    wire [5:0]  mig_rid;
    wire [63:0] mig_rdata;
    wire [1:0]  mig_rresp;
    wire        mig_rlast;
    (* mark_debug = "true" *) wire        mig_rvalid;
    (* mark_debug = "true" *) wire        mig_rready;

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

    // Generate aresetn from ui_clk_sync_rst + init_calib_complete
    // 2026-06-08 Fix D: hold aresetn LOW until init_calib_complete=1.
    // Silicon evidence (Step 4/5 PC poll + ILA): with Fix B+C, core executes
    // OpenSBI but stalls on first DDR write inside relocation loop. Pattern:
    // dcache_axi_*valid=0 const, atomic_unit_stall=1, rob_stall_id=1 → core's
    // AXI requests never reach MIG. Root cause: axi_cdc.dst_rst_ni (driven
    // by aresetn_r below) was being released BEFORE init_calib_complete=1.
    // So axi_cdc dst-side FIFO accepted requests while MIG was still
    // calibrating (app_rdy=0); those requests got stuck in the CDC FIFO
    // forever — wedge cascades to ROB full, core stalls.
    //
    // Fix D: gate aresetn_r with init_calib_complete so the axi_cdc dst
    // domain only comes out of reset AFTER MIG is fully calibrated and ready.
    reg aresetn_r;
    always @(posedge ui_clk)
        aresetn_r <= (~ui_clk_sync_rst) & init_calib_complete;
    assign aresetn = aresetn_r;

    // Y2: drive forward-declared CDC clock/reset for axi_intercon.
    assign mig_clk_for_xbar      = ui_clk;
    assign mig_aresetn_for_xbar  = aresetn_r;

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
    // Phase 12-MIG-LITE bumps this to 8192 cycles to match the lite memory's
    // longer cal latency (a real MIG takes ~32k @ 81 MHz; the lite scales it down
    // so wall-clock stays manageable). The default 64 cycles is the fast path.
`ifdef BEHAVIORAL_DDR_MIG_LITE
    localparam int BEHAVIORAL_CALIB_THRESH = 8192;
    localparam int BEHAVIORAL_CALIB_BITS   = 14;
`else
    localparam int BEHAVIORAL_CALIB_THRESH = 50;
    localparam int BEHAVIORAL_CALIB_BITS   = 7;
`endif
    logic [BEHAVIORAL_CALIB_BITS-1:0] behavioral_calib_cnt;
    logic                              behavioral_calib_done;
    always_ff @(posedge ui_clk or posedge ui_clk_sync_rst) begin
        if (ui_clk_sync_rst) begin
            behavioral_calib_cnt  <= '0;
            behavioral_calib_done <= 1'b0;
        end else begin
            if (behavioral_calib_cnt < BEHAVIORAL_CALIB_THRESH[BEHAVIORAL_CALIB_BITS-1:0])
                behavioral_calib_cnt <= behavioral_calib_cnt + 1;
            behavioral_calib_done <= (behavioral_calib_cnt >= BEHAVIORAL_CALIB_THRESH[BEHAVIORAL_CALIB_BITS-1:0]);
        end
    end
    assign init_calib_complete = behavioral_calib_done;

`ifdef DDR3_NV
    // Tie off DDR3 physical pins (unused in sim).
    assign ddr3_addr    = '0;
    assign ddr3_ba      = '0;
    assign ddr3_cas_n   = 1'b1;
    assign ddr3_ck_n    = '0;
    assign ddr3_ck_p    = '0;
    assign ddr3_cke     = '0;
    assign ddr3_ras_n   = 1'b1;
    assign ddr3_we_n    = 1'b1;
    assign ddr3_reset_n = 1'b0;
    assign ddr3_dm      = '0;
    assign ddr3_odt     = '0;
    // ddr3_dq, ddr3_dqs_p, ddr3_dqs_n are inout — leave undriven.
`else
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
`endif // DDR3_NV

    // Behavioral AXI memory wired to the same mig_* nets the real MIG would have used.
    // Note: axi_behavioral_mem ignores awsize/awcache/awprot/awqos/awlock and the
    // matching ar* fields (subset port set, same as axi_mem_slave); they don't affect
    // functional behavior of the memory.
    // EXPECTED_CLK_PERIOD_PS is the surrogate of MIG's PHASER_REF clock-period
    // check — must match the TB's sys_clk_i period (stock-board MIG = 100 MHz).
    //
    // Phase 12-MIG-LITE (+define+BEHAVIORAL_DDR_MIG_LITE): override timing params
    // to simulate real-MIG calibration delay + multi-cycle latency + periodic
    // refresh stalls. The goal is to surface RTL bugs that hide on the 1-cycle
    // fast path — e.g. stores never draining because the LSU assumes 1-cycle
    // bvalid, or the L2 cache mis-handling back-pressure during refresh.
    // See OS_VERIFICATION_ALTERNATIVES_AND_MIG_ANALYSIS.md §1.
    axi_behavioral_mem #(
        .EXPECTED_CLK_PERIOD_PS   (10000),
        .CLK_PERIOD_TOLERANCE_PCT (5),
`ifdef BEHAVIORAL_DDR_SLOWDDR
        // SLOW-DDR sweep (2026-06-22, PLIC slow-DDR repro). Sim-only, gated.
        // Models real-MIG read-data latency (hundreds of cycles) which the fast
        // behavioural path collapses. Latencies are supplied by +define macros so
        // a single binary can be re-parameterised per-run is NOT possible (params
        // are elaboration-time); instead build one binary per latency point with
        // -DSLOWDDR_RLAT=<n>. Defaults below if the macro is absent.
`ifndef SLOWDDR_RLAT
    `define SLOWDDR_RLAT 200
`endif
`ifndef SLOWDDR_WLAT
    `define SLOWDDR_WLAT 100
`endif
        .INIT_CALIB_CYCLES        (8192),
        .READ_LATENCY_CYC         (`SLOWDDR_RLAT),
        .WRITE_RESP_LATENCY_CYC   (`SLOWDDR_WLAT),
        .REFRESH_PERIOD_CYC       (640),
        .REFRESH_STALL_CYC        (12)
`elsif BEHAVIORAL_DDR_MIG_LITE
        // Realistic MIG-like timing (Phase 12-MIG-LITE).
        // Real MIG cal ~32k @ 81 MHz ui_clk; use 8k here to keep Verilator wall-
        // clock manageable while still being 100× longer than fast default.
        .INIT_CALIB_CYCLES        (8192),
        .READ_LATENCY_CYC         (8),
        .WRITE_RESP_LATENCY_CYC   (6),
        // Refresh every ~640 cycles (matches 7.8 µs @ 81 MHz), stall 12 cycles.
        .REFRESH_PERIOD_CYC       (640),
        .REFRESH_STALL_CYC        (12)
`else
        // Fast default — 1-cycle behavioural (legacy Phase 12 behaviour).
        .INIT_CALIB_CYCLES        (64),
        .READ_LATENCY_CYC         (0),
        .WRITE_RESP_LATENCY_CYC   (0),
        .REFRESH_PERIOD_CYC       (0),
        .REFRESH_STALL_CYC        (0)
`endif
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
`ifdef DDR4_AXKU5
    // Alinx AXKU5 DDR4 controller (ddr4_v2_2, OOC IP). Same AXI slave contract
    // as the MIG below: 64-bit data, 6-bit IDs, no narrow bursts. 31-bit AXI
    // address (2 GB); axi_mig_id_adapter still masks to the 128 MB window.
    // The IP has no mmcm_locked or self-refresh/ZQ request ports: ui_clk_sync_rst
    // is held until its MMCM locks, so its inverse stands in for mmcm_locked.
    assign mmcm_locked   = ~ui_clk_sync_rst;
    assign app_sr_active = 1'b0;
    assign app_ref_ack   = 1'b0;
    assign app_zq_ack    = 1'b0;

    ddr4_0 u_ddr4 (
        .c0_ddr4_act_n             (c0_ddr4_act_n),
        .c0_ddr4_adr               (c0_ddr4_adr),
        .c0_ddr4_ba                (c0_ddr4_ba),
        .c0_ddr4_bg                (c0_ddr4_bg),
        .c0_ddr4_cke               (c0_ddr4_cke),
        .c0_ddr4_odt               (c0_ddr4_odt),
        .c0_ddr4_cs_n              (c0_ddr4_cs_n),
        .c0_ddr4_ck_t              (c0_ddr4_ck_t),
        .c0_ddr4_ck_c              (c0_ddr4_ck_c),
        .c0_ddr4_reset_n           (c0_ddr4_reset_n),
        .c0_ddr4_dm_dbi_n          (c0_ddr4_dm_dbi_n),
        .c0_ddr4_dq                (c0_ddr4_dq),
        .c0_ddr4_dqs_t             (c0_ddr4_dqs_t),
        .c0_ddr4_dqs_c             (c0_ddr4_dqs_c),
        .c0_init_calib_complete    (init_calib_complete),

        .c0_sys_clk_p              (c0_sys_clk_p),
        .c0_sys_clk_n              (c0_sys_clk_n),
        .sys_rst                   (ddr4_sys_rst),      // active HIGH
        .dbg_clk                   (),
        .dbg_bus                   (),

        .c0_ddr4_ui_clk            (ui_clk),
        .c0_ddr4_ui_clk_sync_rst   (ui_clk_sync_rst),
        .c0_ddr4_aresetn           (aresetn),

        .c0_ddr4_s_axi_awid        (mig_awid),
        .c0_ddr4_s_axi_awaddr      (mig_awaddr[30:0]),
        .c0_ddr4_s_axi_awlen       (mig_awlen),
        .c0_ddr4_s_axi_awsize      (mig_awsize),
        .c0_ddr4_s_axi_awburst     (mig_awburst),
        .c0_ddr4_s_axi_awlock      (mig_awlock),
        .c0_ddr4_s_axi_awcache     (mig_awcache),
        .c0_ddr4_s_axi_awprot      (mig_awprot),
        .c0_ddr4_s_axi_awqos       (mig_awqos),
        .c0_ddr4_s_axi_awvalid     (mig_awvalid),
        .c0_ddr4_s_axi_awready     (mig_awready),

        .c0_ddr4_s_axi_wdata       (mig_wdata),
        .c0_ddr4_s_axi_wstrb       (mig_wstrb),
        .c0_ddr4_s_axi_wlast       (mig_wlast),
        .c0_ddr4_s_axi_wvalid      (mig_wvalid),
        .c0_ddr4_s_axi_wready      (mig_wready),

        .c0_ddr4_s_axi_bid         (mig_bid),
        .c0_ddr4_s_axi_bresp       (mig_bresp),
        .c0_ddr4_s_axi_bvalid      (mig_bvalid),
        .c0_ddr4_s_axi_bready      (mig_bready),

        .c0_ddr4_s_axi_arid        (mig_arid),
        .c0_ddr4_s_axi_araddr      (mig_araddr[30:0]),
        .c0_ddr4_s_axi_arlen       (mig_arlen),
        .c0_ddr4_s_axi_arsize      (mig_arsize),
        .c0_ddr4_s_axi_arburst     (mig_arburst),
        .c0_ddr4_s_axi_arlock      (mig_arlock),
        .c0_ddr4_s_axi_arcache     (mig_arcache),
        .c0_ddr4_s_axi_arprot      (mig_arprot),
        .c0_ddr4_s_axi_arqos       (mig_arqos),
        .c0_ddr4_s_axi_arvalid     (mig_arvalid),
        .c0_ddr4_s_axi_arready     (mig_arready),

        .c0_ddr4_s_axi_rid         (mig_rid),
        .c0_ddr4_s_axi_rdata       (mig_rdata),
        .c0_ddr4_s_axi_rresp       (mig_rresp),
        .c0_ddr4_s_axi_rlast       (mig_rlast),
        .c0_ddr4_s_axi_rvalid      (mig_rvalid),
        .c0_ddr4_s_axi_rready      (mig_rready)
    );
`elsif DDR3_VC707
    // MIG 7-Series DDR3 Controller (VC707, src/soc/mig_vc707). AXI address 30 bits (1 GB
    // SODIMM): the low bits of the 32-bit adapter address. axi_mig_id_adapter masks to the
    // DRAM window (512 MB, as on the Nexys Video, so both boards share one memory map).
    mig_vc707 u_mig (
        // DDR3 Physical Interface
        .ddr3_addr              (ddr3_addr),
        .ddr3_ba                (ddr3_ba),
        .ddr3_cas_n             (ddr3_cas_n),
        .ddr3_ck_n              (ddr3_ck_n),
        .ddr3_ck_p              (ddr3_ck_p),
        .ddr3_cke               (ddr3_cke),
        .ddr3_ras_n             (ddr3_ras_n),
        .ddr3_reset_n           (ddr3_reset_n),
        .ddr3_we_n              (ddr3_we_n),
        .ddr3_dq                (ddr3_dq),
        .ddr3_dqs_n             (ddr3_dqs_n),
        .ddr3_dqs_p             (ddr3_dqs_p),
        .ddr3_cs_n              (ddr3_cs_n),
        .ddr3_dm                (ddr3_dm),
        .ddr3_odt               (ddr3_odt),
        .init_calib_complete    (init_calib_complete),
        .device_temp            (),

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

        // AXI Slave Interface
        .s_axi_awid             (mig_awid),
        .s_axi_awaddr           (mig_awaddr[29:0]),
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
        .s_axi_araddr           (mig_araddr[29:0]),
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

        // System clock (differential, buffered inside the MIG) and reset (active high)
        .sys_clk_p              (sys_clk_p),
        .sys_clk_n              (sys_clk_n),
        .sys_rst                (sys_rst)
    );
`elsif DDR3_NV
    // MIG 7-Series DDR3 Controller (Nexys Video, src/soc/mig_nv). Module name is the
    // same as the DDR2 MIG on purpose; the build reads exactly one of the two.
    // AXI address is 29 bits (512 MB): the low bits of the 32-bit adapter address,
    // exactly as the DDR4 path slices [30:0]. axi_mig_id_adapter still masks to its
    // DRAM window, so software sees the same map as on the A7 until that is widened.
    mig_7series_0 u_mig (
        // DDR3 Physical Interface
        .ddr3_addr              (ddr3_addr),
        .ddr3_ba                (ddr3_ba),
        .ddr3_cas_n             (ddr3_cas_n),
        .ddr3_ck_n              (ddr3_ck_n),
        .ddr3_ck_p              (ddr3_ck_p),
        .ddr3_cke               (ddr3_cke),
        .ddr3_ras_n             (ddr3_ras_n),
        .ddr3_reset_n           (ddr3_reset_n),
        .ddr3_we_n              (ddr3_we_n),
        .ddr3_dq                (ddr3_dq),
        .ddr3_dqs_n             (ddr3_dqs_n),
        .ddr3_dqs_p             (ddr3_dqs_p),
        .ddr3_dm                (ddr3_dm),
        .ddr3_odt               (ddr3_odt),
        .init_calib_complete    (init_calib_complete),
        .device_temp            (),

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

        // AXI Slave Interface
        .s_axi_awid             (mig_awid),
        .s_axi_awaddr           (mig_awaddr[28:0]),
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
        .s_axi_araddr           (mig_araddr[28:0]),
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

        // System Clock & Reset (No Buffer on both, as on the A7)
        .sys_clk_i              (sys_clk_i),
        .clk_ref_i              (clk_ref_i),
        .sys_rst                (sys_rst)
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

        // System Clock & Reset
        // SystemClock = "No Buffer"   → sys_clk_i arrives pre-IBUF'd from the wrapper.
        // ReferenceClock = "No Buffer" → clk_ref_i (200 MHz) driven externally
        //                                from the wrapper-side PLLE2.
        // UIExtraClocks = 0           → no ui_addn_clk_* outputs.
        .sys_clk_i              (sys_clk_i),
        .clk_ref_i              (clk_ref_i),
        .sys_rst                (sys_rst)
    );
`endif // DDR4_AXKU5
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
    // UDBG (ILA_UNCSTORE): the bridge->wb-interconnect bus is where the core's
    // uncached store first lands on the Wishbone side. Probing it + wb_m2s_uart1
    // lets the ILA tell whether the store dies at the AXI->wb bridge or inside
    // the wb interconnect.
    // NOTE: do NOT mark_debug the wishbone *data* nets (wb_*_dat). They feed the
    // inferred wishbone read-data return mux; keeping them blocks synth
    // constant-folding and leaves a multi-driver net
    // (gpio_module/wb_uart1_dat_o[0]) that opt_design rejects with [Opt 31-37].
    // The store DATA is fully visible on the AXI side (uncached_axi_wdata/wstrb),
    // so probing the wb *control/handshake* nets is sufficient.
    `UDBG wire [31:0] wb_m2s_io_adr;
    wire [63:0] wb_m2s_io_dat;
    wire  [7:0] wb_m2s_io_sel;
    `UDBG wire        wb_m2s_io_we;
    `UDBG wire        wb_m2s_io_cyc;
    `UDBG wire        wb_m2s_io_stb;
    wire [63:0] wb_s2m_io_dat;
    `UDBG wire        wb_s2m_io_ack;
    `UDBG wire        wb_s2m_io_err;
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

    // UART  (2026-06-12: mark_debug REMOVED from all wb_m2s_uart1_* — the
    // keep_hierarchy it forces on the wb_intercon re-exposes a benign
    // wb_uart1_dat_o multi-driver that opt normally resolves -> [Opt 31-37]
    // build failure. wb_m2s_io_* already shows whether the store reaches the
    // wb bus, so the UART-leg probes are not needed.)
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
    // Match wb_intercon's narrowed 4-bit
    // wb_dmem_sel_o (dmem is a 32-bit WB slave; the window is dead here).
    wire  [3:0] wb_m2s_dmem_sel;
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
    // hw067 fix: capture io_awaddr/io_araddr on the AXI AW/AR handshake
    // UNCONDITIONALLY (no !bridge_wb_stb gate). The old hw045 gate "only update
    // when WB idle" was sim-invisible-buggy on silicon: the running core's
    // uncached master presents AW concurrently with W, so io_awready can coincide
    // with bridge_wb_stb asserting — the gate then BLOCKS the capture for that
    // transaction, leaving io_captured_addr holding a stale/aligned addr[2].
    // Silicon-proven: core store to SCR@0x1C (addr[2]=1) routed as 0x18
    // (reg6/MSR, read-only) -> dropped; DM works because its serialized FSM
    // handshakes AW while WB is idle. Both the core UC FSM and the DM FSM are
    // strictly single-outstanding (wait for B/ack before the next request), so
    // a new AW never arrives mid-WB -> the gate is unnecessary, and capturing on
    // the handshake gives the correct addr[2] for the transaction the bridge is
    // about to process. The AW/AR handshake's address IS the next WB's address.
    reg [31:0] io_captured_addr;
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            io_captured_addr <= 32'd0;
        end else if (io_awvalid & io_awready) begin
            io_captured_addr <= io_awaddr;
        end else if (io_arvalid & io_arready) begin
            io_captured_addr <= io_araddr;
        end
    end

    // Use captured full byte address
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

    // hw043/hw045 fix: DM-path swizzle. store_aligner places data per AXI byte-lane;
    // peripherals (UART 8-bit, GPIO 32-bit) read low-bits. Without this swizzle,
    // DM writes at addr[2]=1 (LCR, LSR, etc.) put data at bits[63:32] but UART
    // reads bits[7:0] = 0. Confirmed by Agent 4 trace of bridge data path.
    wire dbg_upper_word = dbg_am_ad[2];
    wire [63:0] wb_s2m_io_dat_swiz_for_dbg = dbg_upper_word ?
        {wb_s2m_io_dat[31:0], wb_s2m_io_dat[63:32]} : wb_s2m_io_dat;

    load_aligner dbg_load_align (
        .addr       (dbg_am_ad[2:0]),
        .fun3       (dbg_am_st[2:0]),
        .rdata      (wb_s2m_io_dat_swiz_for_dbg),
        .aligned_data(dbg_wb_aligned_rdata)
    );

    wire [63:0] dbg_wb_aligned_wdata_swiz = dbg_upper_word ?
        {dbg_wb_aligned_wdata[31:0], dbg_wb_aligned_wdata[63:32]} : dbg_wb_aligned_wdata;
    wire  [7:0] dbg_wb_sel_swiz = dbg_upper_word ?
        {dbg_wb_sel[3:0], dbg_wb_sel[7:4]} : dbg_wb_sel;

    // Swizzle for 32-bit peripherals on the 64-bit WB bus (running-core bridge
    // path; unchanged).
    wire bridge_upper_word = bridge_wb_byte_addr[2];
    wire [63:0] bridge_wb_data_swizzled = bridge_upper_word ?
        {bridge_wb_data_o[31:0], bridge_wb_data_o[63:32]} : bridge_wb_data_o;
    wire  [7:0] bridge_wb_sel_swizzled = bridge_upper_word ?
        {bridge_wb_sel[3:0], bridge_wb_sel[7:4]} : bridge_wb_sel;
    wire [63:0] wb_rdata_deswizzled = bridge_upper_word ?
        {wb_s2m_io_dat[31:0], wb_s2m_io_dat[63:32]} : wb_s2m_io_dat;

    // hw071 fix (pipelined-WB STB -> classic-WB STB-hold adapter), shared by
    // BOTH the DBG_AXI_MEM and non-DBG io-bus paths below.
    //
    // ROOT CAUSE: the axi2wb bridge (aximwr2wbsp / aximrd2wbsp) is a *pipelined*
    // WISHBONE master. With i_wb_stall tied to 0 it asserts STB for exactly ONE
    // cycle (T1), then drops STB on T2 while holding CYC until the slave ACKs;
    // it also overwrites o_wb_data with 0 on T2 (the W skidbuffer has moved on).
    // The OpenCores i2c_master_top and simple_spi are *classic* WB slaves that
    // assert ACK one cycle AFTER they see STB (ack <= cyc&stb&~ack) and COMMIT
    // the access ON that ACK cycle (T2):
    //    i2c: wb_wacc = we & ack        -> reg write samples live wb_dat_i @ T2
    //    spi: wfwe = cyc&stb&adr&ack&we -> TX-FIFO load needs STB *and* ACK in
    //         the SAME cycle, and samples live wb_adr_i / wb_dat_i @ T2.
    // By T2 the bridge has dropped STB and zeroed the data, so the i2c write
    // latches 0x00 and the spi FIFO-load enable never fires (TX byte lost,
    // SPSR.SPIF never sets, the driver's poll hangs). uart16550 is immune: it
    // registers stb/cyc/adr/dat into *_is on T1 and uses those copies, never the
    // live T2 bus -- which is exactly why UART/CLINT pass while I2C/SPI fail.
    //
    // FIX: hold STB asserted (freezing ADR/DATA/SEL/WE) from the bridge STB pulse
    // until the slave ACK, presenting a single classic-WB access with STB and
    // ACK coincident. CYC already stays high until ack. The bridge ignores the
    // extra STB cycles (i_wb_stall=0; it only watches i_wb_ack). The core UC FSM
    // and the DM FSM are both strictly single-outstanding, so no new STB arrives
    // before the current ACK -- the hold is safe. Verilator-proven: perif_i2c_cfg
    // and perif_spi_tx_test both PASS; UART/GPIO/PTC/CLINT unaffected.
    reg        bridge_wb_stb_held_q;   // 1 once STB pulsed, until ACK/ERR
    reg [31:0] bridge_wb_adr_hold_q;
    reg [63:0] bridge_wb_data_hold_q;
    reg  [7:0] bridge_wb_sel_hold_q;
    reg        bridge_wb_we_hold_q;
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            bridge_wb_stb_held_q  <= 1'b0;
            bridge_wb_adr_hold_q  <= 32'd0;
            bridge_wb_data_hold_q <= 64'd0;
            bridge_wb_sel_hold_q  <= 8'd0;
            bridge_wb_we_hold_q   <= 1'b0;
        end else if (bridge_wb_cyc && bridge_wb_stb) begin
            // STB pulse cycle: capture the full request (data valid here).
            bridge_wb_stb_held_q  <= 1'b1;
            bridge_wb_adr_hold_q  <= bridge_wb_byte_addr;
            bridge_wb_data_hold_q <= bridge_wb_data_swizzled;
            bridge_wb_sel_hold_q  <= bridge_wb_sel_swizzled;
            bridge_wb_we_hold_q   <= bridge_wb_we;
        end else if (wb_s2m_io_ack || wb_s2m_io_err || !bridge_wb_cyc) begin
            // Drop the held STB on ACK/ERR (or if the cycle ends).
            bridge_wb_stb_held_q  <= 1'b0;
        end
    end

    // Effective (held) request: live during the STB pulse, captured copy after.
    //
    // keep/dont_touch on DATA and SEL (2026-10-01). MEASURED on silicon: every
    // Wishbone write reached its register carrying ZERO DATA -- the PLIC could
    // not be written, so Linux hung at local_irq_enable() between kfence_init()
    // and console_init(). Synthesis reported
    //     [Synth 8-5559] bridge_wb_data_eff[31:0] is connected to constant
    //                    driver, other driver is ignored
    // and the netlist confirms it: bridge_wb_adr_eff (25 nets) and
    // bridge_wb_stb_eff (4) survive, while bridge_wb_data_eff and
    // bridge_wb_sel_eff collapse to ZERO nets -- the same construct, optimised
    // away only on the data and byte-select paths. bridge_wb_data_o itself is
    // alive and correct, so the loss is purely this collapse.
    //
    // The build whose Linux shell worked (762a8a4, bitstream 130b5ddb) has
    // IDENTICAL RTL here and zero multi-driven warnings, so this is a synthesis
    // decision that changed, not a logic change.
    (* keep = "true", dont_touch = "true" *)
    wire        bridge_wb_stb_eff  = bridge_wb_stb | bridge_wb_stb_held_q;
    (* keep = "true", dont_touch = "true" *)
    wire [31:0] bridge_wb_adr_eff  = bridge_wb_stb ? bridge_wb_byte_addr     : bridge_wb_adr_hold_q;
    (* keep = "true", dont_touch = "true" *)
    wire [63:0] bridge_wb_data_eff = bridge_wb_stb ? bridge_wb_data_swizzled : bridge_wb_data_hold_q;
    (* keep = "true", dont_touch = "true" *)
    wire  [7:0] bridge_wb_sel_eff  = bridge_wb_stb ? bridge_wb_sel_swizzled  : bridge_wb_sel_hold_q;
    (* keep = "true", dont_touch = "true" *)
    wire        bridge_wb_we_eff   = bridge_wb_stb ? bridge_wb_we            : bridge_wb_we_hold_q;

    // ====================================================================
    // Bug #3 fix: debug Access-Memory -> single-beat AXI on the 'sb'
    // (uncached) master (muxed in over core when core_halted; see
    // axi_intercon.vh) -> xbar -> DRAM (and MMIO). The old wb_intercon path
    // could only reach the read-only icache / absent dmem, so debug DRAM
    // writes hung. The WB IO master is left to the (idle-when-halted) bridge
    // path here; debug no longer takes it.
    // ====================================================================
    // hw071: use the STB-held effective request so classic-WB peripherals
    // (i2c/spi) see STB coincident with their ACK cycle and stable write data.
    assign wb_m2s_io_adr = bridge_wb_adr_eff;
    assign wb_m2s_io_we  = bridge_wb_we_eff;
    assign wb_m2s_io_cyc = bridge_wb_cyc;
    assign wb_m2s_io_stb = bridge_wb_stb_eff;
    assign wb_m2s_io_dat = bridge_wb_data_eff;
    assign wb_m2s_io_sel = bridge_wb_sel_eff;
    assign bridge_wb_data_i = wb_rdata_deswizzled;
    assign bridge_wb_ack    = wb_s2m_io_ack;
    assign bridge_wb_err    = wb_s2m_io_err;

    // Debug AXI single-beat FSM. Drives dbg_sb_* (muxed onto sb_* in the .vh
    // when core_halted); reads xbar outputs sb_{awready,wready,bvalid,arready,
    // rvalid,rdata}. 8-byte-aligned addr + wstrb (from dbg_store_align) is
    // correct for the real MIG AND the behavioral mem.
    // dbg_sb_* declarations MOVED above the axi_intercon.vh include (~line 369) so
    // VCS sees them before the .vh forward-reference. Attrs (Issue 18 / F-A7
    // keep+dont_touch+mark_debug) preserved at the relocated declarations.
    reg        dbg_am_done_r;
    // hw047: bridge_wb_byte_addr now has correct bit[2], so bridge swizzler
    // (wb_rdata_deswizzled) properly places data per addr lane. dbg_sb_rdata_q
    // arrives back from bridge in the canonical lane for load_aligner.
    wire [63:0] dbg_axi_rdata_aligned;
    load_aligner dbg_axi_load_align (
        .addr(dbg_am_ad[2:0]), .fun3(dbg_am_st[2:0]),
        .rdata(dbg_sb_rdata_q), .aligned_data(dbg_axi_rdata_aligned));
    assign dbg_am_di   = dbg_axi_rdata_aligned;
    assign dbg_am_done = dbg_am_done_r;




    localparam [2:0] DBGA_IDLE=3'd0, DBGA_AW=3'd1, DBGA_W=3'd2, DBGA_B=3'd3,
                     DBGA_AR=3'd4, DBGA_R=3'd5, DBGA_WAIT=3'd6;
    // Issue 18 fix (2026-06-06): Vivado synth optimized this FSM away in regen #2,
    // leaving dbg_sb_*valid signals constant 0 → abstract memory access silently
    // succeeded at the DM level but never issued any AXI write. Force-keep so the
    // state machine survives synthesis. See RTL_SPEC_VIOLATIONS_AND_FIXES.md and
    // TEMPORARY_FPGA_CHANGES.md.
    (* keep = "true", dont_touch = "true", mark_debug = "true" *) reg [2:0] dbga_state;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            dbga_state <= DBGA_IDLE;
            dbg_sb_awvalid<=0; dbg_sb_wvalid<=0; dbg_sb_wlast<=0; dbg_sb_bready<=0;
            dbg_sb_arvalid<=0; dbg_sb_rready<=0; dbg_am_done_r<=0;
            dbg_sb_awaddr<=0; dbg_sb_araddr<=0; dbg_sb_wdata<=0; dbg_sb_wstrb<=0;
            dbg_sb_rdata_q<=0; dbg_sb_arid<=0;
        end else begin
            dbg_am_done_r <= 1'b0;   // 1-cycle pulse
            case (dbga_state)
            DBGA_IDLE: if (core_halted && dbg_am_en) begin
                          if (dbg_am_wr) begin
                              // hw047 fix: preserve addr[2] for non-doubleword access.
                              // The old code zeroed bits[2:0] for 8-byte alignment,
                              // but for 4-byte/2-byte/byte access this routes the
                              // request to the wrong peripheral register (e.g. GPIO OUT
                              // @ 0x104 hit RGPIO_IN @ 0x100). Now bridge sees the
                              // proper address and its swizzler handles byte lanes
                              // for the canonical store_aligner data placement.
                              dbg_sb_awaddr  <= {dbg_am_ad[31:3],
                                                 (dbg_am_st == 3'd3) ? 1'b0 : dbg_am_ad[2],
                                                 2'b00};
                              dbg_sb_awvalid <= 1'b1;
                              if (dbg_am_st == 3'd3) begin
                                  dbg_sb_wdata   <= dbg_am_do;
                                  dbg_sb_wstrb   <= 8'hFF;
                              end else begin
                                  // hw047: use aligned (NOT swizzled) — bridge swizzler
                                  // will swap halves when it sees correct addr[2]=1.
                                  dbg_sb_wdata   <= dbg_wb_aligned_wdata;
                                  dbg_sb_wstrb   <= dbg_wb_sel;
                              end
                              dbga_state     <= DBGA_AW;
                          end else begin
                              // hw047 fix: preserve addr[2] for non-doubleword read
                              dbg_sb_araddr  <= {dbg_am_ad[31:3],
                                                 (dbg_am_st == 3'd3) ? 1'b0 : dbg_am_ad[2],
                                                 2'b00};
                              dbg_sb_arid    <= ~dbg_sb_arid;   // unique-ish id per read
                              dbg_sb_arvalid <= 1'b1;
                              dbg_sb_rready  <= 1'b1;
                              dbga_state     <= DBGA_AR;
                          end
                       end
            DBGA_AW: if (sb_awready) begin
                          dbg_sb_awvalid <= 1'b0;
                          dbg_sb_wvalid  <= 1'b1;
                          dbg_sb_wlast   <= 1'b1;
                          dbga_state     <= DBGA_W;
                       end
            DBGA_W:  if (sb_wready) begin
                          dbg_sb_wvalid <= 1'b0;
                          dbg_sb_wlast  <= 1'b0;
                          dbg_sb_bready <= 1'b1;
                          dbga_state    <= DBGA_B;
                       end
            DBGA_B:  if (sb_bvalid) begin
                          dbg_sb_bready <= 1'b0;
                          dbg_am_done_r <= 1'b1;
                          dbga_state    <= DBGA_WAIT;
                       end
            DBGA_AR: if (sb_arready) begin
                          dbg_sb_arvalid <= 1'b0;
                          dbga_state     <= DBGA_R;
                       end
            DBGA_R:  if (sb_rvalid) begin
                          dbg_sb_rdata_q <= sb_rdata;
                          dbg_sb_rready  <= 1'b0;
                          dbg_am_done_r  <= 1'b1;
                          dbga_state     <= DBGA_WAIT;
                       end
            // One transaction per am_en assertion: wait for the DM to drop
            // am_en (it goes DECODE->POST on am_done) before re-arming, so we
            // never fire a spurious 2nd transaction with a stale address.
            DBGA_WAIT: if (!dbg_am_en) dbga_state <= DBGA_IDLE;
            default: dbga_state <= DBGA_IDLE;
            endcase
        end
    end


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
   assign wb_s2m_spi_dat = 64'd0;   // dead: wishbone no longer reaches SPI2
   // =====================================================================
   // SPI2 -- MOVED OFF THE WISHBONE SIDE 2026-10-01.
   //
   // It used to sit behind axi2wb_bridge -> wb_intercon. That bridge is a
   // PIPELINED Wishbone master (one-cycle STB, then it zeroes the write data);
   // simple_spi is a CLASSIC slave that commits on its ACK cycle, one cycle
   // later. Measured on silicon: SPCR writes never landed, SPE stayed clear and
   // stage 0 spun in its SPSR poll forever. The hw071 STB-hold adapter above is
   // proven only in simulation; Verilator-clean but does not work on hardware.
   // See docs/SD_BOOT_SILICON_BLOCKER.md.
   //
   // simple_spi is now driven by spi2_axi, a dedicated AXI4 slave on xbar
   // master port 3 (axi_intercon.sv AddrMap idx 3, 0x20000280..0x200002FF).
   // Its FSM holds CYC/STB/ADR/DAT/WE from assert until ACK by construction, so
   // the classic handshake is satisfied structurally rather than reconstructed.
   // Base address and register offsets are UNCHANGED -- no software change.
   // =====================================================================
   // =====================================================================
   // DMA (docs/DMA_INTEGRATION_PLAN.md): registers on xbar slave 7 (0x20002000-0x20002FFF),
   // data on xbar master 3. Programmed with uncached 32-bit lw/sw. Interrupts are not wired
   // to the PLIC yet (no free source; software polls STATUS).
   // =====================================================================
   logic dma_intr_done, dma_intr_chunk_done, dma_intr_error, dma_alert;
   dma_wrap #(.SLV_ID_WIDTH(6), .MST_ID_WIDTH(4)) dma_wrap_inst (
       .clk   (clk),
       .rst_n (reset_n & ~dbg_ndmreset),
       .s_awvalid (dmar_awvalid),
       .s_awready (dmar_awready),
       .s_awaddr (dmar_awaddr),
       .s_awid (dmar_awid),
       .s_awlen (dmar_awlen),
       .s_wvalid (dmar_wvalid),
       .s_wready (dmar_wready),
       .s_wdata (dmar_wdata),
       .s_wstrb (dmar_wstrb),
       .s_wlast (dmar_wlast),
       .s_bvalid (dmar_bvalid),
       .s_bready (dmar_bready),
       .s_bresp (dmar_bresp),
       .s_bid (dmar_bid),
       .s_arvalid (dmar_arvalid),
       .s_arready (dmar_arready),
       .s_araddr (dmar_araddr),
       .s_arid (dmar_arid),
       .s_arlen (dmar_arlen),
       .s_rvalid (dmar_rvalid),
       .s_rready (dmar_rready),
       .s_rdata (dmar_rdata),
       .s_rid (dmar_rid),
       .s_rlast (dmar_rlast),
       .s_rresp (dmar_rresp),
       .m_awid (dma_awid),
       .m_awaddr (dma_awaddr),
       .m_awlen (dma_awlen),
       .m_awsize (dma_awsize),
       .m_awburst (dma_awburst),
       .m_awlock (dma_awlock),
       .m_awcache (dma_awcache),
       .m_awprot (dma_awprot),
       .m_awregion (dma_awregion),
       .m_awqos (dma_awqos),
       .m_awvalid (dma_awvalid),
       .m_awready (dma_awready),
       .m_arid (dma_arid),
       .m_araddr (dma_araddr),
       .m_arlen (dma_arlen),
       .m_arsize (dma_arsize),
       .m_arburst (dma_arburst),
       .m_arlock (dma_arlock),
       .m_arcache (dma_arcache),
       .m_arprot (dma_arprot),
       .m_arregion (dma_arregion),
       .m_arqos (dma_arqos),
       .m_arvalid (dma_arvalid),
       .m_arready (dma_arready),
       .m_wdata (dma_wdata),
       .m_wstrb (dma_wstrb),
       .m_wlast (dma_wlast),
       .m_wvalid (dma_wvalid),
       .m_wready (dma_wready),
       .m_bid (dma_bid),
       .m_bresp (dma_bresp),
       .m_bvalid (dma_bvalid),
       .m_bready (dma_bready),
       .m_rid (dma_rid),
       .m_rdata (dma_rdata),
       .m_rresp (dma_rresp),
       .m_rlast (dma_rlast),
       .m_rvalid (dma_rvalid),
       .m_rready (dma_rready),
       .intr_done_o       (dma_intr_done),
       .intr_chunk_done_o (dma_intr_chunk_done),
       .intr_error_o      (dma_intr_error),
       .alert_o           (dma_alert)
   );
   // the slave port's unused AxSIZE/AxBURST/AxLOCK/... and the master-side user signals are
   // ignored by the bridge; dmar_ar*/aw* fields not listed above stay unconnected.

   // =====================================================================
   // LiteSDCard SD native 4-bit host (src/soc/sdcard/sdcard_wrap.sv): registers on xbar
   // slave 8 (0x20003000-0x20003FFF), uncached 32-bit lw/sw, map in litesdcard_csr.csv.
   // The SD pins stay on SPI2 (boot is unchanged; a card initialised in SPI mode stays in
   // SPI mode until power-cycled), so in the bitstream the pad inputs are tied idle and the
   // pad outputs are unused; in simulation a card model is attached (below). Card data is
   // read by the SoC DMA (master 3) from RX_DATA; the irq is not wired to the PLIC.
   // =====================================================================
   // SD pins on this controller (native 4-bit). SPI2 no longer reaches the card.
   logic       sdc_clk_unused, sdc_cmd_o_unused, sdc_cmd_oe_unused, sdc_dat_oe_unused, sdc_irq;
   logic [3:0] sdc_dat_o_unused;
   logic       sdc_cmd_in;
   logic [3:0] sdc_dat_in;
   assign sd_clk_o   = sdc_clk_unused;
   assign sd_cmd_o   = sdc_cmd_o_unused;
   assign sd_cmd_oe  = sdc_cmd_oe_unused;
   assign sd_dat_o   = sdc_dat_o_unused;
   assign sd_dat_oe  = sdc_dat_oe_unused;
   assign sdc_cmd_in = sd_cmd_i;
   assign sdc_dat_in = sd_dat_i;
   sdcard_wrap #(.SLV_ID_WIDTH(6)) sdcard_wrap_inst (
       .clk   (clk),
       .rst_n (reset_n & ~dbg_ndmreset),
       .s_awvalid (sdr_awvalid),
       .s_awready (sdr_awready),
       .s_awaddr  (sdr_awaddr),
       .s_awid    (sdr_awid),
       .s_awlen   (sdr_awlen),
       .s_wvalid  (sdr_wvalid),
       .s_wready  (sdr_wready),
       .s_wdata   (sdr_wdata),
       .s_wstrb   (sdr_wstrb),
       .s_wlast   (sdr_wlast),
       .s_bvalid  (sdr_bvalid),
       .s_bready  (sdr_bready),
       .s_bresp   (sdr_bresp),
       .s_bid     (sdr_bid),
       .s_arvalid (sdr_arvalid),
       .s_arready (sdr_arready),
       .s_araddr  (sdr_araddr),
       .s_arid    (sdr_arid),
       .s_arlen   (sdr_arlen),
       .s_rvalid  (sdr_rvalid),
       .s_rready  (sdr_rready),
       .s_rdata   (sdr_rdata),
       .s_rid     (sdr_rid),
       .s_rlast   (sdr_rlast),
       .s_rresp   (sdr_rresp),
       .sd_clk    (sdc_clk_unused),
       .sd_cmd_i  (sdc_cmd_in),
       .sd_cmd_o  (sdc_cmd_o_unused),
       .sd_cmd_oe (sdc_cmd_oe_unused),
       .sd_dat_i  (sdc_dat_in),
       .sd_dat_o  (sdc_dat_o_unused),
       .sd_dat_oe (sdc_dat_oe_unused),
       .sd_cd     (1'b1),          // pulled-up CD pin (status only; the core does not act on it)
       .irq       (sdc_irq)
   );

`ifdef ETH_NV
   // =====================================================================
   // ETH_NV: c2_eth_nic (src/soc/eth). DMA = axi_intercon nic_* (shares master port 2 with
   // sb); registers = slave 9 at 0x20004000 through dma_lite_bridge (uncached 32-bit lw/sw);
   // irq = PLIC source 8. Spec: "C2 Ethernet NIC: Block Spec".
   // =====================================================================
   logic        eth_rst, eth_irq;
   assign eth_rst = ~reset_n | dbg_ndmreset;
   logic [31:0] eth_l_awaddr, eth_l_wdata, eth_l_araddr, eth_l_rdata;
   logic [3:0]  eth_l_wstrb;
   logic [1:0]  eth_l_bresp, eth_l_rresp;
   logic        eth_l_awvalid, eth_l_awready, eth_l_wvalid, eth_l_wready, eth_l_bvalid, eth_l_bready;
   logic        eth_l_arvalid, eth_l_arready, eth_l_rvalid, eth_l_rready;

   dma_lite_bridge #(.ID_WIDTH(6)) u_eth_lite_bridge (
       .clk (clk), .rst (eth_rst),
       .awvalid (nicr_awvalid), .awready (nicr_awready), .awaddr (nicr_awaddr),
       .awid    (nicr_awid),    .awlen   (nicr_awlen),
       .wvalid  (nicr_wvalid),  .wready  (nicr_wready),  .wdata  (nicr_wdata),
       .wstrb   (nicr_wstrb),   .wlast   (nicr_wlast),
       .bvalid  (nicr_bvalid),  .bready  (nicr_bready),  .bresp  (nicr_bresp), .bid (nicr_bid),
       .arvalid (nicr_arvalid), .arready (nicr_arready), .araddr (nicr_araddr),
       .arid    (nicr_arid),    .arlen   (nicr_arlen),
       .rvalid  (nicr_rvalid),  .rready  (nicr_rready),  .rdata  (nicr_rdata),
       .rid     (nicr_rid),     .rlast   (nicr_rlast),   .rresp  (nicr_rresp),
       .l_awaddr (eth_l_awaddr), .l_awvalid (eth_l_awvalid), .l_awready (eth_l_awready),
       .l_wdata  (eth_l_wdata),  .l_wstrb   (eth_l_wstrb),   .l_wvalid  (eth_l_wvalid),
       .l_wready (eth_l_wready), .l_bresp   (eth_l_bresp),   .l_bvalid  (eth_l_bvalid),
       .l_bready (eth_l_bready), .l_araddr  (eth_l_araddr),  .l_arvalid (eth_l_arvalid),
       .l_arready(eth_l_arready),.l_rdata   (eth_l_rdata),   .l_rresp   (eth_l_rresp),
       .l_rvalid (eth_l_rvalid), .l_rready  (eth_l_rready)
   );

   c2_eth_nic #(.AXI_ID_WIDTH(3), .AXI_ADDR_W(32),
`ifdef ETH_M5
                .BUF_LO(32'h84000000), .BUF_HI(32'h86000000),   // DTB trace_ring / nic_buffers, no-map
`endif
`ifdef ETH_GMII
                .PHY_IF("GMII"),
`endif
                .MAC_TARGET("XILINX")) u_eth_nic (
       .clk (clk), .rst (eth_rst),
`ifdef ETH_GMII
       .gtx_clk (1'b0), .gtx_clk90 (1'b0), .gtx_rst (1'b1),
       .rgmii_rx_clk (1'b0), .rgmii_rxd (4'd0), .rgmii_rx_ctl (1'b0),
       .rgmii_tx_clk (), .rgmii_txd (), .rgmii_tx_ctl (),
       .gmii_clk (eth_gmii_clk), .gmii_rst (eth_gmii_rst), .gmii_clk_en (eth_gmii_clk_en),
       .gmii_rxd (eth_gmii_rxd), .gmii_rx_dv (eth_gmii_rx_dv), .gmii_rx_er (eth_gmii_rx_er),
       .gmii_txd (eth_gmii_txd), .gmii_tx_en (eth_gmii_tx_en), .gmii_tx_er (eth_gmii_tx_er),
       .gmii_speed (eth_gmii_speed),
`else
       .gtx_clk (eth_gtx_clk), .gtx_clk90 (eth_gtx_clk90), .gtx_rst (eth_gtx_rst),
       .rgmii_rx_clk (eth_rgmii_rx_clk), .rgmii_rxd (eth_rgmii_rxd), .rgmii_rx_ctl (eth_rgmii_rx_ctl),
       .rgmii_tx_clk (eth_rgmii_tx_clk), .rgmii_txd (eth_rgmii_txd), .rgmii_tx_ctl (eth_rgmii_tx_ctl),
       .gmii_clk (1'b0), .gmii_rst (1'b1), .gmii_clk_en (1'b0),
       .gmii_rxd (8'd0), .gmii_rx_dv (1'b0), .gmii_rx_er (1'b0),
       .gmii_txd (), .gmii_tx_en (), .gmii_tx_er (), .gmii_speed (2'b10),
`endif
       .mdc (eth_mdc), .mdio_o (eth_mdio_o), .mdio_oe (eth_mdio_oe), .mdio_i (eth_mdio_i),
       .phy_rst_n (eth_phy_rst_n),
       .irq (eth_irq),
       .perf_ddr_rv (perf_ddr_rv), .perf_ddr_rr (perf_ddr_rr), .perf_ddr_wv (perf_ddr_wv), .perf_ddr_wr (perf_ddr_wr), .perf_ddr_arv (perf_ddr_arv), .perf_ddr_arr (perf_ddr_arr),
       .s_axil_awaddr (eth_l_awaddr[11:0]), .s_axil_awvalid (eth_l_awvalid), .s_axil_awready (eth_l_awready),
       .s_axil_wdata  (eth_l_wdata),  .s_axil_wstrb (eth_l_wstrb), .s_axil_wvalid (eth_l_wvalid),
       .s_axil_wready (eth_l_wready), .s_axil_bresp (eth_l_bresp), .s_axil_bvalid (eth_l_bvalid),
       .s_axil_bready (eth_l_bready),
       .s_axil_araddr (eth_l_araddr[11:0]), .s_axil_arvalid (eth_l_arvalid), .s_axil_arready (eth_l_arready),
       .s_axil_rdata  (eth_l_rdata),  .s_axil_rresp (eth_l_rresp), .s_axil_rvalid (eth_l_rvalid),
       .s_axil_rready (eth_l_rready),
       .m_axi_awid (nic_awid), .m_axi_awaddr (nic_awaddr), .m_axi_awlen (nic_awlen), .m_axi_awsize (nic_awsize),
       .m_axi_awburst (nic_awburst), .m_axi_awlock (nic_awlock), .m_axi_awcache (nic_awcache),
       .m_axi_awprot (nic_awprot), .m_axi_awvalid (nic_awvalid), .m_axi_awready (nic_awready),
       .m_axi_wdata (nic_wdata), .m_axi_wstrb (nic_wstrb), .m_axi_wlast (nic_wlast),
       .m_axi_wvalid (nic_wvalid), .m_axi_wready (nic_wready),
       .m_axi_bid (nic_bid), .m_axi_bresp (nic_bresp), .m_axi_bvalid (nic_bvalid), .m_axi_bready (nic_bready),
       .m_axi_arid (nic_arid), .m_axi_araddr (nic_araddr), .m_axi_arlen (nic_arlen), .m_axi_arsize (nic_arsize),
       .m_axi_arburst (nic_arburst), .m_axi_arlock (nic_arlock), .m_axi_arcache (nic_arcache),
       .m_axi_arprot (nic_arprot), .m_axi_arvalid (nic_arvalid), .m_axi_arready (nic_arready),
       .m_axi_rid (nic_rid), .m_axi_rdata (nic_rdata), .m_axi_rresp (nic_rresp), .m_axi_rlast (nic_rlast),
       .m_axi_rvalid (nic_rvalid), .m_axi_rready (nic_rready)
   );
`endif

`ifdef C1C2
   // =====================================================================
   // C1C2: secure zone + mailbox. Crossbar: last master (c1m_*) and last slave (mbxr_*,
   // 0x20006000); PLIC source 9 = mailbox response ready. Reset: the board reset only,
   // not the application core's debug reset.
   // =====================================================================
   c1c2_zone #(.XBAR_ID_W(6)) u_c1c2 (
       .clk (clk), .rst_n (reset_n),
       .c1_uart_tx_o (c1_uart_tx_o), .c1_uart_rx_i (c1_uart_rx_i),
       .c1_alert_fatal_o (c1_alert_fatal_o), .c1_alert_recov_o (c1_alert_recov_o),
       .c2_release_o (c1_c2_release), .c2_debug_en_o (c1_c2_debug_en),
       .app_lock_o (c1_app_lock_o), .mbx_irq_o (c1_mbx_irq),
       .mbx_awvalid (mbxr_awvalid), .mbx_awready (mbxr_awready), .mbx_awaddr (mbxr_awaddr),
       .mbx_awid    (mbxr_awid),    .mbx_awlen   (mbxr_awlen),
       .mbx_wvalid  (mbxr_wvalid),  .mbx_wready  (mbxr_wready),  .mbx_wdata  (mbxr_wdata),
       .mbx_wstrb   (mbxr_wstrb),   .mbx_wlast   (mbxr_wlast),
       .mbx_bvalid  (mbxr_bvalid),  .mbx_bready  (mbxr_bready),  .mbx_bresp  (mbxr_bresp),
       .mbx_bid     (mbxr_bid),
       .mbx_arvalid (mbxr_arvalid), .mbx_arready (mbxr_arready), .mbx_araddr (mbxr_araddr),
       .mbx_arid    (mbxr_arid),    .mbx_arlen   (mbxr_arlen),
       .mbx_rvalid  (mbxr_rvalid),  .mbx_rready  (mbxr_rready),  .mbx_rdata  (mbxr_rdata),
       .mbx_rid     (mbxr_rid),     .mbx_rlast   (mbxr_rlast),   .mbx_rresp  (mbxr_rresp),
       .c1m_awaddr  (c1m_awaddr),   .c1m_awvalid (c1m_awvalid),  .c1m_awready (c1m_awready),
       .c1m_wdata   (c1m_wdata),    .c1m_wstrb   (c1m_wstrb),    .c1m_wvalid  (c1m_wvalid),
       .c1m_wready  (c1m_wready),   .c1m_bresp   (c1m_bresp),    .c1m_bvalid  (c1m_bvalid),
       .c1m_bready  (c1m_bready),   .c1m_araddr  (c1m_araddr),   .c1m_arvalid (c1m_arvalid),
       .c1m_arready (c1m_arready),  .c1m_rdata   (c1m_rdata),    .c1m_rresp   (c1m_rresp),
       .c1m_rvalid  (c1m_rvalid),   .c1m_rready  (c1m_rready)
   );
   assign c1_c2_release_o = c1_c2_release;
`endif

   spi2_axi #(
       .ID_WIDTH (6)                  // AxiIdWidthSlaves = 4 + $clog2(NoMasters)
   ) spi2_axi_inst (
       .clk       (clk),
       .rst       (~reset_n | dbg_ndmreset),

       .awvalid   (spiax_awvalid), .awready (spiax_awready),
       .awaddr    (spiax_awaddr),  .awid    (spiax_awid),
       .awlen     (spiax_awlen),   .awburst (spiax_awburst),

       .wvalid    (spiax_wvalid),  .wready  (spiax_wready),
       .wdata     (spiax_wdata),   .wstrb   (spiax_wstrb),
       .wlast     (spiax_wlast),

       .bvalid    (spiax_bvalid),  .bready  (spiax_bready),
       .bresp     (spiax_bresp),   .bid     (spiax_bid),

       .arvalid   (spiax_arvalid), .arready (spiax_arready),
       .araddr    (spiax_araddr),  .arid    (spiax_arid),
       .arlen     (spiax_arlen),   .arburst (spiax_arburst),

       .rvalid    (spiax_rvalid),  .rready  (spiax_rready),
       .rdata     (spiax_rdata),   .rid     (spiax_rid),
       .rlast     (spiax_rlast),   .rresp   (spiax_rresp),

       .wb_adr    (spi2_wb_adr),
       .wb_dat_o  (spi2_wb_dat_o),
       .wb_dat_i  (spi_rdt_2),
       .wb_we     (spi2_wb_we),
       .wb_cyc    (spi2_wb_cyc),
       .wb_stb    (spi2_wb_stb),
       .wb_ack    (spi2_wb_ack)
   );

   logic [2:0] spi2_wb_adr;
   logic [7:0] spi2_wb_dat_o;
   logic       spi2_wb_we, spi2_wb_cyc, spi2_wb_stb, spi2_wb_ack;

   simple_spi spi2
     (// classic Wishbone slave interface, now driven by spi2_axi
      .clk_i  (clk),
      .rst_i  (wb_rst),
      .adr_i  (spi2_wb_adr),
      .dat_i  (spi2_wb_dat_o),
      .we_i   (spi2_wb_we),
      .cyc_i  (spi2_wb_cyc),
      .stb_i  (spi2_wb_stb),
      .dat_o  (spi_rdt_2),
      .ack_o  (spi2_wb_ack),
      .inta_o (spi2_irq),
      // SPI interface
      .sck_o  (o_sclk),
      .ss_o   (o_cs_n),
      .mosi_o (o_mosi),
      .miso_i (i_miso));

   // The wishbone SPI slave port is now UNREACHABLE: the AXI rule for
   // 0x20000280..0x200002FF matches before the default master port, so
   // wb_intercon never sees those addresses. Tie its inputs off rather than
   // leaving them undriven. ack = 0 means an (impossible) access would hang
   // rather than fake a completion.
   assign wb_s2m_spi_ack = 1'b0;
   assign wb_s2m_spi_err = 1'b0;
   assign wb_s2m_spi_rty = 1'b0;



    // ============================================
    //                  UART 1
    // ============================================  

   wire [7:0] 		       uart1_rdt;
   // DEAD: wishbone no longer reaches UART1 (axi_intercon AddrMap idx 4 claims
   // 0x20000000..0x2000007F ahead of the default IO port, so wb_intercon never
   // sees these addresses). Tied off exactly as SPI2's port was.
   assign wb_s2m_uart1_dat = 64'd0;
   assign wb_s2m_uart1_ack = 1'b0;
   assign wb_s2m_uart1_err = 1'b0;
   assign wb_s2m_uart1_rty = 1'b0;

   // =====================================================================
   // UART1 -- MOVED OFF THE WISHBONE SIDE 2026-10-01, same cure as SPI2.
   //
   // MEASURED on silicon: every WB write reached the register carrying ZERO
   // DATA. LCR holds its reset value 0x03 and writing 0x83 left it reading
   // 0x00 -- write-enable fired, data did not arrive. Reads were perfect
   // (IIR=c1, LCR=03, LSR=60), and MCR (addr[2]=0) failed identically to LCR
   // (addr[2]=1), so it is neither a read fault nor the byte-lane swizzle.
   // The scratch-register probe is the clean control: SCR reads back 0xA5 in
   // simulation and 0x00 on hardware -- same RTL, so a timing-dependent fault
   // the zero-delay model cannot show, exactly like SPI2's.
   //
   // This is why the Linux shell still worked: bootargs are "earlycon=sbi
   // console=hvc0" and BOTH serial nodes are status="disabled", so Linux never
   // touches the UART -- OpenSBI does, and its writes land. Only writes issued
   // on this path were lost.
   //
   // Base address and register offsets are UNCHANGED -- no software change.
   // =====================================================================
   logic [2:0] uart1_wb_adr;
   logic [7:0] uart1_wb_dat_o;
   logic       uart1_wb_we, uart1_wb_cyc, uart1_wb_stb, uart1_wb_ack;

   uart_axi #(
       .ID_WIDTH (6)                  // AxiIdWidthSlaves = 4 + $clog2(NoMasters)
   ) uart_axi_inst (
       .clk       (clk),
       .rst       (~reset_n | dbg_ndmreset),

       .awvalid   (uartax_awvalid), .awready (uartax_awready),
       .awaddr    (uartax_awaddr),  .awid    (uartax_awid),
       .awlen     (uartax_awlen),   .awburst (uartax_awburst),

       .wvalid    (uartax_wvalid),  .wready  (uartax_wready),
       .wdata     (uartax_wdata),   .wstrb   (uartax_wstrb),
       .wlast     (uartax_wlast),

       .bvalid    (uartax_bvalid),  .bready  (uartax_bready),
       .bresp     (uartax_bresp),   .bid     (uartax_bid),

       .arvalid   (uartax_arvalid), .arready (uartax_arready),
       .araddr    (uartax_araddr),  .arid    (uartax_arid),
       .arlen     (uartax_arlen),   .arburst (uartax_arburst),

       .rvalid    (uartax_rvalid),  .rready  (uartax_rready),
       .rdata     (uartax_rdata),   .rid     (uartax_rid),
       .rlast     (uartax_rlast),   .rresp   (uartax_rresp),

       .wb_adr    (uart1_wb_adr),
       .wb_dat_o  (uart1_wb_dat_o),
       .wb_dat_i  (uart1_rdt),
       .wb_we     (uart1_wb_we),
       .wb_cyc    (uart1_wb_cyc),
       .wb_stb    (uart1_wb_stb),
       .wb_ack    (uart1_wb_ack)
   );

   uart_top uart16550_0
     (// Wishbone slave interface

      .wb_clk_i	(clk),
      .wb_rst_i	(wb_rst),
      .wb_adr_i	(uart1_wb_adr),
      .wb_dat_i	(uart1_wb_dat_o),
      .wb_we_i	(uart1_wb_we),
      .wb_cyc_i	(uart1_wb_cyc),
      .wb_stb_i	(uart1_wb_stb),
      .wb_dat_o	(uart1_rdt),
      .wb_ack_o	(uart1_wb_ack),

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


// =============================================================================
// LEGACY WISHBONE IMEM -- REMOVED 2026-09-30. Was entirely dead:
//
//   * the memory behind the wb imem slave was never instantiated (its data_mem /
//     sram_32k_wrapper block was commented out), so wb_s2m_imem_dat and
//     wb_s2m_imem_ack had NO DRIVER AT ALL;
//   * imem_addr -> imem_addr2_ff -> imem_inst fed the boot-ROM instruction mux,
//     which went away when the ROM became an AXI slave (boot_rom_axi), so
//     imem_inst was consumed by nothing;
//   * sel_boot_rom's only remaining use was computing imem_addr, so it died too.
//
// The slave still sits in wb_intercon's MATCH_ADDR table at 0x80000000 with
// nothing behind it. It is UNREACHABLE: the AXI crossbar's DRAM rule
// (0x80000000-0x88000000 -> MIG) matches first and addr_decode.sv is one-hot.
// Verified 2026-09-30 by a two-store probe -- core stores to 0x80001000 and
// 0x80200000 both read back correctly. See SD_BOOT_PLAN.md open question 4.
//
// The inputs are tied off rather than left floating. ack = 0 preserves the old
// behaviour exactly (an undriven ack read as 0): an access would hang rather
// than fake a completion. Removing the slave from wb_intercon's table is a
// separate change -- it means editing the slave count and the MATCH_ADDR /
// MATCH_MASK arrays, which is interconnect surgery for no functional gain.
// =============================================================================
assign wb_s2m_imem_dat = 64'd0;
assign wb_s2m_imem_ack = 1'b0;

    // Modules would most likely need to be updated internally to accomodate 64 bit wide _dat signals!


    // ============================================
    //                 CLINT INSTANCE
    // ============================================

    logic msip_out;
`ifdef SIM_INT_GEN
    logic sim_meip, sim_seip;   // SIM_INT_GEN: test-only external interrupt lines (see clint_wb.sv)
`endif
    // CLINT moved off Wishbone 2026-10-01 -- see wb_axi_slave.sv. DW=64:
    // clint_top is a true 64-bit slave (adr[31:0], sel[7:0], dat[63:0]).
    logic [31:0] clint_wb_adr;
    logic [63:0] clint_wb_dat_o;
    logic  [7:0] clint_wb_sel;
    logic        clint_wb_we, clint_wb_cyc, clint_wb_stb, clint_wb_ack;

    wb_axi_slave #(.ID_WIDTH(6), .DW(64), .ADDR_BITS(32)) clint_axi_inst (
        .clk (clk), .rst (~reset_n | dbg_ndmreset),
        .awvalid(clintax_awvalid), .awready(clintax_awready),
        .awaddr (clintax_awaddr),  .awid   (clintax_awid),
        .awlen  (clintax_awlen),   .awburst(clintax_awburst),
        .wvalid (clintax_wvalid),  .wready (clintax_wready),
        .wdata  (clintax_wdata),   .wstrb  (clintax_wstrb),
        .wlast  (clintax_wlast),
        .bvalid (clintax_bvalid),  .bready (clintax_bready),
        .bresp  (clintax_bresp),   .bid    (clintax_bid),
        .arvalid(clintax_arvalid), .arready(clintax_arready),
        .araddr (clintax_araddr),  .arid   (clintax_arid),
        .arlen  (clintax_arlen),   .arburst(clintax_arburst),
        .rvalid (clintax_rvalid),  .rready (clintax_rready),
        .rdata  (clintax_rdata),   .rid    (clintax_rid),
        .rlast  (clintax_rlast),   .rresp  (clintax_rresp),
        .wb_adr (clint_wb_adr),    .wb_dat_o(clint_wb_dat_o),
        .wb_dat_i(wb_s2m_clint_dat), .wb_sel(clint_wb_sel),
        .wb_we  (clint_wb_we),     .wb_cyc (clint_wb_cyc),
        .wb_stb (clint_wb_stb),    .wb_ack (clint_wb_ack)
    );
    assign wb_s2m_clint_ack = 1'b0;   // dead: wishbone no longer reaches the CLINT

    clint_top clint_inst (
        .clk_i       (clk            ),
        .rst_i       (wb_rst),
        .cyc_i       (clint_wb_cyc),
        .stb_i       (clint_wb_stb),
        .adr_i       (clint_wb_adr),
        .we_i        (clint_wb_we ),
        // wb_mux hands every slave only sel[3:0]; the CLINT takes the master's full 8-bit
        // select (only the addressed slave sees cyc/stb, so this is safe).
        .sel_i       (clint_wb_sel),
        .dat_i       (clint_wb_dat_o),
        .dat_o       (wb_s2m_clint_dat),
        .ack_o       (clint_wb_ack),
        .halt        (core_halted),
        .msip_out    (msip_out),
        .timer_irq   (timer_irq),
        .mtime_o     (mtime_i)
`ifdef SIM_INT_GEN
        ,.sim_meip   (sim_meip),
        .sim_seip    (sim_seip)
`endif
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
    //                   BOOT ROM  (AXI slave, xbar mst port 2)
    // ============================================
    //
    // 2026-09-29 REWORK. The boot ROM used to be a side door into the fetch
    // path: rom.sv -> n_bit_reg -> mux2x1 -> the core's `inst` port, selected by
    // sel_boot_rom_ff. That path was DEAD -- rv64imac_top.sv:274 has
    // `// assign inst_if = inst;` commented out since the I-cache moved inside
    // the core, so `inst` is a dangling input and nothing ever read the ROM.
    // Combined with the missing PMA region (adrdecs.sv bootromdec), the boot ROM
    // had never executed a single instruction. See docs/BOOTROM_GATE1_RESULT.md.
    //
    // It is now a normal AXI slave, the way CVA6 does it: the core fetches through
    // its usual I-cache -> AXI -> xbar path and the ROM answers at 0xFFFFF000.
    // Three facts must agree, and now do:
    //   reset PC        data_path.sv PC_inst  RESET_VALUE = 0xFFFFF000
    //   PMA execute     adrdecs.sv bootromdec BOOTROM_BASE/RANGE (config.vh)
    //   bus decode      axi_intercon.sv       AddrMap idx 2, 0xFFFFF000..0xFFFFFFFF
    //
    // Writes: boot_rom_axi has no write path into its storage; it answers AW/W with
    // OKAY and discards, so a stray write can never wedge the fabric. adrdecs.sv also
    // marks the region AccessRX, so a core store faults at the PMA check first.
    //
    // Cacheability: deliberately NOT in pmachecker.sv's CacheableRegion, so boot
    // fetches issue as uncached reads straight to this slave (same as CVA6, whose
    // boot ROM is in ExecuteRegion but not CachedRegion).
    //
    // NOT axi_mem_slave: its storage is `byte mem[]`, which Vivado refuses as a
    // $readmemh target ("[Synth 8-2898] ignoring malformed $readmem task: invalid
    // memory name"), so MEM_INIT_FILE is silently dropped and the ROM synthesises to
    // zeros -- works in sim, traps at reset on silicon. boot_rom_axi uses rom.sv's
    // `logic [31:0]` pattern, which the c2fix12 build log proves Vivado accepts.
    boot_rom_axi #(
        .WORDS     (256),           // 1 KB, matches BOOTROM_RANGE and the AddrMap rule.
                                    // Stage 0 is budgeted at 150-250 instructions; 4 KB was
                                    // three-quarters waste on a design at ~91% LUT.
`ifdef C1C2_JUMP_ROM
        // C1C2 secure boot: the secure core has loaded and verified OpenSBI, the kernel and the
        // device tree (sw/secure/boot/c2boot.c) before it releases this core, so the ROM only
        // jumps to them. Nothing is read from the SD card here: that would undo the check.
        .INIT_FILE ("rom_jump.mem"),    // rom_jump.S
`else
        .INIT_FILE ("rom_native.mem"),  // rom_stage0_native.S: SD card in native 4-bit mode (dividers per core clock, scripts/build_rom.sh)
`endif
        .ID_WIDTH  (6)              // AxiIdWidthSlaves = 4 + $clog2(3)
    ) boot_rom_axi_inst (
        .clk        (clk),
        .rst        (~reset_n | dbg_ndmreset),

        .awvalid    (rom_awvalid),
        .awready    (rom_awready),
        .awaddr     (rom_awaddr),
        .awid       (rom_awid),
        .awlen      (rom_awlen),
        .awburst    (rom_awburst),

        .wvalid     (rom_wvalid),
        .wready     (rom_wready),
        .wdata      (rom_wdata),
        .wstrb      (rom_wstrb),
        .wlast      (rom_wlast),

        .bvalid     (rom_bvalid),
        .bready     (rom_bready),
        .bresp      (rom_bresp),
        .bid        (rom_bid),

        .arvalid    (rom_arvalid),
        .arready    (rom_arready),
        .araddr     (rom_araddr),
        .arid       (rom_arid),
        .arlen      (rom_arlen),
        .arburst    (rom_arburst),

        .rvalid     (rom_rvalid),
        .rready     (rom_rready),
        .rdata      (rom_rdata),
        .rid        (rom_rid),
        .rlast      (rom_rlast),
        .rresp      (rom_rresp)
    );

    // sel_boot_rom is GONE too (2026-09-30). Its last use was steering imem_addr
    // away from the legacy wishbone imem, and that whole chain is now removed --
    // see the LEGACY WISHBONE IMEM note further up. The ROM is decoded by the AXI
    // crossbar (AddrMap idx 2), not by a PC comparison.

    // `inst` is a dangling input on rv64imac_top (see above). Tied to a NOP rather
    // than left floating; removing the port itself is a separate change, because
    // the core is instantiated with .* and dropping a port there is exactly how
    // connections have been silently lost in this codebase before (check_pins.sh).
    assign inst = 32'h00000013; // addi x0, x0, 0

    // module needs to be changed internally to accomodate 64 bit _dat signals!


    // ============================================
    //                   Debug Unit
    // ============================================
    // ------------------------------------------------------------------
    // Debug-module reset source.
    //   Default: ~reset_n (reset_n is gated on init_calib_complete) — so the
    //   whole debug path is held in reset until DDR2 calibrates. That is the
    //   onboard-JTAG bring-up bug (dmcontrol=0x0 when calib never completes).
    //   DM_RST_DECOUPLE: per the RISC-V Debug Spec the DM (dmactive) belongs to
    //   an always-on domain reset only by power-on / the debug transport — NOT
    //   by system/DDR reset. Derive a calib-INDEPENDENT debug reset from the
    //   power-on reset (sys_rst, active-low) gated only by mmcm_locked (the DM
    //   still needs core_clk = ui_clk/3, which needs the MMCM), synchronized
    //   into the DM's clk domain. This lets a debugger reach dmactive/halt even
    //   if DDR isn't up. Issue #32-safe: this changes ONLY the debug reset; the
    //   core reset (reset_n & ~dbg_ndmreset, above) is untouched.
    // ------------------------------------------------------------------
    wire dbg_rst_n_w = reset_n;

		debug_top debug_top_inst
			(
`ifndef USE_FPGA_JTAG
				.tms_i		(tms_i),
				.tck_i		(tck_i),
				.trstn_i	(dbg_rst_n_w),
				.tdi_i		(tdi_i),
				.tdo_o		(tdo_o),
`endif

				.rst_i		(~dbg_rst_n_w),
				.clk_i		(clk),

				.resumeack_i(onebit_sig_e'(core_resumeack)),
				.running_i	(onebit_sig_e'(core_running)),
				.halted_i	(onebit_sig_e'(core_halted)),

`ifdef C1C2
				// C1C2: without C2_DEBUG_EN the debug module can neither halt the core (and
				// so cannot use its memory access, which needs the core halted) nor reset the SoC
				.haltreq_o	(dbg_haltreq_dm),
				.resumereq_o(dbg_resumereq),
				.ndmreset_o	(dbg_ndmreset_dm),
`else
				.haltreq_o	(dbg_haltreq),
				.resumereq_o(dbg_resumereq),
				.ndmreset_o	(dbg_ndmreset),
`endif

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
				.am_done_i	(onebit_sig_e'(dbg_am_done)),
				.dbg_led_o	(dbg_led_int)
			);


    // module needs to be changed internally to accomodate 64 bit _dat signals!


    // ============================================
    //                      PLIC
    // ============================================
    localparam int PLIC_NUM_CONTEXTS = 2;
    logic [PLIC_NUM_CONTEXTS-1:0] irq_mode_vec;
    logic m_external_irq;
    logic s_external_irq;
`ifdef SIM_INT_GEN
    // SIM_INT_GEN (simulation/test only): OR in the software-controlled lines so ACT's
    // RVMODEL_SET_MEXT_INT / SET_SEXT_INT can raise external interrupts.
    assign m_external_irq = irq_mode_vec[0] | sim_meip;
    assign s_external_irq = irq_mode_vec[1] | sim_seip;
`else
    assign m_external_irq = irq_mode_vec[0]; // M-mode external interrupt to core (MEIP)
    assign s_external_irq = irq_mode_vec[1]; // S-mode external interrupt to core (SEIP)
`endif
    // Platform Level Interrupt Controller, according the riscv spec
    // PLIC moved off Wishbone 2026-10-01. DW=32: plic_top is a 32-bit slave
    // (adr[23:0], sel[3:0], dat[31:0]) and sees only the low word -- which is
    // exactly why the old 64-bit Wishbone path swizzled by addr[2]. The front
    // end picks the word out of the AXI beat, so there is no swizzle to get wrong.
    logic [23:0] plic_wb_adr;
    logic [31:0] plic_wb_dat_o, plic_wb_dat_i;
    logic  [3:0] plic_wb_sel;
    logic        plic_wb_we, plic_wb_cyc, plic_wb_stb, plic_wb_ack;

    wb_axi_slave #(.ID_WIDTH(6), .DW(32), .ADDR_BITS(24)) plic_axi_inst (
        .clk (clk), .rst (~reset_n | dbg_ndmreset),
        .awvalid(plicax_awvalid), .awready(plicax_awready),
        .awaddr (plicax_awaddr),  .awid   (plicax_awid),
        .awlen  (plicax_awlen),   .awburst(plicax_awburst),
        .wvalid (plicax_wvalid),  .wready (plicax_wready),
        .wdata  (plicax_wdata),   .wstrb  (plicax_wstrb),
        .wlast  (plicax_wlast),
        .bvalid (plicax_bvalid),  .bready (plicax_bready),
        .bresp  (plicax_bresp),   .bid    (plicax_bid),
        .arvalid(plicax_arvalid), .arready(plicax_arready),
        .araddr (plicax_araddr),  .arid   (plicax_arid),
        .arlen  (plicax_arlen),   .arburst(plicax_arburst),
        .rvalid (plicax_rvalid),  .rready (plicax_rready),
        .rdata  (plicax_rdata),   .rid    (plicax_rid),
        .rlast  (plicax_rlast),   .rresp  (plicax_rresp),
        .wb_adr (plic_wb_adr),    .wb_dat_o(plic_wb_dat_o),
        .wb_dat_i(plic_wb_dat_i), .wb_sel  (plic_wb_sel),
        .wb_we  (plic_wb_we),     .wb_cyc  (plic_wb_cyc),
        .wb_stb (plic_wb_stb),    .wb_ack  (plic_wb_ack)
    );
    assign wb_s2m_plic_dat = 64'd0;   // dead: wishbone no longer reaches the PLIC
    assign wb_s2m_plic_ack = 1'b0;

    plic_top #(
`ifdef C1C2
        .NUM_SOURCES_P (9),                 // + source 9 = mailbox response ready
`elsif ETH_NV
        .NUM_SOURCES_P (8),                 // + source 8 = c2_eth_nic
`else
        .NUM_SOURCES_P (7),
`endif
        .NUM_CONTEXTS_P(PLIC_NUM_CONTEXTS)
    ) plic_inst (
        .wb_clk_i    (clk             ),
        .wb_rst_i    (wb_rst          ),
        .wb_cyc_i    (plic_wb_cyc),
        .wb_stb_i    (plic_wb_stb),
        .wb_adr_i    (plic_wb_adr),
        .wb_we_i     (plic_wb_we ),
        .wb_sel_i    (plic_wb_sel),
        .wb_dat_i    (plic_wb_dat_o),
        .wb_dat_o    (plic_wb_dat_i),
        .wb_ack_o    (plic_wb_ack),
`ifdef C1C2
        // source 9 = mailbox in every C1C2 configuration; source 8 is the NIC or unused
`ifdef ETH_NV
        .int_sources({c1_mbx_irq, eth_irq, uart2_irq,uart1_irq, spi_flash_irq, spi2_irq, gpio_irq, i2c_irq, ptc_irq}),
`else
        .int_sources({c1_mbx_irq, 1'b0, uart2_irq,uart1_irq, spi_flash_irq, spi2_irq, gpio_irq, i2c_irq, ptc_irq}),
`endif
`elsif ETH_NV
        .int_sources({eth_irq, uart2_irq,uart1_irq, spi_flash_irq, spi2_irq, gpio_irq, i2c_irq, ptc_irq}),
`else
        .int_sources({uart2_irq,uart1_irq, spi_flash_irq, spi2_irq, gpio_irq, i2c_irq, ptc_irq}),
`endif
        // lsb has the small id number so high priority incase of priority clash
        .irq_pending_vec(irq_mode_vec)
    );
    
endmodule : soc_top