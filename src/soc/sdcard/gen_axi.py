#!/usr/bin/env python3
#
# LiteSDCard standalone generator, AXI variant, for the Concordia-2 AXKU5 SoC.
#
# Derived from litesdcard/gen.py (upstream b68dfde). Differences:
#   - control port is an AXI4-Lite slave  (upstream: Wishbone slave)
#   - DMA port is an AXI4 master, 64-bit  (upstream: Wishbone master, 32-bit)
# LiteX inserts the Wishbone->AXI bridges internally; both ends of every
# remaining Wishbone link are LiteX-generated.
#
# Output: <out>/gateware/litesdcard_core.v, <out>/csr.csv, <out>/csr.json, <out>/software/

import argparse

from migen import *

from litex.build.generic_platform import *
from litex.build.xilinx.platform import XilinxPlatform

from litex.gen import LiteXModule
from litex.soc.interconnect import axi
from litex.soc.integration.soc import SoCBusHandler, SoCRegion
from litex.soc.integration.soc_core import *
from litex.soc.integration.builder import *
from litex.soc.cores.clock import *

# IOs ----------------------------------------------------------------------------------------------

_io = [
    ("clk", 0, Pins(1)),
    ("rst", 1, Pins(1)),
    ("irq", 0, Pins(1)),

]

# SD card pads, inout form: Xilinx IOBUFs inside the core (upstream behaviour).
# CMD and DAT0-3 need pull-ups (board or IOB PULLUP).
# *_dir drive external level-shifter direction pins; AXKU5 has none -> leave unconnected.
_io_sdcard_inout = [
    ("sdcard", 0,
        Subsignal("data",      Pins(4)),
        Subsignal("cmd",       Pins(1)),
        Subsignal("clk",       Pins(1)),
        Subsignal("cd",        Pins(1)),
        Subsignal("cmd_dir",   Pins(1)),
        Subsignal("dat0_dir",  Pins(1)),
        Subsignal("dat13_dir", Pins(1)),
    ),
]

# SD card pads, split form (--split-pads): no inout, no vendor primitive; the SoC top owns the
# IOBUFs. `data` is the 4-bit INPUT (SDPHY sizes the bus from len(pads.data)).
_io_sdcard_split = [
    ("sdcard", 0,
        Subsignal("clk",     Pins(1)),
        Subsignal("cmd_i",   Pins(1)),
        Subsignal("cmd_o",   Pins(1)),
        Subsignal("cmd_oe",  Pins(1)),
        Subsignal("data",    Pins(4)),
        Subsignal("data_o",  Pins(4)),
        Subsignal("data_oe", Pins(1)),
        Subsignal("cd",      Pins(1)),
    ),
]

def use_split_pads():
    """Replace SDPHYIOGen with a split-pad version. Same timing as the upstream SDRTristate /
    SDROutput lowering (InferredSDRTristate): o, oe and i each registered once in sys, so the
    PHY's data_i_ce (MultiReg n=1) alignment is unchanged."""
    import litesdcard.phy as phy

    class SDPHYIOSplit(phy.SDPHYIO):
        def __init__(self, clocker, sdpads, pads):
            self.sync += [
                pads.clk.eq(~clocker.clk),
                pads.cmd_o.eq(sdpads.cmd.o),
                pads.cmd_oe.eq(sdpads.cmd.oe),
                sdpads.cmd.i.eq(pads.cmd_i),
                pads.data_o.eq(sdpads.data.o),
                pads.data_oe.eq(sdpads.data.oe),
                sdpads.data.i.eq(pads.data),
            ]
            self.add_data_i_ce(clocker, sdpads)

    phy.SDPHYIOGen = SDPHYIOSplit

# Core ---------------------------------------------------------------------------------------------

# --no-dma: the core's byte streams leave the module; the SoC wrapper owns the FIFOs.
#   sd_rx_*: card -> host read data  (core.source). valid/data/last out, ready in.
#   sd_tx_*: host -> card write data (core.sink).  valid/data in, ready out. The core
#            drives sink.last itself from block_length, so it is not a port.
_io_streams = [
    ("sd_rx", 0,
        Subsignal("valid", Pins(1)),
        Subsignal("ready", Pins(1)),
        Subsignal("data",  Pins(8)),
        Subsignal("last",  Pins(1)),
    ),
    ("sd_tx", 0,
        Subsignal("valid", Pins(1)),
        Subsignal("ready", Pins(1)),
        Subsignal("data",  Pins(8)),
    ),
]

