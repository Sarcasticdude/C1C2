#!/usr/bin/env python3
"""nv_patch_eth.py -- wire c2_eth_nic into Concordia-2 on the Nexys Video (ETH_NV).

Run from the Concordia-2 repo root:   python3 scripts/nv_patch_eth.py
Everything is behind `ifdef ETH_NV` (RTL) / ::ETH_NV (Tcl), so every existing build is unchanged.

  axi_intercon.sv   master port 2 = axi_mux(sb, nic); slave 9 = NIC registers 0x2000_4000
  axi_intercon.vh   nic_* / nicr_* wires and instance ports
  soc_top.sv        RGMII/MDIO ports, c2_eth_nic + dma_lite_bridge, PLIC source 8
  plic_pkg.sv       NUM_SOURCES 8 (ID width 3 -> 4) under ETH_NV
  adrdecs.sv        NIC registers = uncached I/O; 32 MB buffer window 0x8400_0000 uncached
  wrapper (_nv)     125 MHz MMCM, IDELAYCTRL + IDELAYE2s, MDIO IOBUF, ports
  run_synthesis_y2  ::ETH_NV -> define, sources, eth_nv.xdc + Forencich constraint scripts
  wrap_..._eth.tcl  new: the 50 MHz / 512 MB build plus ::ETH_NV 1, own output dir

Every edit is anchored on text that must occur exactly once; if any anchor is missing or the
tree is already patched, NOTHING is written.
"""
import pathlib, sys

edits = {}          # path -> [(old, new)]
def edit(path, old, new):
    edits.setdefault(path, []).append((old, new))

# =============================================================================
# axi_intercon.sv
# =============================================================================
IC = "src/soc/AxiInterconnect/axi_intercon.sv"

def nic_master_ports():
    s = []
    for ch in ("aw", "ar"):
        s += [f"    input  wire  [2:0] i_nic_{ch}id,",
              f"    input  wire [31:0] i_nic_{ch}addr,",
              f"    input  wire  [7:0] i_nic_{ch}len,",
              f"    input  wire  [2:0] i_nic_{ch}size,",
              f"    input  wire  [1:0] i_nic_{ch}burst,",
              f"    input  wire        i_nic_{ch}lock,",
              f"    input  wire  [3:0] i_nic_{ch}cache,",
              f"    input  wire  [2:0] i_nic_{ch}prot,",
              f"    input  wire        i_nic_{ch}valid,",
              f"    output wire        o_nic_{ch}ready,"]
        if ch == "aw":
            s += ["    input  wire [63:0] i_nic_wdata,",
                  "    input  wire  [7:0] i_nic_wstrb,",
                  "    input  wire        i_nic_wlast,",
                  "    input  wire        i_nic_wvalid,",
                  "    output wire        o_nic_wready,",
                  "    output wire  [2:0] o_nic_bid,",
                  "    output wire  [1:0] o_nic_bresp,",
                  "    output wire        o_nic_bvalid,",
                  "    input  wire        i_nic_bready,"]
    s += ["    output wire  [2:0] o_nic_rid,",
          "    output wire [63:0] o_nic_rdata,",
          "    output wire  [1:0] o_nic_rresp,",
          "    output wire        o_nic_rlast,",
          "    output wire        o_nic_rvalid,",
          "    input  wire        i_nic_rready,"]
    return "\n".join(s)

NICR_PORTS = """    output wire  [5:0] o_nicr_awid,
    output wire [31:0] o_nicr_awaddr,
    output wire  [7:0] o_nicr_awlen,
    output wire        o_nicr_awvalid,
    input  wire        i_nicr_awready,
    output wire [63:0] o_nicr_wdata,
    output wire  [7:0] o_nicr_wstrb,
    output wire        o_nicr_wlast,
    output wire        o_nicr_wvalid,
    input  wire        i_nicr_wready,
    input  wire  [5:0] i_nicr_bid,
    input  wire  [1:0] i_nicr_bresp,
    input  wire        i_nicr_bvalid,
    output wire        o_nicr_bready,
    output wire  [5:0] o_nicr_arid,
    output wire [31:0] o_nicr_araddr,
    output wire  [7:0] o_nicr_arlen,
    output wire        o_nicr_arvalid,
    input  wire        i_nicr_arready,
    input  wire  [5:0] i_nicr_rid,
    input  wire [63:0] i_nicr_rdata,
    input  wire  [1:0] i_nicr_rresp,
    input  wire        i_nicr_rlast,
    input  wire        i_nicr_rvalid,
    output wire        o_nicr_rready"""

