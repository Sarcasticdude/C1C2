#!/usr/bin/env python3
"""nv_patch_eth_m5.py -- give the c2_eth_nic DMA its own crossbar master (port 4), on top of ETH_NV.

Run from the Concordia-2 repo root, after nv_patch_eth.py:   python3 scripts/nv_patch_eth_m5.py

Everything new is behind `ifdef ETH_M5` (RTL) / ::ETH_M5 (Tcl). With ETH_M5 unset, the ETH_NV
(axi_mux) build is unchanged; the one unconditional change is the PLIC priority decode fix.

  axi_intercon.sv  NoMasters 4 -> 5 under ETH_M5; port 2 = CPU uncached (sb) alone again; NIC DMA
                   = master 4 (3-bit IDs zero-extended to 4). The axi_mux is built only for
                   ETH_NV without ETH_M5.
                   Slave IDs inside the crossbar become 7 bits ({master[2:0], id[3:0]}). They are
                   compressed to 6 bits at every slave port and expanded on B/R, a bijection on
                   the IDs actually used, so NO slave module, axi_cdc user, MIG ID adapter or MIG
                   changes:
                        IFU  0 -> 00iiii   LSU 1 -> 01iiii   DMA 3 -> 11iiii
                        sb   2 -> 100iii   NIC 4 -> 101iii   (sb and NIC use <= 3 ID bits)
  c2_eth_nic.sv    BUF_LO / BUF_HI parameters (0 = off): a ring runs only if
                   BUF_LO <= base and base + N*2048 <= BUF_HI; STATUS bit 3 = base rejected.
  soc_top.sv       ETH_M5: BUF_LO 0x84000000, BUF_HI 0x86000000 (the uncached, no-map window).
  plic_core.sv     priority registers decoded for words 1..31 with a 5-bit index (was 1..7, so
                   source 8's priority was unwritable and the NIC interrupt could never fire).
  run_synthesis_y2.tcl   ::ETH_M5 -> define ETH_M5 (needs ::ETH_NV)
  wrap_nexys200t_m50_512_eth_m5.tcl   new: the ETH build + ::ETH_M5, own output dir

Every edit is anchored; if any anchor is missing or a file is already patched, NOTHING is written.
"""
import pathlib, re, sys

out = {}
def load(p):
    if p not in out:
        f = pathlib.Path(p)
        if not f.exists():
            sys.exit(f"*** {p} not found (run from the repo root) -- nothing written")
        out[p] = f.read_text()
        if "ETH_M5" in out[p] or "C2_ETH_MUX" in out[p]:
            sys.exit(f"*** {p} already mentions ETH_M5 (already patched?) -- nothing written")
    return out[p]
def sub(p, old, new, count=1):
    s = load(p)
    n = s.count(old)
    if n != count:
        sys.exit(f"*** {p}: anchor found {n}x, expected {count} -- nothing written:\n    {old.splitlines()[0]!r}")
    out[p] = s.replace(old, new)

# ============================================================================ axi_intercon.sv
IC = "src/soc/AxiInterconnect/axi_intercon.sv"
sub(IC, "`ifdef CT_TRACE_WRITER_XBAR\n  `error \"DMA_EN and CT_TRACE_WRITER_XBAR",
"""`ifdef ETH_M5
`ifndef ETH_NV
  `error "ETH_M5 needs ETH_NV"
`endif
`ifdef CT_TRACE_WRITER_XBAR
  `error "ETH_M5 and CT_TRACE_WRITER_XBAR cannot be combined"
`endif
`else
`ifdef ETH_NV
`define C2_ETH_MUX            // ETH_NV without ETH_M5: NIC DMA shares port 2 through axi_mux
`endif
`endif
`ifdef CT_TRACE_WRITER_XBAR
  `error "DMA_EN and CT_TRACE_WRITER_XBAR""")

sub(IC, "  // slave-side ID width stays 6 (no MIG / adapter / DDR4 ID changes).\n  localparam int unsigned NoMasters   = 32'd4;\n",
"""  // slave-side ID width stays 6 (no MIG / adapter / DDR4 ID changes).
`ifdef ETH_M5
  // ETH_M5: master 4 = c2_eth_nic DMA. $clog2(5) = 3, so crossbar slave IDs are 7 bits;
  // c2_idc / c2_idd below map them to the 6-bit slave ports, so nothing outside changes.
  localparam int unsigned NoMasters   = 32'd5;
`else
  localparam int unsigned NoMasters   = 32'd4;
`endif
""")

