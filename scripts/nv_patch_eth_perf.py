#!/usr/bin/env python3
"""nv_patch_eth_perf.py -- AXI bus-occupancy counters for the NIC DMA port and the DDR3 port.

Run from the Concordia-2 repo root, after nv_patch_eth.py (and nv_patch_eth_m5.py if used):
    python3 scripts/nv_patch_eth_perf.py

Nine free-running 32-bit counters in c2_eth_nic, read-only, all on core_clk (50 MHz):
  0x070 PERF_CYCLES       every clock
  0x074 PERF_NIC_R        NIC DMA port R beats   (rvalid & rready)       TX frames read
  0x078 PERF_NIC_W        NIC DMA port W beats   (wvalid & wready)       RX frames written
  0x07C PERF_NIC_AWAIT    NIC AR or AW waiting   (valid & !ready)         arbitration / slave busy
  0x080 PERF_NIC_WWAIT    NIC W beat waiting     (wvalid & !wready)
  0x084 PERF_DDR_R        DDR3 slave port R beats, all masters (xbar side of axi_cdc)
  0x088 PERF_DDR_W        DDR3 slave port W beats, all masters
  0x08C PERF_DDR_ARWAIT   DDR3 port AR waiting   (arvalid & !arready)
  0x090 PERF_DDR_WWAIT    DDR3 port W waiting    (wvalid & !wready)
Utilisation of a channel = beats / cycles (64-bit beats; one channel peaks at 3.2 Gb/s).
The DDR3 port signals come out of axi_intercon as six 1-bit taps (perf_ddr_*), behind ETH_NV.
Every edit is anchored; on any miss or if already patched, NOTHING is written.
"""
import pathlib, sys

out = {}
def load(p):
    if p not in out:
        f = pathlib.Path(p)
        if not f.exists(): sys.exit(f"*** {p} not found (run from the repo root) -- nothing written")
        out[p] = f.read_text()
        if "perf_ddr" in out[p] or "PERF_CYCLES" in out[p]:
            sys.exit(f"*** {p} already has the perf counters -- nothing written")
    return out[p]
def sub(p, old, new):
    s = load(p); n = s.count(old)
    if n != 1: sys.exit(f"*** {p}: anchor found {n}x, expected 1 -- nothing written:\n    {old.splitlines()[0]!r}")
    out[p] = s.replace(old, new)

TAPS = ["rv", "rr", "wv", "wr", "arv", "arr"]
SIG = {"rv": "slaves_resp[1].r_valid", "rr": "slaves_req[1].r_ready", "wv": "slaves_req[1].w_valid",
       "wr": "slaves_resp[1].w_ready", "arv": "slaves_req[1].ar_valid", "arr": "slaves_resp[1].ar_ready"}

# ---- axi_intercon.sv: six output taps on the DDR3 slave port (core_clk side of axi_cdc)
IC = "src/soc/AxiInterconnect/axi_intercon.sv"
sub(IC, "    output wire        o_nicr_rready\n`endif\n`ifdef CT_TRACE_WRITER_XBAR\n",
    "    output wire        o_nicr_rready,\n"
    "    // ETH_NV perf taps: DDR3 slave port handshakes, xbar side of axi_cdc (core_clk)\n"
    + ",\n".join(f"    output wire        o_perf_ddr_{t}" for t in TAPS) + "\n`endif\n`ifdef CT_TRACE_WRITER_XBAR\n")
sub(IC, "   assign o_nicr_rready = slaves_req[9].r_ready;\n",
    "   assign o_nicr_rready = slaves_req[9].r_ready;\n"
    + "".join(f"   assign o_perf_ddr_{t} = {SIG[t]};\n" for t in TAPS))

# ---- axi_intercon.vh: wires + connections
VH = "src/soc/AxiInterconnect/axi_intercon.vh"
sub(VH, "wire        nicr_rready;\n`endif\n",
    "wire        nicr_rready;\n" + "".join(f"wire        perf_ddr_{t};\n" for t in TAPS) + "`endif\n")