edit(IC, "    output wire        o_sdr_rready\n`ifdef CT_TRACE_WRITER_XBAR\n",
     "    output wire        o_sdr_rready\n"
     "`ifdef ETH_NV\n    ,\n"
     "    // ETH_NV: c2_eth_nic. Its DMA (3-bit IDs) shares crossbar master port 2 with sb\n"
     "    // through an axi_mux; its registers are slave 9 (0x20004000-0x20004FFF).\n"
     + nic_master_ports() + "\n" + NICR_PORTS + "\n`endif\n"
     "`ifdef CT_TRACE_WRITER_XBAR\n")

edit(IC, "  localparam int unsigned NoSlaves    = 32'd9;\n  localparam int unsigned NoRules     = 32'd10;\n",
     "`ifdef ETH_NV\n"
     "  // ETH_NV: slave 9 = c2_eth_nic registers. NoMasters stays 4 (the NIC shares port 2),\n"
     "  // so AxiIdWidthSlaves stays 6: no MIG / adapter / slave ID changes.\n"
     "  localparam int unsigned NoSlaves    = 32'd10;\n  localparam int unsigned NoRules     = 32'd11;\n"
     "`else\n"
     "  localparam int unsigned NoSlaves    = 32'd9;\n  localparam int unsigned NoRules     = 32'd10;\n"
     "`endif\n")

edit(IC, "  localparam rule_t [9:0] AddrMap = '{\n",
     "`ifdef ETH_NV\n"
     "  localparam rule_t [10:0] AddrMap = '{\n"
     "    '{idx: 32'd9, start_addr: 32'h20004000, end_addr: 32'h20005000},  // 4 KB c2_eth_nic registers\n"
     "`else\n"
     "  localparam rule_t [9:0] AddrMap = '{\n"
     "`endif\n")

M2_DEFS = """`ifdef ETH_NV
   // ETH_NV: crossbar master port 2 = axi_mux(sb, nic), 3-bit IDs in, 4-bit out. Port 0 (sb)
   // gets prefix 0, so sb's crossbar ID is the same {0, 0, 0, id} as without the mux; the
   // NIC gets {1, id[2:0]}. The mux adds one spill register on AW and AR for sb (MMIO).
   typedef logic [2:0] id_m2in_t;
   `AXI_TYPEDEF_AW_CHAN_T(aw_chan_m2in_t, addr_t, id_m2in_t, user_t)
   `AXI_TYPEDEF_B_CHAN_T(b_chan_m2in_t, id_m2in_t, user_t)
   `AXI_TYPEDEF_AR_CHAN_T(ar_chan_m2in_t, addr_t, id_m2in_t, user_t)
   `AXI_TYPEDEF_R_CHAN_T(r_chan_m2in_t, data_t, id_m2in_t, user_t)
   `AXI_TYPEDEF_REQ_T(m2in_req_t, aw_chan_m2in_t, w_chan_t, ar_chan_m2in_t)
   `AXI_TYPEDEF_RESP_T(m2in_resp_t, b_chan_m2in_t, r_chan_m2in_t)
   m2in_req_t  sb_req, nic_req;
   m2in_resp_t sb_resp, nic_resp;
   `define C2_SB_REQ  sb_req
   `define C2_SB_RESP sb_resp
`else
   `define C2_SB_REQ  masters_req[2]
   `define C2_SB_RESP masters_resp[2]
`endif
   //Master sb
"""