class LiteSDCardNoDMA(LiteXModule):
    """add_sdcard() (litex soc.py) without SDBlock2MemDMA / SDMem2BlockDMA."""
    def __init__(self, soc, name="sdcard"):
        from litesdcard.phy import SDPHY
        from litesdcard.core import SDCore
        from litex.soc.interconnect.csr_eventmanager import EventManager, EventSourcePulse, EventSourceLevel

        pads = soc.platform.request(name)
        self.phy  = phy  = SDPHY(pads, soc.platform.device, soc.sys_clk_freq, cmd_timeout=10e-1, data_timeout=10e-1)
        self.core = core = SDCore(phy)

        rx = soc.platform.request("sd_rx")
        tx = soc.platform.request("sd_tx")
        self.comb += [
            rx.valid.eq(core.source.valid),
            rx.data.eq(core.source.data),
            rx.last.eq(core.source.last),
            core.source.ready.eq(rx.ready),
            core.sink.valid.eq(tx.valid),
            core.sink.data.eq(tx.data),
            tx.ready.eq(core.sink.ready),
        ]

        self.ev = ev = EventManager()
        ev.card_detect = EventSourcePulse(description="SDCard has been ejected/inserted.")
        ev.data_done   = EventSourceLevel(description="Transfer completed  (cmd and data).")
        ev.cmd_done    = EventSourceLevel(description="Command completed.")
        ev.finalize()
        self.comb += [
            ev.card_detect.trigger.eq(phy.card_detect_irq),
            ev.data_done.trigger.eq(core.data_event.fields.done),
            ev.cmd_done.trigger.eq(core.cmd_event.fields.done),
        ]

class LiteSDCardAXICore(SoCMini):
    def __init__(self, platform, clk_freq, dma_data_width=64, with_dma=True):
        self.crg = CRG(platform.request("clk"), platform.request("rst"))

        SoCMini.__init__(self, platform,
            clk_freq       = clk_freq,
            bus_standard   = "axi-lite",
            bus_data_width = 32,
            csr_data_width = 32,
        )

        # AXI4-Lite control slave (the SoC xbar drives it).
        axil_ctrl = axi.AXILiteInterface(data_width=32, address_width=32)
        self.bus.add_master(name="axil_ctrl", master=axil_ctrl)
        platform.add_extension(axil_ctrl.get_ios("axil_ctrl"))
        self.comb += axil_ctrl.connect_to_pads(platform.request("axil_ctrl"), mode="slave")

        if not with_dma:
            self.sdcard = LiteSDCardNoDMA(self, name="sdcard")
            self.comb += platform.request("irq").eq(self.sdcard.ev.irq)
            return

        # AXI4 DMA master (drives a DRAM-reaching xbar slave port).
        axi_dma = axi.AXIInterface(data_width=dma_data_width, address_width=32, id_width=1)
        platform.add_extension(axi_dma.get_ios("axi_dma"))
        self.comb += axi_dma.connect_to_pads(platform.request("axi_dma"), mode="master")

        self.dma_bus = SoCBusHandler(
            name          = "SoCDMABusHandler",
            standard      = "axi",
            data_width    = dma_data_width,
            address_width = 32,
        )
        self.dma_bus.add_slave("dma", slave=axi_dma, region=SoCRegion(origin=0x00000000, size=0x100000000))

        self.add_sdcard(name="sdcard")

        self.comb += platform.request("irq").eq(self.sdcard.ev.irq)

# Build --------------------------------------------------------------------------------------------

def main():
    parser = argparse.ArgumentParser(description="LiteSDCard AXI core generator (Concordia-2).")
    parser.add_argument("--clk-freq",       default="100e6", help="Core clock frequency (Hz).")
    parser.add_argument("--dma-data-width", default=64,      help="AXI DMA data width.")
    parser.add_argument("--output-dir",     default="build", help="Output directory.")
    parser.add_argument("--split-pads",     action="store_true",
        help="Expose cmd/data as separate i/o/oe ports (no IOBUF inside the core).")
    parser.add_argument("--no-dma",         action="store_true",
        help="No AXI DMA master: export the core's RX/TX byte streams instead.")
    args = parser.parse_args()

    if args.split_pads:
        use_split_pads()
    io = _io + (_io_sdcard_split if args.split_pads else _io_sdcard_inout)
    if args.no_dma:
        io += _io_streams
    platform = XilinxPlatform(device="", io=io)
    core     = LiteSDCardAXICore(platform,
        clk_freq       = int(float(args.clk_freq)),
        dma_data_width = int(args.dma_data_width),
        with_dma       = not args.no_dma,
    )
    builder  = Builder(core,
        output_dir = args.output_dir,
        csr_csv    = f"{args.output_dir}/csr.csv",
        csr_json   = f"{args.output_dir}/csr.json",
    )
    builder.build(build_name="litesdcard_core", run=False)

if __name__ == "__main__":
    main()
