// c1c2_secure: the secure zone of the C1C2 SoC.
//
// One Concordia-1 v2 core with its boot ROM and tightly coupled memories,
// the TRNG behind the Zkr seed CSR (inside the core), and a private
// AXI4-Lite bus made from the core's peripheral port. No Wishbone.
//
// Address map as the secure core sees it:
//   0x0000_0000  boot ROM          (ROM_WORDS)
//   0x1000_0000  ITCM              (ITCM_WORDS), DTCM right after it
//   0x2000_0000  console UART      (16550, register n at offset 4*n)
//   0x2000_0500  mailbox, secure port          -> mbx_* (outside this module)
//   0x2000_0600  system control (c1s_sysctrl)
//   0x2000_0C00  machine timer
//   0x8000_0000 and up: the application zone   -> ext_*
//     0x8000_0000  its DDR, at the addresses the application core uses, so
//                  pointers need no translation
//     0xE000_0000  64 KB of its device registers (0x2000_0000 over there)
// Anything else is a bus error (DECERR from the decoder, or the core's own
// access fault for addresses outside its windows). The core fetches from
// the ROM and the ITCM only, never from the application zone.
//
// Reach into the application zone (data accesses only): until the secure
// core sets APP_LOCK, the whole DDR and the device window, so that it can
// load and check what the application core will run; after that the shared
// window only (SHARED_BASE..SHARED_LIMIT, the same window the mailbox
// accepts pointers into). A refused access is an access fault and never
// leaves this module.
//
// Interrupts: machine timer; machine external = mailbox request or abort.
module c1c2_secure #(
    parameter int          ROM_WORDS  = 8192,     // 32 KB (the boot ROM of sw/secure/boot needs 14 KB)
    parameter int          ITCM_WORDS = 64*256,   // 64 KB
    parameter int          DTCM_WORDS = 32*256,   // 32 KB
    parameter logic [31:0] ITCM_BASE  = 32'h1000_0000,
    // application zone, as seen from here (all word-aligned)
    parameter logic [31:0] APP_DDR_BASE   = 32'h8000_0000,
    parameter logic [31:0] APP_DDR_LIMIT  = 32'h9FFF_FFFF,   // 512 MB
    parameter logic [31:0] SHARED_BASE    = 32'h8500_0000,
    parameter logic [31:0] SHARED_LIMIT   = 32'h85FF_FFFF,
    parameter logic [31:0] APP_DEV_BASE   = 32'hE000_0000,   // here
    parameter logic [31:0] APP_DEV_MASK   = 32'hFFFF_0000,
    parameter logic [31:0] APP_DEV_TARGET = 32'h2000_0000    // there
)(
    input  logic        clk,
    input  logic        rst_n,

    output logic        uart_tx_o,
    input  logic        uart_rx_i,

    input  logic        mbx_irq_i,         // mailbox: request pending
    input  logic        mbx_abort_irq_i,   // mailbox: abort requested

    output logic        alert_fatal_o,
    output logic        alert_recov_o,

    // system control (c1s_sysctrl)
    output logic        c2_release_o,      // application core out of reset
    output logic        app_lock_o,        // reach narrowed to the shared window
    output logic        c2_debug_en_o,     // application core's debug module allowed

    // AXI4-Lite master: mailbox secure port
    output logic [31:0] mbx_awaddr,
    output logic [2:0]  mbx_awprot,
    output logic        mbx_awvalid,
    input  logic        mbx_awready,
    output logic [31:0] mbx_wdata,
    output logic [3:0]  mbx_wstrb,
    output logic        mbx_wvalid,
    input  logic        mbx_wready,
    input  logic [1:0]  mbx_bresp,
    input  logic        mbx_bvalid,
    output logic        mbx_bready,
    output logic [31:0] mbx_araddr,
    output logic [2:0]  mbx_arprot,
    output logic        mbx_arvalid,
    input  logic        mbx_arready,
    input  logic [31:0] mbx_rdata,
    input  logic [1:0]  mbx_rresp,
    input  logic        mbx_rvalid,
    output logic        mbx_rready,

    // AXI4-Lite master: application zone, its own addresses
    output logic [31:0] ext_awaddr,
    output logic [2:0]  ext_awprot,
    output logic        ext_awvalid,
    input  logic        ext_awready,
    output logic [31:0] ext_wdata,
    output logic [3:0]  ext_wstrb,
    output logic        ext_wvalid,
    input  logic        ext_wready,
    input  logic [1:0]  ext_bresp,
    input  logic        ext_bvalid,
    output logic        ext_bready,
    output logic [31:0] ext_araddr,
    output logic [2:0]  ext_arprot,
    output logic        ext_arvalid,
    input  logic        ext_arready,
    input  logic [31:0] ext_rdata,
    input  logic [1:0]  ext_rresp,
    input  logic        ext_rvalid,
    output logic        ext_rready
);
  // ------------------------------------------------------------ memory map
  localparam logic [31:0] ROM_BYTES  = ROM_WORDS * 4;
  localparam logic [31:0] ITCM_BYTES = ITCM_WORDS * 4;
  localparam logic [31:0] DTCM_BYTES = DTCM_WORDS * 4;
  localparam logic [31:0] ROM_MASK   = ~(ROM_BYTES - 1);
  localparam logic [31:0] ITCM_MASK  = ~(ITCM_BYTES - 1);
  localparam logic [31:0] DTCM_MASK  = ~(DTCM_BYTES - 1);
  localparam logic [31:0] DTCM_BASE  = ITCM_BASE + ITCM_BYTES;
  // every region is a power of two in size and aligned to it
  if ((ROM_BYTES & (ROM_BYTES - 1)) != 0 || (ITCM_BYTES & (ITCM_BYTES - 1)) != 0 ||
      (DTCM_BYTES & (DTCM_BYTES - 1)) != 0 || DTCM_BYTES > ITCM_BYTES ||
      (ITCM_BASE & ~ITCM_MASK) != 0) begin : gen_bad_memory_map
    INVALID_SECURE_MEMORY_MAP u_bad ();
  end

  // the upper half of the address space is the application zone
  localparam logic [31:0] APP_BASE = 32'h8000_0000;
  localparam logic [31:0] APP_MASK = 32'h8000_0000;
  if (APP_DDR_BASE < APP_BASE || APP_DDR_LIMIT < APP_DDR_BASE || SHARED_BASE < APP_DDR_BASE ||
      SHARED_LIMIT > APP_DDR_LIMIT || SHARED_LIMIT < SHARED_BASE ||
      (APP_DEV_BASE & APP_DEV_MASK) != APP_DEV_BASE || APP_DEV_BASE <= APP_DDR_LIMIT ||
      (APP_DEV_TARGET & APP_DEV_MASK) != APP_DEV_TARGET ||
      SHARED_BASE[1:0] != 2'b00 || SHARED_LIMIT[1:0] != 2'b11) begin : gen_bad_app_map
    INVALID_APPLICATION_ZONE_MAP u_bad ();
  end

  // decoder ports. A packed-array literal lists the highest index first, so
  // the entries below read P_EXT, P_TIMER, P_SYS, P_MBX, P_UART.
  localparam int P_UART = 0, P_MBX = 1, P_SYS = 2, P_TIMER = 3, P_EXT = 4, NP = 5;
  localparam logic [NP-1:0][31:0] P_BASE =
      {APP_BASE, 32'h2000_0C00, 32'h2000_0600, 32'h2000_0500, 32'h2000_0000};
  localparam logic [NP-1:0][31:0] P_MASK =
      {APP_MASK, 32'hFFFF_FF00, 32'hFFFF_FF00, 32'hFFFF_FF00, 32'hFFFF_FF80};
  if (P_BASE[P_UART] != 32'h2000_0000 || P_BASE[P_MBX] != 32'h2000_0500 ||
      P_BASE[P_SYS] != 32'h2000_0600 || P_BASE[P_TIMER] != 32'h2000_0C00 ||
      P_BASE[P_EXT] != APP_BASE) begin : gen_bad_port_map
    INVALID_SECURE_PORT_MAP u_bad ();
  end

  // ------------------------------------------------------------ core
  logic        c_if_req, c_if_err;
  logic [31:0] c_if_addr, c_if_rdata;
  logic        c_d_req, c_d_we;
  logic [31:0] c_d_addr, c_d_wdata, c_d_rdata;
  logic [3:0]  c_d_be;
  logic [1:0]  c_d_wsel;
  logic        c_p_req, c_p_we, c_p_ack, c_p_err;
  logic [31:0] c_p_addr, c_p_wdata, c_p_rdata;
  logic [3:0]  c_p_be;
  logic        tr_valid, tr_compressed, tr_rd_we, tr_mem_re, tr_mem_we, tr_trap;
  logic [1:0]  tr_priv, tr_mem_size;
  logic [31:0] tr_pc, tr_insn, tr_rd_wdata, tr_mem_addr, tr_mem_wdata, tr_trap_cause;
  logic [4:0]  tr_rd;
  logic [31:0] dbg_pc;
  logic        alert_fatal, alert_recov;
  logic        timer_irq, uart_irq, ext_irq;

  assign alert_fatal_o = alert_fatal;
  assign alert_recov_o = alert_recov;
  assign ext_irq       = mbx_irq_i | mbx_abort_irq_i;

  c1v2_core #(
      .BOOT_ADDR(32'h0000_0000), .HAS_ZKR(1'b1),
      .ROM_BASE(32'h0000_0000), .ROM_MASK(ROM_MASK),
      .ITCM_BASE(ITCM_BASE), .ITCM_MASK(ITCM_MASK),
      .DTCM_BASE(DTCM_BASE), .DTCM_MASK(DTCM_MASK),
      .PERI_BASE(32'h2000_0000),  .PERI_MASK(32'hFE00_0000),
      .PERI2_BASE(APP_BASE),      .PERI2_MASK(APP_MASK)
  ) u_core (
      .clk, .rst_n,
      .if_req_o(c_if_req), .if_addr_o(c_if_addr), .if_rdata_i(c_if_rdata), .if_err_i(c_if_err),
      .d_req_o(c_d_req), .d_we_o(c_d_we), .d_addr_o(c_d_addr), .d_be_o(c_d_be),
      .d_wdata_o(c_d_wdata), .d_wsel_o(c_d_wsel), .d_rdata_i(c_d_rdata),
      .p_req_o(c_p_req), .p_we_o(c_p_we), .p_addr_o(c_p_addr), .p_be_o(c_p_be),
      .p_wdata_o(c_p_wdata), .p_rdata_i(c_p_rdata), .p_ack_i(c_p_ack), .p_err_i(c_p_err),
      .irq_ext_i(ext_irq), .irq_timer_i(timer_irq), .irq_soft_i(1'b0), .nmi_i(1'b0),
      .alert_fatal_o(alert_fatal), .alert_recov_o(alert_recov),
      .tr_valid_o(tr_valid), .tr_priv_o(tr_priv), .tr_pc_o(tr_pc), .tr_insn_o(tr_insn),
      .tr_compressed_o(tr_compressed), .tr_rd_o(tr_rd), .tr_rd_we_o(tr_rd_we),
      .tr_rd_wdata_o(tr_rd_wdata), .tr_mem_re_o(tr_mem_re), .tr_mem_we_o(tr_mem_we),
      .tr_mem_addr_o(tr_mem_addr), .tr_mem_wdata_o(tr_mem_wdata), .tr_mem_size_o(tr_mem_size),
      .tr_trap_o(tr_trap), .tr_trap_cause_o(tr_trap_cause), .dbg_pc_o(dbg_pc),
      // no debug module on the secure core yet
      .dbg_haltreq_i(1'b0), .dbg_resumereq_i(1'b0),
      .core_halted_o(), .core_running_o(), .core_resumeack_o(),
      .dbg_ar_en_i(1'b0), .dbg_ar_wr_i(1'b0), .dbg_ar_ad_i(16'h0),
      .dbg_ar_do_i(32'h0), .dbg_ar_di_o(), .dbg_ar_done_o(),
      .dbg_am_en_i(1'b0), .dbg_am_wr_i(1'b0), .dbg_am_st_i(3'd0),
      .dbg_am_ad_i(32'h0), .dbg_am_do_i(32'h0), .dbg_am_di_o(),
      .dbg_am_done_o());

  // ------------------------------------------------------------ ROM / TCMs
  // Each is a block RAM on its own ports. Reads go to every memory and the
  // answer is picked by the registered region; writes go only to the memory
  // the core names in d_wsel.
  logic if_rom, if_itcm, d_rom, d_itcm;
  assign if_rom  = (c_if_addr & ROM_MASK)  == 32'h0;
  assign if_itcm = (c_if_addr & ITCM_MASK) == ITCM_BASE;
  assign d_rom   = (c_d_addr  & ROM_MASK)  == 32'h0;
  assign d_itcm  = (c_d_addr  & ITCM_MASK) == ITCM_BASE;

  logic if_rom_q, if_itcm_q, d_rom_q, d_itcm_q;
  always_ff @(posedge clk) begin
    if (c_if_req) begin if_rom_q <= if_rom; if_itcm_q <= if_itcm; end
    if (c_d_req && !c_d_we) begin d_rom_q <= d_rom; d_itcm_q <= d_itcm; end
  end

  logic [31:0] rom_a, rom_b, itcm_a, itcm_b, dtcm_b;
  c1v2_tcm #(.WORDS(ROM_WORDS), .IMG(0)) u_rom (
      .clk, .a_en(c_if_req), .a_addr(c_if_addr[$clog2(ROM_WORDS)+1:2]), .a_rdata(rom_a),
      .b_en(c_d_req && !c_d_we), .b_we(4'b0000), .b_addr(c_d_addr[$clog2(ROM_WORDS)+1:2]),
      .b_wdata('0), .b_rdata(rom_b));
  c1v2_tcm #(.WORDS(ITCM_WORDS), .IMG(1)) u_itcm (
      .clk, .a_en(c_if_req), .a_addr(c_if_addr[$clog2(ITCM_WORDS)+1:2]), .a_rdata(itcm_a),
      .b_en(c_d_req && (!c_d_we || c_d_wsel[1])), .b_we(c_d_we && c_d_wsel[1] ? c_d_be : 4'b0000),
      .b_addr(c_d_addr[$clog2(ITCM_WORDS)+1:2]), .b_wdata(c_d_wdata), .b_rdata(itcm_b));
  c1v2_tcm #(.WORDS(DTCM_WORDS), .IMG(2)) u_dtcm (
      .clk, .a_en(1'b0), .a_addr('0), .a_rdata(),
      .b_en(c_d_req && (!c_d_we || c_d_wsel[0])), .b_we(c_d_we && c_d_wsel[0] ? c_d_be : 4'b0000),
      .b_addr(c_d_addr[$clog2(DTCM_WORDS)+1:2]), .b_wdata(c_d_wdata), .b_rdata(dtcm_b));

  assign c_if_rdata = if_rom_q ? rom_a : itcm_a;
  assign c_if_err   = !(if_rom_q || if_itcm_q);
  assign c_d_rdata  = d_rom_q ? rom_b : d_itcm_q ? itcm_b : dtcm_b;

  // ------------------------------------------------------------ AXI4-Lite bus
  logic [31:0] b_awaddr, b_wdata, b_araddr, b_rdata;
  logic [2:0]  b_awprot, b_arprot;
  logic [3:0]  b_wstrb;
  logic [1:0]  b_bresp, b_rresp;
  logic        b_awvalid, b_awready, b_wvalid, b_wready, b_bvalid, b_bready;
  logic        b_arvalid, b_arready, b_rvalid, b_rready;

  // Guard on the application zone: a refused access is answered here with
  // an error, in the cycle it is requested, and nothing goes out. app_lock
  // changes only by a write to c1s_sysctrl, which is itself the access in
  // progress then, so the decision cannot change under an access.
  logic app_lock, m_p_err;
  logic g_app, g_ddr, g_dev, g_shared, g_blocked;
  assign g_app     = (c_p_addr & APP_MASK) == APP_BASE;
  assign g_ddr     = c_p_addr >= APP_DDR_BASE && c_p_addr <= APP_DDR_LIMIT;
  assign g_dev     = (c_p_addr & APP_DEV_MASK) == APP_DEV_BASE;
  assign g_shared  = c_p_addr >= SHARED_BASE && c_p_addr <= SHARED_LIMIT;
  assign g_blocked = c_p_req && g_app && !(app_lock ? g_shared : (g_ddr || g_dev));
  assign c_p_err   = m_p_err || g_blocked;

  c1s_axil_master u_master (
      .clk, .rst_n,
      .p_req_i(c_p_req && !g_blocked), .p_we_i(c_p_we), .p_addr_i(c_p_addr), .p_be_i(c_p_be),
      .p_wdata_i(c_p_wdata), .p_rdata_o(c_p_rdata), .p_ack_o(c_p_ack), .p_err_o(m_p_err),
      .m_awaddr(b_awaddr), .m_awprot(b_awprot), .m_awvalid(b_awvalid), .m_awready(b_awready),
      .m_wdata(b_wdata), .m_wstrb(b_wstrb), .m_wvalid(b_wvalid), .m_wready(b_wready),
      .m_bresp(b_bresp), .m_bvalid(b_bvalid), .m_bready(b_bready),
      .m_araddr(b_araddr), .m_arprot(b_arprot), .m_arvalid(b_arvalid), .m_arready(b_arready),
      .m_rdata(b_rdata), .m_rresp(b_rresp), .m_rvalid(b_rvalid), .m_rready(b_rready));

  logic [NP-1:0][31:0] s_awaddr, s_wdata, s_araddr, s_rdata;
  logic [NP-1:0][2:0]  s_awprot, s_arprot;
  logic [NP-1:0][3:0]  s_wstrb;
  logic [NP-1:0][1:0]  s_bresp, s_rresp;
  logic [NP-1:0]       s_awvalid, s_awready, s_wvalid, s_wready, s_bvalid, s_bready;
  logic [NP-1:0]       s_arvalid, s_arready, s_rvalid, s_rready;

  c1s_axil_demux #(.N(NP), .BASE(P_BASE), .MASK(P_MASK)) u_demux (
      .clk, .rst_n,
      .s_awaddr(b_awaddr), .s_awprot(b_awprot), .s_awvalid(b_awvalid), .s_awready(b_awready),
      .s_wdata(b_wdata), .s_wstrb(b_wstrb), .s_wvalid(b_wvalid), .s_wready(b_wready),
      .s_bresp(b_bresp), .s_bvalid(b_bvalid), .s_bready(b_bready),
      .s_araddr(b_araddr), .s_arprot(b_arprot), .s_arvalid(b_arvalid), .s_arready(b_arready),
      .s_rdata(b_rdata), .s_rresp(b_rresp), .s_rvalid(b_rvalid), .s_rready(b_rready),
      .m_awaddr(s_awaddr), .m_awprot(s_awprot), .m_awvalid(s_awvalid), .m_awready(s_awready),
      .m_wdata(s_wdata), .m_wstrb(s_wstrb), .m_wvalid(s_wvalid), .m_wready(s_wready),
      .m_bresp(s_bresp), .m_bvalid(s_bvalid), .m_bready(s_bready),
      .m_araddr(s_araddr), .m_arprot(s_arprot), .m_arvalid(s_arvalid), .m_arready(s_arready),
      .m_rdata(s_rdata), .m_rresp(s_rresp), .m_rvalid(s_rvalid), .m_rready(s_rready));

  // ------------------------------------------------------------ console UART
  logic        u_req, u_we, u_ack, u_err;
  logic [7:0]  u_addr;
  logic [31:0] u_wdata, u_rdata;
  logic [3:0]  u_wstrb;

  c1s_axil_regs #(.AW(8)) u_uart_if (
      .clk, .rst_n,
      .s_awaddr(s_awaddr[P_UART]), .s_awvalid(s_awvalid[P_UART]), .s_awready(s_awready[P_UART]),
      .s_wdata(s_wdata[P_UART]), .s_wstrb(s_wstrb[P_UART]), .s_wvalid(s_wvalid[P_UART]),
      .s_wready(s_wready[P_UART]), .s_bresp(s_bresp[P_UART]), .s_bvalid(s_bvalid[P_UART]),
      .s_bready(s_bready[P_UART]), .s_araddr(s_araddr[P_UART]), .s_arvalid(s_arvalid[P_UART]),
      .s_arready(s_arready[P_UART]), .s_rdata(s_rdata[P_UART]), .s_rresp(s_rresp[P_UART]),
      .s_rvalid(s_rvalid[P_UART]), .s_rready(s_rready[P_UART]),
      .reg_req_o(u_req), .reg_we_o(u_we), .reg_addr_o(u_addr), .reg_wdata_o(u_wdata),
      .reg_wstrb_o(u_wstrb), .reg_ack_i(u_ack), .reg_rdata_i(u_rdata), .reg_err_i(u_err));

  c1s_uart u_uart (
      .clk, .rst_n,
      .reg_req_i(u_req), .reg_we_i(u_we), .reg_addr_i(u_addr), .reg_wdata_i(u_wdata),
      .reg_wstrb_i(u_wstrb), .reg_ack_o(u_ack), .reg_rdata_o(u_rdata), .reg_err_o(u_err),
      .tx_o(uart_tx_o), .rx_i(uart_rx_i), .irq_o(uart_irq));

  // ------------------------------------------------------------ machine timer
  logic        t_req, t_we, t_ack, t_err;
  logic [7:0]  t_addr;
  logic [31:0] t_wdata, t_rdata;
  logic [3:0]  t_wstrb;

  c1s_axil_regs #(.AW(8)) u_timer_if (
      .clk, .rst_n,
      .s_awaddr(s_awaddr[P_TIMER]), .s_awvalid(s_awvalid[P_TIMER]), .s_awready(s_awready[P_TIMER]),
      .s_wdata(s_wdata[P_TIMER]), .s_wstrb(s_wstrb[P_TIMER]), .s_wvalid(s_wvalid[P_TIMER]),
      .s_wready(s_wready[P_TIMER]), .s_bresp(s_bresp[P_TIMER]), .s_bvalid(s_bvalid[P_TIMER]),
      .s_bready(s_bready[P_TIMER]), .s_araddr(s_araddr[P_TIMER]), .s_arvalid(s_arvalid[P_TIMER]),
      .s_arready(s_arready[P_TIMER]), .s_rdata(s_rdata[P_TIMER]), .s_rresp(s_rresp[P_TIMER]),
      .s_rvalid(s_rvalid[P_TIMER]), .s_rready(s_rready[P_TIMER]),
      .reg_req_o(t_req), .reg_we_o(t_we), .reg_addr_o(t_addr), .reg_wdata_o(t_wdata),
      .reg_wstrb_o(t_wstrb), .reg_ack_i(t_ack), .reg_rdata_i(t_rdata), .reg_err_i(t_err));

  c1s_timer u_timer (
      .clk, .rst_n,
      .reg_req_i(t_req), .reg_we_i(t_we), .reg_addr_i(t_addr), .reg_wdata_i(t_wdata),
      .reg_wstrb_i(t_wstrb), .reg_ack_o(t_ack), .reg_rdata_o(t_rdata), .reg_err_o(t_err),
      .irq_o(timer_irq));

  // ------------------------------------------------------------ system control
  logic        y_req, y_we, y_ack, y_err;
  logic [7:0]  y_addr;
  logic [31:0] y_wdata, y_rdata;
  logic [3:0]  y_wstrb;

  c1s_axil_regs #(.AW(8)) u_sys_if (
      .clk, .rst_n,
      .s_awaddr(s_awaddr[P_SYS]), .s_awvalid(s_awvalid[P_SYS]), .s_awready(s_awready[P_SYS]),
      .s_wdata(s_wdata[P_SYS]), .s_wstrb(s_wstrb[P_SYS]), .s_wvalid(s_wvalid[P_SYS]),
      .s_wready(s_wready[P_SYS]), .s_bresp(s_bresp[P_SYS]), .s_bvalid(s_bvalid[P_SYS]),
      .s_bready(s_bready[P_SYS]), .s_araddr(s_araddr[P_SYS]), .s_arvalid(s_arvalid[P_SYS]),
      .s_arready(s_arready[P_SYS]), .s_rdata(s_rdata[P_SYS]), .s_rresp(s_rresp[P_SYS]),
      .s_rvalid(s_rvalid[P_SYS]), .s_rready(s_rready[P_SYS]),
      .reg_req_o(y_req), .reg_we_o(y_we), .reg_addr_o(y_addr), .reg_wdata_o(y_wdata),
      .reg_wstrb_o(y_wstrb), .reg_ack_i(y_ack), .reg_rdata_i(y_rdata), .reg_err_i(y_err));

  c1s_sysctrl u_sysctrl (
      .clk, .rst_n,
      .reg_req_i(y_req), .reg_we_i(y_we), .reg_addr_i(y_addr), .reg_wdata_i(y_wdata),
      .reg_wstrb_i(y_wstrb), .reg_ack_o(y_ack), .reg_rdata_o(y_rdata), .reg_err_o(y_err),
      .guard_blocked_i(g_blocked), .guard_addr_i(c_p_addr),
      .c2_release_o, .app_lock_o(app_lock), .c2_debug_en_o);
  assign app_lock_o = app_lock;

  // ------------------------------------------------------------ outward ports
  assign mbx_awaddr  = s_awaddr[P_MBX];   assign mbx_awprot  = s_awprot[P_MBX];
  assign mbx_awvalid = s_awvalid[P_MBX];  assign s_awready[P_MBX] = mbx_awready;
  assign mbx_wdata   = s_wdata[P_MBX];    assign mbx_wstrb   = s_wstrb[P_MBX];
  assign mbx_wvalid  = s_wvalid[P_MBX];   assign s_wready[P_MBX]  = mbx_wready;
  assign s_bresp[P_MBX]  = mbx_bresp;     assign s_bvalid[P_MBX]  = mbx_bvalid;
  assign mbx_bready  = s_bready[P_MBX];
  assign mbx_araddr  = s_araddr[P_MBX];   assign mbx_arprot  = s_arprot[P_MBX];
  assign mbx_arvalid = s_arvalid[P_MBX];  assign s_arready[P_MBX] = mbx_arready;
  assign s_rdata[P_MBX]  = mbx_rdata;     assign s_rresp[P_MBX]   = mbx_rresp;
  assign s_rvalid[P_MBX] = mbx_rvalid;    assign mbx_rready  = s_rready[P_MBX];

  // device window: the application zone's own addresses go out
  function automatic logic [31:0] app_addr(input logic [31:0] a);
    return ((a & APP_DEV_MASK) == APP_DEV_BASE) ? (APP_DEV_TARGET | (a & ~APP_DEV_MASK)) : a;
  endfunction

  assign ext_awaddr  = app_addr(s_awaddr[P_EXT]);  assign ext_awprot  = s_awprot[P_EXT];
  assign ext_awvalid = s_awvalid[P_EXT];  assign s_awready[P_EXT] = ext_awready;
  assign ext_wdata   = s_wdata[P_EXT];    assign ext_wstrb   = s_wstrb[P_EXT];
  assign ext_wvalid  = s_wvalid[P_EXT];   assign s_wready[P_EXT]  = ext_wready;
  assign s_bresp[P_EXT]  = ext_bresp;     assign s_bvalid[P_EXT]  = ext_bvalid;
  assign ext_bready  = s_bready[P_EXT];
  assign ext_araddr  = app_addr(s_araddr[P_EXT]);  assign ext_arprot  = s_arprot[P_EXT];
  assign ext_arvalid = s_arvalid[P_EXT];  assign s_arready[P_EXT] = ext_arready;
  assign s_rdata[P_EXT]  = ext_rdata;     assign s_rresp[P_EXT]   = ext_rresp;
  assign s_rvalid[P_EXT] = ext_rvalid;    assign ext_rready  = s_rready[P_EXT];
endmodule