def nic_master_assigns():
    s = ["   //Master nic (c2_eth_nic DMA) -> axi_mux port 1"]
    for ch in ("aw", "ar"):
        for f in ("id", "addr", "len", "size", "burst", "lock", "cache", "prot"):
            s.append(f"   assign nic_req.{ch}.{f} = i_nic_{ch}{f};")
        s += [f"   assign nic_req.{ch}.region = 4'd0;", f"   assign nic_req.{ch}.qos = 4'd0;",
              f"   assign nic_req.{ch}.user = '0;"]
        if ch == "aw":
            s.append("   assign nic_req.aw.atop = 6'd0;")
        s += [f"   assign nic_req.{ch}_valid = i_nic_{ch}valid;",
              f"   assign o_nic_{ch}ready = nic_resp.{ch}_ready;"]
    s += ["   assign nic_req.w.data = i_nic_wdata;", "   assign nic_req.w.strb = i_nic_wstrb;",
          "   assign nic_req.w.last = i_nic_wlast;", "   assign nic_req.w.user = '0;",
          "   assign nic_req.w_valid = i_nic_wvalid;", "   assign o_nic_wready = nic_resp.w_ready;",
          "   assign o_nic_bid = nic_resp.b.id;", "   assign o_nic_bresp = nic_resp.b.resp;",
          "   assign o_nic_bvalid = nic_resp.b_valid;", "   assign nic_req.b_ready = i_nic_bready;",
          "   assign o_nic_rid = nic_resp.r.id;", "   assign o_nic_rdata = nic_resp.r.data;",
          "   assign o_nic_rresp = nic_resp.r.resp;", "   assign o_nic_rlast = nic_resp.r.last;",
          "   assign o_nic_rvalid = nic_resp.r_valid;", "   assign nic_req.r_ready = i_nic_rready;"]
    return "\n".join(s)

M2_MUX = """
`ifdef ETH_NV
""" + nic_master_assigns() + """

   m2in_req_t  [1:0] m2_reqs;
   m2in_resp_t [1:0] m2_resps;
   assign m2_reqs  = {nic_req, sb_req};      // [0] = sb, [1] = nic
   assign sb_resp  = m2_resps[0];
   assign nic_resp = m2_resps[1];

   axi_mux #(
     .SlvAxiIDWidth (3),
     .slv_aw_chan_t (aw_chan_m2in_t), .mst_aw_chan_t (aw_chan_mst_t),
     .w_chan_t      (w_chan_t),
     .slv_b_chan_t  (b_chan_m2in_t),  .mst_b_chan_t  (b_chan_mst_t),
     .slv_ar_chan_t (ar_chan_m2in_t), .mst_ar_chan_t (ar_chan_mst_t),
     .slv_r_chan_t  (r_chan_m2in_t),  .mst_r_chan_t  (r_chan_mst_t),
     .slv_req_t     (m2in_req_t),     .slv_resp_t    (m2in_resp_t),
     .mst_req_t     (slv_req_t),      .mst_resp_t    (slv_resp_t),
     .NoSlvPorts    (2),
     .MaxWTrans     (8),
     .FallThrough   (1'b0),
     .SpillAw (1'b1), .SpillW (1'b0), .SpillB (1'b0), .SpillAr (1'b1), .SpillR (1'b0)
   ) u_m2_mux (
     .clk_i       (clk_i),
     .rst_ni      (rst_ni),
     .test_i      (1'b0),
     .slv_reqs_i  (m2_reqs),
     .slv_resps_o (m2_resps),
     .mst_req_o   (masters_req[2]),
     .mst_resp_i  (masters_resp[2])
   );
`endif
`undef C2_SB_REQ
`undef C2_SB_RESP
"""

# The sb block: retarget masters_req[2] / masters_resp[2] to the macros, mux after it.
SB_START = "   //Master sb\n"
SB_END   = "   assign masters_req[2].r_ready = i_sb_rready;\n"

