// =============================================================================
// apb_err_cap.sv -- APB error-capture registers (BL-01, docs/apb4_native/BUG_FIX_PLAN.md §6,
// option B1). ChipXPRT in-house.
//
// Uncached stores are posted: when PSLVERR comes back, the store has retired and no trap can
// be taken (loads fault precisely, F12). This block records the first erroring APB transfer
// so firmware or a debugger can see that an illegal access happened.
//
// It watches the bridge side of apb_decoder and captures every completing transfer with
// PSLVERR = 1 (reads and writes, every slot including its own, and decoder holes).
//
// Registers (APB slot 8, 0x2000_0700, 256 B; 32-bit, PREADY = 1):
//   0x00 STATUS  [0] VALID     an error was captured           write 1 to clear (with INFO/ADDR)
//                [1] OVERFLOW  another error came while VALID  write 1 to clear
//   0x04 ADDR    PADDR of the captured transfer                read only
//   0x08 INFO    [0]     WRITE (1 = write)                     read only
//                [6:4]   CLASS 1 C1 undefined offset, 2 C2 write to read-only, 3 DECERR (no
//                        slot), 4 C4 partial write, 5 DEV (the device's own PSLVERR), 7 C7
//                        unprivileged (PPROT[0] = 0)
//                [10:8]  PPROT
//                [15:12] PSTRB
//                [19:16] SLOT (0-8, 0xF = decoder hole)
// While VALID = 1 a new error only sets OVERFLOW; ADDR/INFO keep the first one. A W1C of VALID
// in the same clock as a new error is not possible (one transfer per clock, and the W1C write
// is itself a legal transfer). Illegal accesses to this block (other offsets: C1; writes to
// ADDR/INFO: C2) are answered by its apb_slot_port and captured like any other.
// =============================================================================
module apb_err_cap #(
    parameter int unsigned N_SLV = 9
)(
    input  logic              clk,
    input  logic              rst,            // synchronous, active high (wb_rst)
    // observed: the bridge side of apb_decoder
    input  logic              m_psel,
    input  logic              m_penable,
    input  logic              m_pready,
    input  logic              m_pslverr,
    input  logic              m_pwrite,
    input  logic [31:0]       m_paddr,
    input  logic [2:0]        m_pprot,
    input  logic [3:0]        m_pstrb,
    input  logic [N_SLV-1:0]  slot_sel,       // apb_decoder psel_o (one-hot or 0 = hole)
    input  logic [2:0]        slot_cls [N_SLV], // apb_slot_port cls_o (0 = no rule violated)
    // own APB4 completer (behind its apb_slot_port)
    input  logic              psel,
    input  logic              penable,
    input  logic              pwrite,
    input  logic [7:2]        paddr,
    /* verilator lint_off UNUSEDSIGNAL */      // [31:2]: only the W1C bits are used
    input  logic [31:0]       pwdata,
    /* verilator lint_on UNUSEDSIGNAL */
    output logic [31:0]       prdata,
    output logic              pready,
    output logic              pslverr
);
    localparam logic [2:0] CLS_DECERR = 3'd3, CLS_DEV = 3'd5;

    // ---- what to capture, in the completing cycle ----
    wire err = m_psel & m_penable & m_pready & m_pslverr;

    logic [3:0] slot;
    logic [2:0] cls;
    always_comb begin
        slot = 4'hF;
        cls  = CLS_DECERR;
        for (int i = 0; i < N_SLV; i++)
            if (slot_sel[i]) begin
                slot = 4'(i);
                cls  = (slot_cls[i] != 3'd0) ? slot_cls[i] : CLS_DEV;
            end
    end

    // ---- registers ----
    logic        valid, overflow;
    logic [31:0] cap_addr;
    logic [19:0] cap_info;

    wire acc   = psel & penable;              // PREADY = 1
    wire w_sts = acc & pwrite & (paddr == 6'h00);

    always_ff @(posedge clk) begin
        if (rst) begin
            valid    <= 1'b0;
            overflow <= 1'b0;
            cap_addr <= '0;
            cap_info <= '0;
        end else begin
            if (w_sts && pwdata[1]) overflow <= 1'b0;
            if (w_sts && pwdata[0]) begin
                valid    <= 1'b0;
                cap_addr <= '0;
                cap_info <= '0;
            end
            if (err) begin
                if (valid) overflow <= 1'b1;
                else begin
                    valid    <= 1'b1;
                    cap_addr <= m_paddr;
                    cap_info <= {slot, m_pstrb, 1'b0, m_pprot, 1'b0, cls, 3'b000, m_pwrite};
                end
            end
        end
    end

    assign pready  = 1'b1;
    assign pslverr = 1'b0;                    // illegal accesses: apb_slot_port (K_ERRCAP)
    always_comb begin
        prdata = 32'h0;
        if (psel)
            case (paddr)
                6'h00:   prdata = {30'h0, overflow, valid};
                6'h01:   prdata = cap_addr;
                6'h02:   prdata = {12'h0, cap_info};
                default: prdata = 32'h0;
            endcase
    end
endmodule