sub(IC, "`ifdef ETH_NV\n   // ETH_NV: crossbar master port 2 = axi_mux",
        "`ifdef C2_ETH_MUX\n   // ETH_NV: crossbar master port 2 = axi_mux")
sub(IC, "`ifdef ETH_NV\n   //Master nic (c2_eth_nic DMA) -> axi_mux port 1",
        "`ifdef C2_ETH_MUX\n   //Master nic (c2_eth_nic DMA) -> axi_mux port 1")

def m4():
    s = ["`ifdef ETH_M5",
         "   //Master nic (c2_eth_nic DMA) = crossbar master 4 (3-bit IDs, zero-extended)"]
    for ch in ("aw", "ar"):
        s.append(f"   assign masters_req[4].{ch}.id = {{1'b0, i_nic_{ch}id}};")
        for f in ("addr", "len", "size", "burst", "lock", "cache", "prot"):
            s.append(f"   assign masters_req[4].{ch}.{f} = i_nic_{ch}{f};")
        s += [f"   assign masters_req[4].{ch}.region = 4'd0;", f"   assign masters_req[4].{ch}.qos = 4'd0;",
              f"   assign masters_req[4].{ch}.user = '0;"]
        if ch == "aw":
            s.append("   assign masters_req[4].aw.atop = 6'd0;")
        s += [f"   assign masters_req[4].{ch}_valid = i_nic_{ch}valid;",
              f"   assign o_nic_{ch}ready = masters_resp[4].{ch}_ready;"]
    s += ["   assign masters_req[4].w.data = i_nic_wdata;", "   assign masters_req[4].w.strb = i_nic_wstrb;",
          "   assign masters_req[4].w.last = i_nic_wlast;", "   assign masters_req[4].w.user = '0;",
          "   assign masters_req[4].w_valid = i_nic_wvalid;", "   assign o_nic_wready = masters_resp[4].w_ready;",
          "   assign o_nic_bid = masters_resp[4].b.id[2:0];", "   assign o_nic_bresp = masters_resp[4].b.resp;",
          "   assign o_nic_bvalid = masters_resp[4].b_valid;", "   assign masters_req[4].b_ready = i_nic_bready;",
          "   assign o_nic_rid = masters_resp[4].r.id[2:0];", "   assign o_nic_rdata = masters_resp[4].r.data;",
          "   assign o_nic_rresp = masters_resp[4].r.resp;", "   assign o_nic_rlast = masters_resp[4].r.last;",
          "   assign o_nic_rvalid = masters_resp[4].r_valid;", "   assign masters_req[4].r_ready = i_nic_rready;",
          "`endif"]
    return "\n".join(s) + "\n"
sub(IC, "`undef C2_SB_REQ\n`undef C2_SB_RESP\n", "`undef C2_SB_REQ\n`undef C2_SB_RESP\n" + m4())