NICR_ASSIGNS = """`ifdef ETH_NV
   //Slave nicr (c2_eth_nic registers)
   assign o_nicr_awid = slaves_req[9].aw.id;
   assign o_nicr_awaddr = slaves_req[9].aw.addr;
   assign o_nicr_awlen = slaves_req[9].aw.len;
   assign o_nicr_awvalid = slaves_req[9].aw_valid;
   assign slaves_resp[9].aw_ready = i_nicr_awready;
   assign o_nicr_wdata = slaves_req[9].w.data;
   assign o_nicr_wstrb = slaves_req[9].w.strb;
   assign o_nicr_wlast = slaves_req[9].w.last;
   assign o_nicr_wvalid = slaves_req[9].w_valid;
   assign slaves_resp[9].w_ready = i_nicr_wready;
   assign slaves_resp[9].b.id = i_nicr_bid;
   assign slaves_resp[9].b.resp = i_nicr_bresp;
   assign slaves_resp[9].b.user = '0;
   assign slaves_resp[9].b_valid = i_nicr_bvalid;
   assign o_nicr_bready = slaves_req[9].b_ready;
   assign o_nicr_arid = slaves_req[9].ar.id;
   assign o_nicr_araddr = slaves_req[9].ar.addr;
   assign o_nicr_arlen = slaves_req[9].ar.len;
   assign o_nicr_arvalid = slaves_req[9].ar_valid;
   assign slaves_resp[9].ar_ready = i_nicr_arready;
   assign slaves_resp[9].r.id = i_nicr_rid;
   assign slaves_resp[9].r.data = i_nicr_rdata;
   assign slaves_resp[9].r.resp = i_nicr_rresp;
   assign slaves_resp[9].r.last = i_nicr_rlast;
   assign slaves_resp[9].r.user = '0;
   assign slaves_resp[9].r_valid = i_nicr_rvalid;
   assign o_nicr_rready = slaves_req[9].r_ready;
`endif
"""
edit(IC, "   assign o_sdr_rready = slaves_req[8].r_ready;\n",
     "   assign o_sdr_rready = slaves_req[8].r_ready;\n" + NICR_ASSIGNS)

# =============================================================================
# axi_intercon.vh
# =============================================================================
VH = "src/soc/AxiInterconnect/axi_intercon.vh"
def vh_wires():
    s = ["`ifdef ETH_NV", "// ETH_NV: c2_eth_nic DMA master (nic_*, 3-bit IDs) and register slave 9 (nicr_*)."]
    for ch in ("aw", "ar"):
        s += [f"wire  [2:0] nic_{ch}id;", f"wire [31:0] nic_{ch}addr;", f"wire  [7:0] nic_{ch}len;",
              f"wire  [2:0] nic_{ch}size;", f"wire  [1:0] nic_{ch}burst;", f"wire        nic_{ch}lock;",
              f"wire  [3:0] nic_{ch}cache;", f"wire  [2:0] nic_{ch}prot;", f"wire        nic_{ch}valid;",
              f"wire        nic_{ch}ready;"]
    s += ["wire [63:0] nic_wdata;", "wire  [7:0] nic_wstrb;", "wire        nic_wlast;", "wire        nic_wvalid;",
          "wire        nic_wready;", "wire  [2:0] nic_bid;", "wire  [1:0] nic_bresp;", "wire        nic_bvalid;",
          "wire        nic_bready;", "wire  [2:0] nic_rid;", "wire [63:0] nic_rdata;", "wire  [1:0] nic_rresp;",
          "wire        nic_rlast;", "wire        nic_rvalid;", "wire        nic_rready;"]
    for line in NICR_PORTS.split("\n"):
        decl = line.split("wire", 1)[1].rstrip(",")
        width, name = decl.rsplit(" ", 1)
        s.append(f"wire{width} {name[2:]};")
    s.append("`endif")
    return "\n".join(s) + "\n"

edit(VH, "wire        sdr_rready;\n", "wire        sdr_rready;\n" + vh_wires())

def vh_conns():
    names = []
    for line in (nic_master_ports() + "\n" + NICR_PORTS).split("\n"):
        port = line.strip().rstrip(",").split()[-1]
        names.append(f"    .{port} ({port[2:]})")
    return ",\n".join(names)

edit(VH, "    .o_sdr_rready (sdr_rready)\n",
     "    .o_sdr_rready (sdr_rready)\n`ifdef ETH_NV\n    ,\n" + vh_conns() + "\n`endif\n")

# =============================================================================
# soc_top.sv
# =============================================================================
ST = "src/soc/soc_top.sv"
edit(ST, "    input  logic [3:0]  sd_dat_i\n",
     """    input  logic [3:0]  sd_dat_i
`ifdef ETH_NV
    ,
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
    output logic        eth_mdc,
    output logic        eth_mdio_o,
    output logic        eth_mdio_oe,
    input  logic        eth_mdio_i,
    output logic        eth_phy_rst_n
`endif
""")

