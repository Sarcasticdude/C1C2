#!/usr/bin/env python3
"""Generate the Vivado 2018.2 board file for the Alinx AXKU5 V1.1.

    python3 gen_board_files.py            -> ./axku5/1.1/{board.xml,part0_pins.xml,preset.xml}

Pins come from the AXKU5/ACKU5 1.1 user manuals and were checked against the
xcku5p-ffvb676 package in Vivado (see ../docs/axku5_draft.xdc). The structure
mirrors the Xilinx KCU116 board file (same package). Interfaces: DDR4, the
200 MHz DDR4 reference clock, USB-UART, 4 LEDs, KEY2-4, and KEY1 as reset.
The bank-84 200 MHz clock (AC13/AC14) is deliberately left out: its IOSTANDARD
is unverified.
"""
import os

PART = "xcku5p-ffvb676-2-i"
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "axku5", "1.1")

# ---- DDR4 pins (name -> loc), board wiring per the Alinx manual ----------
DQ = "C16 G16 D15 G17 H17 H16 D16 E15 B19 C17 B20 B15 A19 A15 A20 B17 " \
     "G20 D19 D20 F19 G21 E18 D18 F18 C23 C22 A24 B22 A25 D21 B24 E21".split()
DM = "G15 C18 H18 A22".split()
DQS_T = "E16 A17 F20 C21".split()
DQS_C = "E17 A18 E20 B21".split()
ADR = "D26 D25 E26 C24 C26 F24 M26 B25 G26 B26 E25 H26 D23 F25".split() + \
      ["K25", "E23", "F22"]                       # adr14=WE_n adr15=CAS_n adr16=RAS_n
DDR4 = (
    [("act_n", "J26")] +
    [(f"adr{i}", p) for i, p in enumerate(ADR)] +
    [("ba0", "M25"), ("ba1", "F23"), ("bg0", "K26"),
     ("ck_c", "G25"), ("ck_t", "G24"), ("cke", "L24"), ("cs_n", "D24")] +
    [(f"dm_dbi_n{i}", p) for i, p in enumerate(DM)] +
    [(f"dq{i}", p) for i, p in enumerate(DQ)] +
    [(f"dqs_c{i}", p) for i, p in enumerate(DQS_C)] +
    [(f"dqs_t{i}", p) for i, p in enumerate(DQS_T)] +
    [("odt", "H24"), ("reset_n", "L25")]
)
assert len(DDR4) == 71 and len({p for _, p in DDR4}) == 71

CMD = 'iostandard="SSTL12_DCI"      output_impedance="RDRV_40_40" slew="FAST"'
CK = 'iostandard="DIFF_SSTL12_DCI" output_impedance="RDRV_40_40" slew="FAST"'
POD = ('output_impedance="RDRV_40_40" slew="FAST" ibuf_low_pwr="FALSE" ODT="RTT_40" '
       'equalization="EQ_LEVEL2" pre_emphasis="RDRV_240"')


def ddr4_attr(n):
    if n.startswith("ck_"):
        return CK
    if n == "reset_n":
        return 'iostandard="LVCMOS12"        drive="8"'
    if n.startswith("dqs_"):
        return 'iostandard="DIFF_POD12_DCI"  ' + POD
    if n.startswith(("dq", "dm_")):
        return 'iostandard="POD12_DCI"       ' + POD
    return CMD


# ---- part0 pin table: (name, loc, attrs) in index order ------------------
LV33 = 'iostandard="LVCMOS33"'
PINS = [("KEY1_RESET_N", "J14", LV33),
        ("KEY2", "J15", LV33), ("KEY3", "J13", LV33), ("KEY4", "H13", LV33),
        ("LED1", "J12", LV33 + ' drive="8"'), ("LED2", "H14", LV33 + ' drive="8"'),
        ("LED3", "F13", LV33 + ' drive="8"'), ("LED4", "H12", LV33 + ' drive="8"'),
        ("USB_UART_TXD", "AD15", LV33),          # FPGA output -> CP2102 RXD
        ("USB_UART_RXD", "AE15", LV33),          # FPGA input  <- CP2102 TXD
        ("DDR4_CLKREF_P", "K22", 'iostandard="DIFF_SSTL12"'),
        ("DDR4_CLKREF_N", "K23", 'iostandard="DIFF_SSTL12"')]
DDR4_BASE = len(PINS)
PINS += [(f"c0_ddr4_{n}", p, ddr4_attr(n)) for n, p in DDR4]
IDX = {n: i for i, (n, _, _) in enumerate(PINS)}


def part0_pins():
    rows = [f'    <pin index="{i}" name ="{n}" {a} loc="{p}"/>' for i, (n, p, a) in enumerate(PINS)]
    return ('<?xml version="1.0" encoding="UTF-8" standalone="no" ?>\n'
            f'<part_info part_name="{PART}">\n  <pins>\n' + "\n".join(rows) +
            '\n  </pins>\n</part_info>\n')