sub(IC, "  `AXI_TYPEDEF_RESP_T(mst_resp_t, b_chan_slv_t, r_chan_slv_t)\n",
"""  `AXI_TYPEDEF_RESP_T(mst_resp_t, b_chan_slv_t, r_chan_slv_t)

  // Slave-port ID mapping. Without ETH_M5 both are the identity (6 bits in, 6 out).
  // With ETH_M5 the crossbar's slave IDs are {master[2:0], id[3:0]} (7 bits). The masters
  // use at most: IFU 4, LSU 4, sb 1, DMA 4, NIC 3 ID bits = 58 IDs, so this bijection
  // fits them into the existing 6-bit slave ports (MIG, adapter and slaves unchanged):
  //   master 0 IFU -> 00iiii   1 LSU -> 01iiii   3 DMA -> 11iiii   2 sb -> 100iii   4 NIC -> 101iii
`ifdef ETH_M5
  function automatic logic [5:0] c2_idc(input id_slv_t i);
    case (i[6:4])
      3'd0:    c2_idc = {2'b00, i[3:0]};
      3'd1:    c2_idc = {2'b01, i[3:0]};
      3'd3:    c2_idc = {2'b11, i[3:0]};
      3'd2:    c2_idc = {3'b100, i[2:0]};
      default: c2_idc = {3'b101, i[2:0]};          // 3'd4: NIC
    endcase
  endfunction
  function automatic id_slv_t c2_idd(input logic [5:0] o);
    case (o[5:4])
      2'b00:   c2_idd = {3'd0, o[3:0]};
      2'b01:   c2_idd = {3'd1, o[3:0]};
      2'b11:   c2_idd = {3'd3, o[3:0]};
      default: c2_idd = o[3] ? {3'd4, 1'b0, o[2:0]} : {3'd2, 1'b0, o[2:0]};
    endcase
  endfunction
`else
  function automatic id_slv_t c2_idc(input id_slv_t i); c2_idc = i; endfunction
  function automatic id_slv_t c2_idd(input id_slv_t o); c2_idd = o; endfunction
`endif
""")

s = load(IC)
s, n1 = re.subn(r"assign (o_\w+_(?:aw|ar)id) = ((?:slaves_req\[\d\]|ram_mig_req)\.(?:aw|ar)\.id);",
                r"assign \1 = c2_idc(\2);", s)
s, n2 = re.subn(r"assign ((?:slaves_resp\[\d\]|ram_mig_resp)\.(?:b|r)\.id) = (i_\w+_(?:b|r)id);",
                r"assign \1 = c2_idd(\2);", s)
if (n1, n2) != (20, 20):
    sys.exit(f"*** {IC}: slave ID assigns found {n1}/{n2}, expected 20/20 -- nothing written")
out[IC] = s
sub(IC, ".en_default_mst_port_i (4'b0000),", ".en_default_mst_port_i ('0),     ", count=2)

# ============================================================================ c2_eth_nic.sv
NIC = "src/soc/eth/c2_eth_nic.sv"
sub(NIC, "    parameter     MAC_TARGET    = \"XILINX\"\n) (",
"""    parameter     MAC_TARGET    = "XILINX",
    // Packet-buffer window (ETH_M5): a ring runs only if it lies wholly inside [BUF_LO, BUF_HI).
    // BUF_HI = 0 turns the check off (testbench, ETH_NV builds).
    parameter logic [31:0] BUF_LO = 32'h0,
    parameter logic [31:0] BUF_HI = 32'h0
) (""")
sub(NIC, "    wire         rx_run  = ctrl_rx_en & (rx_base != 32'd0);     // never DMA to address 0\n"
         "    wire         tx_run  = ctrl_tx_en & (tx_base != 32'd0);\n",
"""    wire  [32:0] rx_end  = {1'b0, rx_base} + (33'd1 << (5'(rx_log2n) + 5'd11));
    wire  [32:0] tx_end  = {1'b0, tx_base} + (33'd1 << (5'(tx_log2n) + 5'd11));
    wire         rx_base_ok = (BUF_HI == 32'd0) || (rx_base >= BUF_LO && rx_end <= {1'b0, BUF_HI});
    wire         tx_base_ok = (BUF_HI == 32'd0) || (tx_base >= BUF_LO && tx_end <= {1'b0, BUF_HI});
    wire         base_reject = (ctrl_rx_en & (rx_base != 32'd0) & ~rx_base_ok)
                             | (ctrl_tx_en & (tx_base != 32'd0) & ~tx_base_ok);
    wire         rx_run  = ctrl_rx_en & (rx_base != 32'd0) & rx_base_ok;   // never DMA to 0 or outside the window
    wire         tx_run  = ctrl_tx_en & (tx_base != 32'd0) & tx_base_ok;
""")
sub(NIC, "12'h008: r_data_q <= {26'd0, mac_speed, 1'b0, axi_err_seen, tx_run, rx_run};",
         "12'h008: r_data_q <= {26'd0, mac_speed, base_reject, axi_err_seen, tx_run, rx_run};")