edit(ST, "       .irq       (sdc_irq)\n   );\n", """       .irq       (sdc_irq)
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

   c2_eth_nic #(.AXI_ID_WIDTH(3), .AXI_ADDR_W(32), .MAC_TARGET("XILINX")) u_eth_nic (
       .clk (clk), .rst (eth_rst),
       .gtx_clk (eth_gtx_clk), .gtx_clk90 (eth_gtx_clk90), .gtx_rst (eth_gtx_rst),
       .rgmii_rx_clk (eth_rgmii_rx_clk), .rgmii_rxd (eth_rgmii_rxd), .rgmii_rx_ctl (eth_rgmii_rx_ctl),
       .rgmii_tx_clk (eth_rgmii_tx_clk), .rgmii_txd (eth_rgmii_txd), .rgmii_tx_ctl (eth_rgmii_tx_ctl),
       .mdc (eth_mdc), .mdio_o (eth_mdio_o), .mdio_oe (eth_mdio_oe), .mdio_i (eth_mdio_i),
       .phy_rst_n (eth_phy_rst_n),
       .irq (eth_irq),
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
""")

edit(ST, "        .NUM_SOURCES_P (7),\n",
     "`ifdef ETH_NV\n        .NUM_SOURCES_P (8),                 // + source 8 = c2_eth_nic\n`else\n"
     "        .NUM_SOURCES_P (7),\n`endif\n")
edit(ST, "        .int_sources({uart2_irq,uart1_irq, spi_flash_irq, spi2_irq, gpio_irq, i2c_irq, ptc_irq}),",
     "`ifdef ETH_NV\n        .int_sources({eth_irq, uart2_irq,uart1_irq, spi_flash_irq, spi2_irq, gpio_irq, i2c_irq, ptc_irq}),\n`else\n"
     "        .int_sources({uart2_irq,uart1_irq, spi_flash_irq, spi2_irq, gpio_irq, i2c_irq, ptc_irq}),\n`endif\n       ")

# =============================================================================
# plic_pkg.sv
# =============================================================================
edit("src/soc/uncore/plic/plic_pkg.sv",
     "  parameter int NUM_SOURCES     = 7;",
     "`ifdef ETH_NV\n"
     "  parameter int NUM_SOURCES     = 8;               // + c2_eth_nic (source 8): SOURCE_ID_WIDTH 3 -> 4\n"
     "`else\n"
     "  parameter int NUM_SOURCES     = 7;\n"
     "`endif\n ")

# =============================================================================
# adrdecs.sv
# =============================================================================
AD = "src/soc/core/mmu/adrdecs.sv"
edit(AD, "  localparam logic [64 : 0] DMA_MASK   = 'h00001FFF;\n",
     """  localparam logic [64 : 0] DMA_MASK   = 'h00001FFF;
`ifdef ETH_NV
  // ETH_NV: c2_eth_nic registers (xbar slave 9), 4 KB at 0x20004000: uncached I/O like DMA/SD.
  localparam logic [63 : 0] NIC_BASE    = 64'h20004000;
  localparam logic [64 : 0] NIC_MASK    = 'h00000FFF;
  // ETH_NV: NIC packet buffers, 32 MB at 0x84000000. Taken OUT of the cacheable DRAM regions
  // (imem/dmem) and decoded as uncached I/O instead: C2 has no cache-maintenance instructions
  // (no Zicbom/Svpbmt), so CPU and NIC DMA agree on buffer contents only if the CPU never
  // caches them. Not executable (AccessRW), no atomics. The DTB reserves this range (no-map).
  localparam logic [63 : 0] NICBUF_BASE = 64'h84000000;
  localparam logic [64 : 0] NICBUF_MASK = 'h01FFFFFF;
  logic imem_raw, dmem_raw, dmareg_sel, nicreg_sel, nicbuf_sel;
`endif
""")
IMEM = "  adrdec #(P.PA_BITS) imemdec(PhysicalAddress, P.IMEM_BASE_ADDRESS[P.PA_BITS-1:0], IMEM_MASK, P.IMEM_SUPPORTED, AccessRX, Size, SUPPORTED_SIZE, SelRegions[1]);\n"
DMEM = "  adrdec #(P.PA_BITS) dmemdec(PhysicalAddress, P.DMEM_BASE_ADDRESS[P.PA_BITS-1:0], DMEM_MASK, P.DMEM_SUPPORTED, AccessRW, Size, SUPPORTED_SIZE, SelRegions[2]);\n"
edit(AD, IMEM + DMEM,
     "`ifdef ETH_NV\n"
     + IMEM.replace("SelRegions[1]", "imem_raw") + DMEM.replace("SelRegions[2]", "dmem_raw")
     + "  assign SelRegions[1] = imem_raw & ~nicbuf_sel;\n  assign SelRegions[2] = dmem_raw & ~nicbuf_sel;\n"
     "`else\n" + IMEM + DMEM + "`endif\n")
