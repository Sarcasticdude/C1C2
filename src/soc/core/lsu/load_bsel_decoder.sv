// ====================================================================
// Load Byte Select Decoder
// ====================================================================
// This module decodes which bytes are needed for a load operation
// based on the load type (funct3) and address offset (addr[2:0])
//
// Output: bsel[7:0] - one-hot/multi-hot encoding of required bytes
//   - For LB:  1 byte  selected (1 bit set)
//   - For LH:  2 bytes selected (2 consecutive bits set)
//   - For LW:  4 bytes selected (4 consecutive bits set)
//   - For LD:  8 bytes selected (all bits set)
// ====================================================================

module load_bsel_decoder (
    input  logic [2:0]  addr,        // addr[2:0] - byte offset within 8-byte block
    input  logic [2:0]  funct3,      // load type (LB/LH/LW/LD + signed/unsigned)
    output logic [7:0]  bsel         // byte select mask
);

    // Extract load size from funct3[1:0]
    // 00 = byte, 01 = half, 10 = word, 11 = double
    logic [1:0] load_size;
    assign load_size = funct3[1:0];

    always_comb begin
        case (load_size)
            2'b00: begin // LB - 1 byte
                case (addr[2:0])
                    3'b000: bsel = 8'b00000001;
                    3'b001: bsel = 8'b00000010;
                    3'b010: bsel = 8'b00000100;
                    3'b011: bsel = 8'b00001000;
                    3'b100: bsel = 8'b00010000;
                    3'b101: bsel = 8'b00100000;
                    3'b110: bsel = 8'b01000000;
                    3'b111: bsel = 8'b10000000;
                endcase
            end

            2'b01: begin // LH - 2 bytes
                case (addr[2:1])
                    2'b00: bsel = 8'b00000011;
                    2'b01: bsel = 8'b00001100;
                    2'b10: bsel = 8'b00110000;
                    2'b11: bsel = 8'b11000000;
                endcase
            end

            2'b10: begin // LW - 4 bytes
                case (addr[2])
                    1'b0: bsel = 8'b00001111;
                    1'b1: bsel = 8'b11110000;
                endcase
            end

            2'b11: begin // LD - 8 bytes
                bsel = 8'b11111111;
            end
        endcase
    end

endmodule