def port_map(logical, physical, direction, pins, vector=True):
    rng = f' left="{len(pins) - 1}" right="0"' if vector else ""
    maps = "\n".join(f'                <pin_map port_index="{i}" component_pin="{p}"/>'
                     for i, p in enumerate(pins))
    return (f'            <port_map logical_port="{logical}" physical_port="{physical}" dir="{direction}"{rng}>\n'
            f'              <pin_maps>\n{maps}\n              </pin_maps>\n            </port_map>')


def ddr4_interface():
    def grp(prefix):
        return [f"c0_ddr4_{n}" for n, _ in DDR4 if n.rstrip("0123456789") == prefix]
    pm = [port_map("ACT_N", "c0_ddr4_act_n", "out", grp("act_n"), False),
          port_map("ADR", "c0_ddr4_adr", "out", grp("adr")),
          port_map("BA", "c0_ddr4_ba", "out", grp("ba")),
          port_map("BG", "c0_ddr4_bg", "out", grp("bg"), False),
          port_map("CK_C", "c0_ddr4_ck_c", "out", grp("ck_c"), False),
          port_map("CK_T", "c0_ddr4_ck_t", "out", grp("ck_t"), False),
          port_map("CKE", "c0_ddr4_cke", "out", grp("cke"), False),
          port_map("CS_N", "c0_ddr4_cs_n", "out", grp("cs_n"), False),
          port_map("DM_N", "c0_ddr4_dm_dbi_n", "inout", grp("dm_dbi_n")),
          port_map("DQ", "c0_ddr4_dq", "inout", grp("dq")),
          port_map("DQS_C", "c0_ddr4_dqs_c", "inout", grp("dqs_c")),
          port_map("DQS_T", "c0_ddr4_dqs_t", "inout", grp("dqs_t")),
          port_map("ODT", "c0_ddr4_odt", "out", grp("odt"), False),
          port_map("RESET_N", "c0_ddr4_reset_n", "out", grp("reset_n"), False)]
    return ('        <interface mode="master" name="ddr4_sdram" type="xilinx.com:interface:ddr4_rtl:1.0" '
            'of_component="ddr4_sdram" preset_proc="ddr4_sdram_preset">\n'
            '          <description>DDR4 2 GB, 32-bit (2x MT40A512M16LY-062E), banks 66/67</description>\n'
            '          <preferred_ips>\n            <preferred_ip vendor="xilinx.com" library="ip" name="ddr4" order="0"/>\n'
            '          </preferred_ips>\n          <port_maps>\n' + "\n".join(pm) +
            '\n          </port_maps>\n        </interface>')


def simple_interface(mode, name, itype, comp, preset, ips, maps, params=""):
    pre = f' preset_proc="{preset}"' if preset else ""
    ipx = "\n".join(f'            <preferred_ip vendor="xilinx.com" library="ip" name="{ip}" order="{o}"/>'
                    for o, ip in enumerate(ips))
    par = f'          <parameters>\n{params}\n          </parameters>\n' if params else ""
    return (f'        <interface mode="{mode}" name="{name}" type="{itype}" of_component="{comp}"{pre}>\n'
            f'{par}          <preferred_ips>\n{ipx}\n          </preferred_ips>\n'
            f'          <port_maps>\n' + "\n".join(maps) + '\n          </port_maps>\n        </interface>')


def connection(comp, first, last):
    return (f'    <connection name="part0_{comp}" component1="part0" component2="{comp}">\n'
            f'      <connection_map name="part0_{comp}_1" typical_delay="5" c1_st_index="{IDX[first]}" '
            f'c1_end_index="{IDX[last]}" c2_st_index="0" c2_end_index="{IDX[last] - IDX[first]}"/>\n'
            f'    </connection>')