DMADEC = "  adrdec #(P.PA_BITS) dmadec(PhysicalAddress, DMA_BASE[P.PA_BITS-1:0], DMA_MASK, 1'b1, AccessRW, Size, 4'b1111, SelRegions[13]);\n"
edit(AD, DMADEC,
     "`ifdef ETH_NV\n"
     + DMADEC.replace("SelRegions[13]", "dmareg_sel")
     + "  adrdec #(P.PA_BITS) nicdec(PhysicalAddress, NIC_BASE[P.PA_BITS-1:0], NIC_MASK, 1'b1, AccessRW, Size, 4'b1111, nicreg_sel);\n"
     + "  adrdec #(P.PA_BITS) nicbufdec(PhysicalAddress, NICBUF_BASE[P.PA_BITS-1:0], NICBUF_MASK, 1'b1, AccessRW, Size, SUPPORTED_SIZE, nicbuf_sel);\n"
     + "  assign SelRegions[13] = dmareg_sel | nicreg_sel | nicbuf_sel;   // all uncached I/O\n"
     "`else\n" + DMADEC + "`endif\n")

# =============================================================================
# soc_top_synth_wrapper_nv.sv
# =============================================================================
WR = "src/soc_top_synth_wrapper_nv.sv"
edit(WR, "    input  wire         sys_clk_i\n);\n", """    input  wire         sys_clk_i
`ifdef ETH_NV
    ,
    // Gigabit Ethernet, RTL8211E-VL, RGMII (bank 13, 2.5 V); pins in src/soc/eth/eth_nv.xdc
    input  wire         eth_rx_clk,
    input  wire [3:0]   eth_rxd,
    input  wire         eth_rx_ctl,
    output wire         eth_tx_clk,
    output wire [3:0]   eth_txd,
    output wire         eth_tx_ctl,
    output wire         eth_mdc,
    inout  wire         eth_mdio,
    output wire         eth_rst_n
`endif
);
""")