sub(VH, "    .o_nicr_rready (nicr_rready)\n`endif\n",
    "    .o_nicr_rready (nicr_rready),\n" + ",\n".join(f"    .o_perf_ddr_{t} (perf_ddr_{t})" for t in TAPS) + "\n`endif\n")

# ---- soc_top.sv: into the NIC
ST = "src/soc/soc_top.sv"
sub(ST, "       .irq (eth_irq),\n",
    "       .irq (eth_irq),\n       "
    + " ".join(f".perf_ddr_{t} (perf_ddr_{t})," for t in TAPS) + "\n")

# ---- c2_eth_nic.sv: ports, counters, registers
NIC = "src/soc/eth/c2_eth_nic.sv"
sub(NIC, "    output wire                     irq,            // level: |(IRQ_STATUS & IRQ_EN)\n",
    "    output wire                     irq,            // level: |(IRQ_STATUS & IRQ_EN)\n"
    "    // DDR3 slave-port handshakes (axi_intercon perf taps); tie to 0 where absent\n"
    + "".join(f"    input  wire                     perf_ddr_{t},\n" for t in TAPS))
sub(NIC, "endmodule\n\n`default_nettype wire",
"""    // =========================================================================
    // Bus-occupancy counters (free-running; software takes differences)
    // =========================================================================
    logic [31:0] perf_cycles, perf_nic_r, perf_nic_w, perf_nic_await, perf_nic_wwait;
    logic [31:0] perf_ddr_r, perf_ddr_w, perf_ddr_arwait, perf_ddr_wwait;
    always_ff @(posedge clk) begin
        if (rst) begin
            perf_cycles <= '0; perf_nic_r <= '0; perf_nic_w <= '0; perf_nic_await <= '0; perf_nic_wwait <= '0;
            perf_ddr_r <= '0; perf_ddr_w <= '0; perf_ddr_arwait <= '0; perf_ddr_wwait <= '0;
        end else begin
            perf_cycles <= perf_cycles + 32'd1;
            if (m_axi_rvalid & m_axi_rready)                  perf_nic_r      <= perf_nic_r      + 32'd1;
            if (m_axi_wvalid & m_axi_wready)                  perf_nic_w      <= perf_nic_w      + 32'd1;
            if ((m_axi_arvalid & ~m_axi_arready) | (m_axi_awvalid & ~m_axi_awready))
                                                              perf_nic_await  <= perf_nic_await  + 32'd1;
            if (m_axi_wvalid & ~m_axi_wready)                 perf_nic_wwait  <= perf_nic_wwait  + 32'd1;
            if (perf_ddr_rv & perf_ddr_rr)                    perf_ddr_r      <= perf_ddr_r      + 32'd1;
            if (perf_ddr_wv & perf_ddr_wr)                    perf_ddr_w      <= perf_ddr_w      + 32'd1;
            if (perf_ddr_arv & ~perf_ddr_arr)                 perf_ddr_arwait <= perf_ddr_arwait + 32'd1;
            if (perf_ddr_wv & ~perf_ddr_wr)                   perf_ddr_wwait  <= perf_ddr_wwait  + 32'd1;
        end
    end

endmodule

`default_nettype wire""")
sub(NIC, "                        default: r_data_q <= 32'd0;\n",
"""                        12'h070: r_data_q <= perf_cycles;
                        12'h074: r_data_q <= perf_nic_r;
                        12'h078: r_data_q <= perf_nic_w;
                        12'h07C: r_data_q <= perf_nic_await;
                        12'h080: r_data_q <= perf_nic_wwait;
                        12'h084: r_data_q <= perf_ddr_r;
                        12'h088: r_data_q <= perf_ddr_w;
                        12'h08C: r_data_q <= perf_ddr_arwait;
                        12'h090: r_data_q <= perf_ddr_wwait;
                        default: r_data_q <= 32'd0;
""")

# ---- testbench: tie the taps to 0
TB = "src/soc/eth/tb/tb_c2_eth_nic.sv"
sub(TB, "        .irq(irq),\n",
    "        .irq(irq),\n        " + " ".join(f".perf_ddr_{t}(1'b0)," for t in TAPS) + "\n")

for p, s in out.items():
    pathlib.Path(p).write_text(s); print(f"patched {p}")
