// =============================================================================
// periph_cfg.svh -- peripheral bus configuration (docs/apb4_native/PHASE0_PREP_PLAN.md §3).
// Included by soc_top.sv. Every define can be overridden on the command line.
//
// Bus front end per peripheral:
//   CX_<P>_BUS_WB  defined  -> APB -> apb2wb_classic -> original Wishbone core (debug path,
//                              kept permanently)
//                  undefined -> native APB4 front end (APB4_NATIVE_PLAN.md N1-N5)
//   CX_PERIPH_BUS_WB forces the Wishbone path for ALL peripherals.
//   Default (since 2026-12-04, APB4_NATIVE_PLAN.md I6): native APB4 for every peripheral
//   marked *_NATIVE_READY below, Wishbone for the rest (PTC, plan N7).
//   CX_PERIPH_BUS_NATIVE is accepted for old command lines; it is now the default.
//
// Error responses (PSLVERR) from apb_slot_port's rule filter:
//   CX_APB_ERR_MODE  0 off | 1 shadow (computed + logged in simulation, never driven)
//                    | 2 enforce (illegal access -> PSLVERR, core never sees it)
//   CX_APB_PROT_CHECK  defined -> class C7: unprivileged (PPROT[0]=0) access -> PSLVERR
// =============================================================================
`ifndef CX_PERIPH_CFG_SVH
`define CX_PERIPH_CFG_SVH

// Peripherals whose native APB4 front end exists (APB4_NATIVE_PLAN.md §0.2 I1-I5).
`define CX_GPIO_NATIVE_READY
`define CX_I2C_NATIVE_READY
`define CX_PLIC_NATIVE_READY
`define CX_SPI_NATIVE_READY
`define CX_UART_NATIVE_READY

`ifndef CX_PERIPH_BUS_WB
  // Default: native where it exists, Wishbone for the rest.
  `ifndef CX_UART_NATIVE_READY
    `ifndef CX_UART_BUS_WB
      `define CX_UART_BUS_WB
    `endif
  `endif
  `ifndef CX_GPIO_NATIVE_READY
    `ifndef CX_GPIO_BUS_WB
      `define CX_GPIO_BUS_WB
    `endif
  `endif
  `ifndef CX_SPI_NATIVE_READY
    `ifndef CX_SPI_BUS_WB
      `define CX_SPI_BUS_WB
    `endif
  `endif
  `ifndef CX_I2C_NATIVE_READY
    `ifndef CX_I2C_BUS_WB
      `define CX_I2C_BUS_WB
    `endif
  `endif
  `ifndef CX_PTC_NATIVE_READY
    `ifndef CX_PTC_BUS_WB
      `define CX_PTC_BUS_WB
    `endif
  `endif
  `ifndef CX_PLIC_NATIVE_READY
    `ifndef CX_PLIC_BUS_WB
      `define CX_PLIC_BUS_WB
    `endif
  `endif
`endif

`ifdef CX_PERIPH_BUS_WB
  `ifndef CX_UART_BUS_WB
    `define CX_UART_BUS_WB
  `endif
  `ifndef CX_GPIO_BUS_WB
    `define CX_GPIO_BUS_WB
  `endif
  `ifndef CX_SPI_BUS_WB
    `define CX_SPI_BUS_WB
  `endif
  `ifndef CX_I2C_BUS_WB
    `define CX_I2C_BUS_WB
  `endif
  `ifndef CX_PTC_BUS_WB
    `define CX_PTC_BUS_WB
  `endif
  `ifndef CX_PLIC_BUS_WB
    `define CX_PLIC_BUS_WB
  `endif
`endif

`ifndef CX_APB_ERR_MODE
  `define CX_APB_ERR_MODE 2
`endif

// Placeholder for a slot whose native front end does not exist yet.
`define CX_NATIVE_MISSING(NAME, IDX) \
  assign dev_rd[IDX] = 32'h0; assign dev_rdy[IDX] = 1'b1; assign dev_err[IDX] = 1'b1; \
  initial $fatal(1, {"periph_cfg: native APB4 front end for ", NAME, " is not implemented yet; build with CX_", NAME, "_BUS_WB"});

`endif