edit(WR, "    assign sd_reset = 1'b0;\n", """    assign sd_reset = 1'b0;

`ifdef ETH_NV
    // -------------------------------------------------------------------
    // Ethernet clocks: MMCM off the 100 MHz board clock (as in Forencich's NexysVideo
    // example): VCO 1000 MHz, 125 MHz and 125 MHz @ 90 deg for the RGMII TX path.
    // -------------------------------------------------------------------
    wire eth_mmcm_fb, eth_mmcm_locked, eth_clk125_pre, eth_clk90_pre, eth_gtx_clk, eth_gtx_clk90;
    MMCME2_BASE #(
        .BANDWIDTH         ("OPTIMIZED"),
        .CLKIN1_PERIOD     (10.000),
        .DIVCLK_DIVIDE     (1),
        .CLKFBOUT_MULT_F   (10.000),
        .CLKOUT0_DIVIDE_F  (8.000),
        .CLKOUT0_PHASE     (0.000),
        .CLKOUT1_DIVIDE    (8),
        .CLKOUT1_PHASE     (90.000),
        .REF_JITTER1       (0.010),
        .STARTUP_WAIT      ("FALSE")
    ) u_eth_mmcm (
        .CLKIN1   (sys_clk_ibuf),
        .CLKFBIN  (eth_mmcm_fb),
        .CLKFBOUT (eth_mmcm_fb),
        .CLKFBOUTB(),
        .CLKOUT0  (eth_clk125_pre), .CLKOUT0B (),
        .CLKOUT1  (eth_clk90_pre),  .CLKOUT1B (),
        .CLKOUT2  (), .CLKOUT2B (), .CLKOUT3 (), .CLKOUT3B (), .CLKOUT4 (), .CLKOUT5 (), .CLKOUT6 (),
        .LOCKED   (eth_mmcm_locked),
        .PWRDWN   (1'b0),
        .RST      (~CPU_RESETN)
    );
    BUFG u_eth_clk125_bufg (.I(eth_clk125_pre), .O(eth_gtx_clk));
    BUFG u_eth_clk90_bufg  (.I(eth_clk90_pre),  .O(eth_gtx_clk90));

    // gtx_rst: active high, synchronous to gtx_clk, released 4 cycles after MMCM lock
    (* ASYNC_REG = "TRUE" *) reg [3:0] eth_gtx_rst_sync = 4'hF;
    always @(posedge eth_gtx_clk or negedge eth_mmcm_locked) begin
        if (!eth_mmcm_locked) eth_gtx_rst_sync <= 4'hF;
        else                  eth_gtx_rst_sync <= {eth_gtx_rst_sync[2:0], 1'b0};
    end
    wire eth_gtx_rst = eth_gtx_rst_sync[3];

    // RX IDELAYs: FIXED, tap 0 (the RTL8211E adds the RX clock skew itself), as in
    // Forencich's NexysVideo example. Own IDELAYCTRL on the 200 MHz refclk (bank 13).
    IDELAYCTRL u_eth_idelayctrl (.REFCLK(clk_ref_200), .RST(~refclk_pll_locked), .RDY());
    wire [4:0] eth_rx_in  = {eth_rx_ctl, eth_rxd};
    wire [4:0] eth_rx_dly;
    generate for (gi = 0; gi < 5; gi++) begin : g_eth_idelay
        IDELAYE2 #(
            .IDELAY_TYPE           ("FIXED"),
            .IDELAY_VALUE          (0),
            .DELAY_SRC             ("IDATAIN"),
            .REFCLK_FREQUENCY      (200.0),
            .HIGH_PERFORMANCE_MODE ("TRUE"),
            .SIGNAL_PATTERN        ("DATA")
        ) u_idelay (
            .IDATAIN (eth_rx_in[gi]), .DATAOUT (eth_rx_dly[gi]),
            .DATAIN (1'b0), .C (1'b0), .CE (1'b0), .INC (1'b0), .CINVCTRL (1'b0),
            .CNTVALUEIN (5'd0), .CNTVALUEOUT (), .LD (1'b0), .LDPIPEEN (1'b0), .REGRST (1'b0)
        );
    end endgenerate

    // MDIO: bit-banged by the NIC's MDIO register; pin = oe ? o : Z (pull-up in the XDC)
    wire eth_mdio_o, eth_mdio_oe, eth_mdio_i;
    IOBUF u_eth_mdio_iobuf (.IO(eth_mdio), .I(eth_mdio_o), .T(~eth_mdio_oe), .O(eth_mdio_i));
`endif
""")

edit(WR, "        .sd_dat_i               (sd_dat_i),\n", """        .sd_dat_i               (sd_dat_i),
`ifdef ETH_NV
        .eth_gtx_clk            (eth_gtx_clk),
        .eth_gtx_clk90          (eth_gtx_clk90),
        .eth_gtx_rst            (eth_gtx_rst),
        .eth_rgmii_rx_clk       (eth_rx_clk),
        .eth_rgmii_rxd          (eth_rx_dly[3:0]),
        .eth_rgmii_rx_ctl       (eth_rx_dly[4]),
        .eth_rgmii_tx_clk       (eth_tx_clk),
        .eth_rgmii_txd          (eth_txd),
        .eth_rgmii_tx_ctl       (eth_tx_ctl),
        .eth_mdc                (eth_mdc),
        .eth_mdio_o             (eth_mdio_o),
        .eth_mdio_oe            (eth_mdio_oe),
        .eth_mdio_i             (eth_mdio_i),
        .eth_phy_rst_n          (eth_rst_n),
`endif
""")