def board_xml():
    ifaces = [
        ddr4_interface(),
        simple_interface("slave", "sys_clk_ddr4", "xilinx.com:interface:diff_clock_rtl:1.0", "sys_clk_ddr4",
                         "sys_clk_ddr4_preset", ["clk_wiz", "util_ds_buf"],
                         [port_map("CLK_P", "sys_clk_ddr4_p", "in", ["DDR4_CLKREF_P"], False),
                          port_map("CLK_N", "sys_clk_ddr4_n", "in", ["DDR4_CLKREF_N"], False)],
                         '            <parameter name="frequency" value="200000000"/>'),
        simple_interface("master", "led_4bits", "xilinx.com:interface:gpio_rtl:1.0", "led_4bits",
                         "led_4bits_preset", ["axi_gpio"],
                         [port_map("TRI_O", "led_4bits_tri_o", "out", ["LED1", "LED2", "LED3", "LED4"])]),
        simple_interface("master", "push_buttons_3bits", "xilinx.com:interface:gpio_rtl:1.0", "push_buttons_3bits",
                         "push_buttons_3bits_preset", ["axi_gpio"],
                         [port_map("TRI_I", "push_buttons_3bits_tri_i", "in", ["KEY2", "KEY3", "KEY4"])]),
        simple_interface("master", "usb_uart", "xilinx.com:interface:uart_rtl:1.0", "usb_uart",
                         None, ["axi_uartlite", "axi_uart16550"],
                         [port_map("TxD", "usb_uart_txd", "out", ["USB_UART_TXD"], False),
                          port_map("RxD", "usb_uart_rxd", "in", ["USB_UART_RXD"], False)]),
        simple_interface("slave", "reset", "xilinx.com:signal:reset_rtl:1.0", "reset",
                         None, ["proc_sys_reset"],
                         [port_map("RESET", "reset", "in", ["KEY1_RESET_N"], False)],
                         '            <parameter name="rst_polarity" value="0"/>'),
    ]
    comps = '''    <component name="ddr4_sdram" display_name="DDR4 SDRAM" type="chip" sub_type="ddr" major_group="External Memory" part_name="MT40A512M16LY-062E" vendor="Micron" spec_url="https://www.micron.com">
      <description>2x 8Gb x16 DDR4 = 2 GB, 32-bit. Vivado 2018.2 lacks LY-062E; the preset uses MT40A512M16HA-075E (same geometry)</description>
      <parameters>
        <parameter name="ddr_type" value="ddr4"/>
        <parameter name="size" value="2GB"/>
      </parameters>
      <component_modes>
        <component_mode name="ddr4_sdram" display_name="ddr4_sdram">
          <interfaces>
            <interface name="ddr4_sdram"/>
            <interface name="sys_clk_ddr4" optional="true"/>
          </interfaces>
        </component_mode>
      </component_modes>
    </component>
    <component name="sys_clk_ddr4" display_name="200 MHz DDR4 reference clock" type="chip" sub_type="system_clock" major_group="Clock Sources" part_name="200MHz-diff-osc" vendor="Alinx">
      <description>200 MHz differential oscillator on the SoM, bank 66 GC pins K22/K23</description>
      <parameters>
        <parameter name="frequency" value="200000000"/>
      </parameters>
      <preferred_ips>
        <preferred_ip vendor="xilinx.com" library="ip" name="ddr4" order="0"/>
        <preferred_ip vendor="xilinx.com" library="ip" name="clk_wiz" order="1"/>
      </preferred_ips>
    </component>
    <component name="led_4bits" display_name="LED" type="chip" sub_type="led" major_group="General Purpose Input or Output" part_name="LED" vendor="Alinx">
      <description>User LEDs LED1-LED4 on the carrier, active high</description>
    </component>
    <component name="push_buttons_3bits" display_name="Push buttons" type="chip" sub_type="push_button" major_group="General Purpose Input or Output" part_name="KEY" vendor="Alinx">
      <description>User keys KEY2-KEY4, active LOW (idle high)</description>
    </component>
    <component name="usb_uart" display_name="USB UART" type="chip" sub_type="uart" major_group="Miscellaneous" part_name="CP2102GM" vendor="SiliconLabs">
      <description>USB-to-UART bridge (mini-USB on the carrier)</description>
    </component>
    <component name="reset" display_name="FPGA Reset (KEY1)" type="chip" sub_type="system_reset" major_group="Reset" part_name="KEY" vendor="Alinx">
      <description>KEY1 used as reset, active LOW</description>
    </component>'''
    conns = "\n".join([
        connection("reset", "KEY1_RESET_N", "KEY1_RESET_N"),
        connection("push_buttons_3bits", "KEY2", "KEY4"),
        connection("led_4bits", "LED1", "LED4"),
        connection("usb_uart", "USB_UART_TXD", "USB_UART_RXD"),
        connection("sys_clk_ddr4", "DDR4_CLKREF_P", "DDR4_CLKREF_N"),
        connection("ddr4_sdram", PINS[DDR4_BASE][0], PINS[-1][0]),
    ])
    return f'''<?xml version="1.0" encoding="UTF-8" standalone="no" ?>
<board schema_version="2.1" vendor="alinx.com" name="axku5" display_name="Alinx AXKU5 (ACKU5 SoM) Kintex UltraScale+ XCKU5P" url="https://www.alinx.com" preset_file="preset.xml">
  <compatible_board_revisions>
    <revision id="0">1.1</revision>
  </compatible_board_revisions>
  <file_version>1.1</file_version>
  <description>Alinx AXKU5 V1.1: ACKU5 SoM (xcku5p-ffvb676-2-i, 2 GB DDR4) on the AXKU5 carrier. Unofficial, generated by gen_board_files.py</description>
  <components>
    <component name="part0" display_name="Alinx AXKU5" type="fpga" part_name="{PART}" pin_map_file="part0_pins.xml" vendor="xilinx" spec_url="https://www.xilinx.com/products/silicon-devices/fpga/kintex-ultrascale-plus.html">
      <description>Kintex UltraScale+ FPGA on the ACKU5 SoM</description>
      <interfaces>
{chr(10).join(ifaces)}
      </interfaces>
    </component>
{comps}
  </components>
  <jtag_chains>
    <jtag_chain name="chain1">
      <position name="0" component="part0"/>
    </jtag_chain>
  </jtag_chains>
  <connections>
{conns}
  </connections>
  <ip_associated_rules>
    <ip_associated_rule name="default">
      <ip vendor="xilinx.com" library="ip" name="ddr4" version="*" ip_interface="C0_SYS_CLK">
        <associated_board_interfaces>
          <associated_board_interface name="sys_clk_ddr4" order="0"/>
        </associated_board_interfaces>
      </ip>
    </ip_associated_rule>
  </ip_associated_rules>
</board>
'''


