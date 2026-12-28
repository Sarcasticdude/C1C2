// =============================================================================
// apb_err_pkg.sv -- per-peripheral APB access rules (docs/apb4_native/PHASE0_PREP_PLAN.md §4).
// One function, used by apb_slot_port (RTL filter) and readable as the register-map spec.
//
// Classes:  C1 offset is not a defined register        C2 write to a read-only register
//           C4 partial write to a full-width-only reg   C7 unprivileged access (PPROT[0]=0)
// The offset is relative to the slot base (the slot decode itself is apb_decoder's).
// =============================================================================
package apb_err_pkg;

    typedef enum logic [2:0] {K_UART, K_GPIO, K_SPIF, K_SPI2, K_I2C, K_PTC, K_PLIC, K_ERRCAP} slot_kind_e;

    // Interrupt sources of the PLIC, by the same switches as plic_pkg::NUM_SOURCES (kept apart
    // so that this package still compiles alone). With 7 here, the priority registers of
    // source 8 (the NIC) and 9 (the C1C2 mailbox) were refused in enforce mode, their priority
    // stayed 0 and they never interrupted (VC707, 2026-12-29).
`ifdef C1C2
    localparam int unsigned PLIC_NSRC = 9;
`elsif ETH_NV
    localparam int unsigned PLIC_NSRC = 8;
`else
    localparam int unsigned PLIC_NSRC = 7;
`endif
    typedef enum logic [2:0] {E_NONE = 3'd0, E_C1 = 3'd1, E_C2 = 3'd2, E_C4 = 3'd4, E_C7 = 3'd7} err_e;

    /* verilator lint_off UNUSEDSIGNAL */  // prot[2:1]: secure/instruction, kept for the CSP
                                          // secure-zone check; off[23:8] unused by small slots
    function automatic err_e check(slot_kind_e kind, logic [23:0] off, logic wr,
                                   logic [3:0] strb, logic [2:0] prot, bit prot_check);
    /* verilator lint_on UNUSEDSIGNAL */
        logic [2:0] r;                       // register index off[4:2] for the 8-register cores
        r = off[4:2];
        if (prot_check && !prot[0]) return E_C7;
        case (kind)
            K_UART: begin                    // 16550: 8 regs at 4-byte stride, slot 128 B
                if (off[6:0] >= 7'h20)        return E_C1;   // 0x20-0x7F aliases
                if (wr && (r == 3'd5 || r == 3'd6)) return E_C2; // LSR, MSR
            end
            K_GPIO: begin                    // IN OUT OE IOSEL IE IS, slot 256 B
                if (off[7:0] >= 8'h20)        return E_C1;
                if (r == 3'd6 || r == 3'd7)   return E_C1;   // 0x18/0x1C (read back IO_SEL)
                if (wr && r == 3'd0)          return E_C2;   // IN
            end
            K_SPIF: begin                    // SPCR SPSR SPDR SPER SS, slot 128 B
                if (off[6:0] >= 7'h20)        return E_C1;
                if (r >= 3'd5)                return E_C1;   // 0x14-0x1C
            end
            K_SPI2: begin                    // as SPIF + burst window 0x20-0x7F (read only)
                if (off[6:0] >= 7'h20) begin
                    if (wr)                   return E_C2;
                end else if (r >= 3'd5)       return E_C1;
            end
            K_I2C: begin                     // PRERlo PRERhi CTR TXR/RXR CR/SR, slot 256 B
                if (off[7:0] >= 8'h20)        return E_C1;
                if (r >= 3'd5)                return E_C1;   // 0x14 TXR / 0x18 CR readbacks, 0x1C
            end
            K_PTC: begin                     // CNTR HRC LRC CTRL, 32-bit only, slot 256 B
                if (off[7:0] >= 8'h10)        return E_C1;
                if (wr && strb != 4'hF)       return E_C4;
            end
            K_PLIC: begin                    // PLIC_NSRC sources, 2 contexts (plic_core.sv). Byte
                logic [21:0] w;              // lanes are supported (PSTRB -> wb_sel), so no C4.
                w = off[23:2];               // word index
                if (w >= 22'h1 && w <= 22'(PLIC_NSRC))           ;   // priority[1..PLIC_NSRC]
                else if (w == 22'h400) begin                         // 0x1000 pending
                    if (wr)                 return E_C2;
                end else if (w == 22'h800 || w == 22'h820)       ;   // enables ctx 0 / 1
                else if (w == 22'h80000 || w == 22'h80400)       ;   // thresholds
                else if (w == 22'h80001 || w == 22'h80401)       ;   // claim / complete
                else                        return E_C1;
            end
            K_ERRCAP: begin                  // apb_err_cap (BL-01): STATUS ADDR INFO, slot 256 B
                if (off[7:0] >= 8'h0C)        return E_C1;
                if (wr && r != 3'd0)          return E_C2;   // ADDR, INFO
            end
            default: ;
        endcase
        return E_NONE;
    endfunction

endpackage