# =============================================================================
# run_synthesis_y2.tcl
# =============================================================================
RS = "run_synthesis_y2.tcl"
edit(RS, "    if {[info exists ::NV_CORE_CDIV]} { lappend DEFINES NV_CORE_CDIV=$::NV_CORE_CDIV }\n}\n",
     """    if {[info exists ::NV_CORE_CDIV]} { lappend DEFINES NV_CORE_CDIV=$::NV_CORE_CDIV }
}
# ETH_NV: c2_eth_nic (src/soc/eth) on the Nexys Video RGMII PHY. Needs BOARD_NV.
set ETH [expr {[info exists ::ETH_NV] && $::ETH_NV}]
if {$ETH && !$NV} { error "ETH_NV needs BOARD_NV" }
if {$ETH} { lappend DEFINES ETH_NV=1; lappend C2_BUILTIN ETH_NV=1 }
""")
edit(RS, "read_verilog -sv $SOC_DIR/sdcard/sdcard_wrap.sv\n",
     """read_verilog -sv $SOC_DIR/sdcard/sdcard_wrap.sv
## ---------- ETH_NV: c2_eth_nic + Forencich MAC / DMA (src/soc/eth) ----------
if {$ETH} {
    foreach _f [lsort [glob $SOC_DIR/eth/forencich/*.v]] { read_verilog $_f }
    read_verilog -sv $SOC_DIR/eth/c2_eth_nic.sv
}
""")
edit(RS, "    read_xdc $SOC_DIR/pin-assignment-nv-bscan.xdc\n",
     """    read_xdc $SOC_DIR/pin-assignment-nv-bscan.xdc
    if {$ETH} {
        read_xdc $SOC_DIR/eth/eth_nv.xdc
        # Forencich's per-instance CDC constraints (Tcl, applied to the synthesized netlist)
        foreach _t {rgmii_phy_if eth_mac_1g_rgmii eth_mac_fifo axis_async_fifo sync_reset} {
            read_xdc -unmanaged $SOC_DIR/eth/forencich/$_t.tcl
        }
    }
""")

# =============================================================================
# apply
# =============================================================================
for path in edits:
    if not pathlib.Path(path).exists():
        sys.exit(f"*** {path} not found (run from the Concordia-2 repo root) -- nothing written")
out = {}
for path, lst in edits.items():
    s = pathlib.Path(path).read_text()
    if "ETH_NV" in s:
        sys.exit(f"*** {path} already mentions ETH_NV (already patched?) -- nothing written")
    for old, new in lst:
        n = s.count(old)
        if n != 1:
            sys.exit(f"*** {path}: anchor found {n}x, expected 1 -- nothing written:\n    {old.splitlines()[0]!r}")
        s = s.replace(old, new)
    out[path] = s

# axi_intercon.sv: the sb block (retarget to macros, then the mux)
s = out[IC]
a, b = s.find(SB_START), s.find(SB_END)
if s.count(SB_START) != 1 or s.count(SB_END) != 1 or not (0 <= a < b):
    sys.exit("*** axi_intercon.sv: sb block anchors not found exactly once -- nothing written")
b += len(SB_END)
blk = s[a:b]
n_req, n_resp = blk.count("masters_req[2]"), blk.count("masters_resp[2]")
blk = blk.replace("masters_req[2]", "`C2_SB_REQ").replace("masters_resp[2]", "`C2_SB_RESP")
blk = blk.replace("{3'd0,i_sb_awid}", "i_sb_awid").replace("{3'd0,i_sb_arid}", "i_sb_arid")
blk = blk.replace(SB_START, M2_DEFS, 1)
s = s[:a] + blk + M2_MUX + s[b:]
rest = s.replace(blk, "")
if "masters_req[2]." in rest or "masters_resp[2]." in rest:
    sys.exit("*** axi_intercon.sv: masters_req[2]/masters_resp[2] used outside the sb block -- nothing written")
out[IC] = s

# new wrap script
W0 = pathlib.Path("wrap_nexys200t_m50_512.tcl")
if not W0.exists():
    sys.exit("*** wrap_nexys200t_m50_512.tcl not found -- nothing written")
w = W0.read_text()
if w.count("set ::BOARD_NV     1\n") != 1 or w.count("out_nexys200t_m50_512]") != 1:
    sys.exit("*** wrap_nexys200t_m50_512.tcl anchors not found -- nothing written")
w = w.replace("set ::BOARD_NV     1\n", "set ::BOARD_NV     1\nset ::ETH_NV       1   ;# c2_eth_nic (src/soc/eth)\n")
w = w.replace("out_nexys200t_m50_512]", "out_nexys200t_m50_512_eth]")
WE = pathlib.Path("wrap_nexys200t_m50_512_eth.tcl")
if WE.exists():
    sys.exit(f"*** {WE} already exists -- nothing written")

for path, s in out.items():
    pathlib.Path(path).write_text(s)
    print(f"patched {path}")
WE.write_text(w)
print(f"wrote   {WE}")
print(f"(sb block: {n_req} masters_req[2] + {n_resp} masters_resp[2] references retargeted)")