# ============================================================================ soc_top.sv
ST = "src/soc/soc_top.sv"
sub(ST, "   c2_eth_nic #(.AXI_ID_WIDTH(3), .AXI_ADDR_W(32), .MAC_TARGET(\"XILINX\")) u_eth_nic (",
"""   c2_eth_nic #(.AXI_ID_WIDTH(3), .AXI_ADDR_W(32),
`ifdef ETH_M5
                .BUF_LO(32'h84000000), .BUF_HI(32'h86000000),   // DTB trace_ring / nic_buffers, no-map
`endif
                .MAC_TARGET("XILINX")) u_eth_nic (""")

# ============================================================================ plic_core.sv
PL = "src/soc/uncore/plic/plic_core.sv"
sub(PL, """      end else if (wb_write_i & wb_addr_i[23:5] == 'b0) begin
          if (wb_sel_i[0])  priority_o[wb_addr_i[4:2]][PRIORITY_WIDTH-1:0  ] <= wb_wdata_i[PRIORITY_WIDTH-1:0 ];""",
"""      end else if (wb_write_i & wb_addr_i[23:7] == 'b0) begin
          // Words 1..31 with a 5-bit index (was words 0..7, [4:2]: source 8 and up could not
          // be given a priority, so their interrupts never fired). Out-of-range words ignored.
          if (wb_sel_i[0] && wb_addr_i[6:2] != 5'd0 && 32'(wb_addr_i[6:2]) <= NUM_SOURCES_P)
              priority_o[wb_addr_i[6:2]][PRIORITY_WIDTH-1:0  ] <= wb_wdata_i[PRIORITY_WIDTH-1:0 ];""")
sub(PL, """          if (wb_addr_i[23:5] == 'b0) begin
              if (wb_addr_i[4:2] == 3'd0)
                  wb_rdata_o = 32'd0;                  // priority word 0 reserved
              else
                  wb_rdata_o = {{(32-PRIORITY_WIDTH){1'b0}}, priority_o[wb_addr_i[4:2]]};""",
"""          if (wb_addr_i[23:7] == 'b0) begin
              if (wb_addr_i[6:2] == 5'd0 || 32'(wb_addr_i[6:2]) > NUM_SOURCES_P)
                  wb_rdata_o = 32'd0;                  // word 0 reserved; no such source
              else
                  wb_rdata_o = {{(32-PRIORITY_WIDTH){1'b0}}, priority_o[wb_addr_i[6:2]]};""")

# ============================================================================ build Tcl
RS = "run_synthesis_y2.tcl"
sub(RS, "if {$ETH} { lappend DEFINES ETH_NV=1; lappend C2_BUILTIN ETH_NV=1 }\n",
"""if {$ETH} { lappend DEFINES ETH_NV=1; lappend C2_BUILTIN ETH_NV=1 }
# ETH_M5: NIC DMA on its own crossbar master (port 4) instead of the shared axi_mux. Needs ETH_NV.
if {[info exists ::ETH_M5] && $::ETH_M5} {
    if {!$ETH} { error "ETH_M5 needs ETH_NV" }
    lappend DEFINES ETH_M5=1; lappend C2_BUILTIN ETH_M5=1
}
""")
W0 = pathlib.Path("wrap_nexys200t_m50_512_eth.tcl")
WE = pathlib.Path("wrap_nexys200t_m50_512_eth_m5.tcl")
if not W0.exists(): sys.exit(f"*** {W0} not found -- nothing written")
if WE.exists():     sys.exit(f"*** {WE} already exists -- nothing written")
w = W0.read_text()
a1, a2 = "set ::ETH_NV       1   ;# c2_eth_nic (src/soc/eth)\n", "out_nexys200t_m50_512_eth]"
if w.count(a1) != 1 or w.count(a2) != 1: sys.exit(f"*** {W0}: anchors not found -- nothing written")
w = w.replace(a1, a1 + "set ::ETH_M5       1   ;# NIC DMA = crossbar master 4\n").replace(a2, "out_nexys200t_m50_512_eth_m5]")

for p, s in out.items():
    pathlib.Path(p).write_text(s); print(f"patched {p}")
WE.write_text(w); print(f"wrote   {WE}")
print("slave ID assigns wrapped: 20 AW/AR (c2_idc) + 20 B/R (c2_idd)")