PRESET = '''<?xml version="1.0" encoding="UTF-8" standalone="no" ?>
<ip_presets schema="1.0">
  <!-- Same settings as ../../ddr4/create_ddr4_ip.tcl (validated on the board in stage 2). -->
  <ip_preset preset_proc_name="ddr4_sdram_preset">
    <ip vendor="xilinx.com" library="ip" name="ddr4">
      <user_parameters>
        <user_parameter name="CONFIG.C0.DDR4_MemoryType" value="Components"/>
        <user_parameter name="CONFIG.C0.DDR4_MemoryPart" value="MT40A512M16HA-075E"/>
        <user_parameter name="CONFIG.C0.DDR4_DataWidth" value="32"/>
        <user_parameter name="CONFIG.C0.DDR4_DataMask" value="DM_NO_DBI"/>
        <user_parameter name="CONFIG.C0.DDR4_TimePeriod" value="1250"/>
        <user_parameter name="CONFIG.C0.DDR4_InputClockPeriod" value="5000"/>
        <user_parameter name="CONFIG.C0.DDR4_CasLatency" value="11"/>
        <user_parameter name="CONFIG.C0.DDR4_CasWriteLatency" value="9"/>
        <user_parameter name="CONFIG.System_Clock" value="Differential"/>
        <user_parameter name="CONFIG.C0.DDR4_AxiAddressWidth" value="31"/>
      </user_parameters>
    </ip>
  </ip_preset>
  <ip_preset preset_proc_name="sys_clk_ddr4_preset">
    <ip vendor="xilinx.com" library="ip" name="clk_wiz" ip_interface="CLK_IN1_D">
      <user_parameters>
        <user_parameter name="CONFIG.PRIM_IN_FREQ" value="200"/>
        <user_parameter name="CONFIG.PRIM_SOURCE" value="Differential_clock_capable_pin"/>
      </user_parameters>
    </ip>
    <ip vendor="xilinx.com" library="ip" name="util_ds_buf">
      <user_parameters>
        <user_parameter name="CONFIG.C_BUF_TYPE" value="IBUFDS"/>
        <user_parameter name="CONFIG.C_SIZE" value="1"/>
      </user_parameters>
    </ip>
  </ip_preset>
  <ip_preset preset_proc_name="led_4bits_preset">
    <ip vendor="xilinx.com" library="ip" name="axi_gpio" ip_interface="GPIO">
      <user_parameters>
        <user_parameter name="CONFIG.C_GPIO_WIDTH" value="4"/>
        <user_parameter name="CONFIG.C_ALL_OUTPUTS" value="1"/>
        <user_parameter name="CONFIG.C_ALL_INPUTS" value="0"/>
      </user_parameters>
    </ip>
  </ip_preset>
  <ip_preset preset_proc_name="push_buttons_3bits_preset">
    <ip vendor="xilinx.com" library="ip" name="axi_gpio" ip_interface="GPIO">
      <user_parameters>
        <user_parameter name="CONFIG.C_GPIO_WIDTH" value="3"/>
        <user_parameter name="CONFIG.C_ALL_INPUTS" value="1"/>
        <user_parameter name="CONFIG.C_ALL_OUTPUTS" value="0"/>
      </user_parameters>
    </ip>
  </ip_preset>
</ip_presets>
'''

if __name__ == "__main__":
    os.makedirs(OUT, exist_ok=True)
    for name, text in (("board.xml", board_xml()), ("part0_pins.xml", part0_pins()), ("preset.xml", PRESET)):
        with open(os.path.join(OUT, name), "w") as f:
            f.write(text)
        print("wrote", os.path.join(OUT, name))
