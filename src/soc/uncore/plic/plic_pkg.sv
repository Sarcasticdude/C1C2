//----------------------------------------------------------------------------- 
// File: plic_pkg.sv
//-----------------------------------------------------------------------------
package plic_pkg;
  // Number of interrupt sources (1..NUM_SOURCES)
  // AUDIT-FIX PLIC-B4 (single source of truth, cf. Wally P.PLIC_NUM_SRC): the design
  // instantiates plic_top with NUM_SOURCES_P=7 (live source 7 = uart2, ndev=7), but
  // the package said 6. clog2(7+1)=clog2(6+1)=3 so widths survived only by the clog2
  // boundary; an 8th source would have silently broken claim/complete IDs. Fix to 7.
`ifdef C1C2
  parameter int NUM_SOURCES     = 9;               // + mailbox response ready (source 9)
`elsif ETH_NV
  parameter int NUM_SOURCES     = 8;               // + c2_eth_nic (source 8): SOURCE_ID_WIDTH 3 -> 4
`else
  parameter int NUM_SOURCES     = 7;
`endif
                // 7 sources (ptc,i2c,gpio,spi2,spi_flash,uart1,uart2)
  // Number of hart contexts: M-mode (0) and S-mode (1)
  parameter int NUM_CONTEXTS    = 2;
  // Widths
  localparam int SOURCE_ID_WIDTH = $clog2(NUM_SOURCES+1);
  // AUDIT-FIX PLIC-B3 (priority value range is spec-fixed at 3 bits, 0..7; cvw
  // plic_apb.sv:131 intPriority<=Din[2:0]): decouple PRIORITY_WIDTH from
  // SOURCE_ID_WIDTH — they are unrelated concepts. Stays 3, but no longer tracks the
  // source count.
  localparam int PRIORITY_WIDTH  = 3;
  localparam int THRESHOLD_WIDTH = 32;

  // Memory map offsets (relative to PLIC_BASE_ADDR)
  localparam int PRIORITY_BASE    = 'h000000;
  localparam int PRIORITY_MASK    = 'hFFF000;  // Upper bits mask for priority region
  localparam int PENDING_BASE     = 'h001000;
  localparam int PENDING_MASK     = 'hFFFF80;  // Mask for 128B pending region
  localparam int ENABLE_BASE      = 'h002000;
  localparam int ENABLE_MASK      = 'hFFFF80;  // Mask for 128B enable region
  localparam int CONTEXT_STRIDE   = 'h001000;
  localparam int THRESHOLD_OFFSET = 'h200000; // for hart/target 0
  localparam int CLAIM_OFFSET     = 'h200004; // for hart/target 0

  // Only machine-mode context defined
  typedef enum logic [0:0] {
    CONTEXT_MACHINE = 1'b0
  } plic_context_e;
endpackage