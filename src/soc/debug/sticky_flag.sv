// Set-only latch: `flag` goes 1 on the first cycle `ev` is high, holds until
// `clr`. Used by the BSCAN_LED_DEBUG sticky-LED probe to turn a fleeting
// internal pulse into a steady on-board LED. Throwaway debug aid.
`default_nettype none
module sticky_flag (
    input  wire clk,
    input  wire clr,    // active-high clear / re-arm
    input  wire ev,
    output reg  flag
);
    always @(posedge clk) begin
        if (clr)     flag <= 1'b0;
        else if (ev) flag <= 1'b1;
    end
endmodule
`default_nettype wire
