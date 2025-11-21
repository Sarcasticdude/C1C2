module bsel_decoder (
    input logic [2:0] funct3_i,
    input logic [2:0] addr_i,
    output logic [7:0] bsel_o
);


    always_comb begin
        case (funct3_i)
            3'b000: begin // LB or SB
                case (addr_i[2:0])
                    3'b000: bsel_o = 8'b0000_0001;
                    3'b001: bsel_o = 8'b0000_0010;
                    3'b010: bsel_o = 8'b0000_0100;
                    3'b011: bsel_o = 8'b0000_1000;
                    3'b100: bsel_o = 8'b0001_0000;
                    3'b101: bsel_o = 8'b0010_0000;
                    3'b110: bsel_o = 8'b0100_0000;
                    3'b111: bsel_o = 8'b1000_0000;
                    default: bsel_o = 8'b0000_0000;
                endcase
            end
            3'b001: begin // LH or SH
                case (addr_i[2:0])
                    3'b000: bsel_o = 8'b0000_0011;
                    3'b010: bsel_o = 8'b0000_1100;
                    3'b100: bsel_o = 8'b0011_0000;
                    3'b110: bsel_o = 8'b1100_0000;
                    default: bsel_o = 8'b0000_0000; // unaligned
                endcase
            end
            3'b010: begin // LW or SW
                case (addr_i[2:0])
                    3'b000: bsel_o = 8'b0000_1111;
                    3'b100: bsel_o = 8'b1111_0000;
                    default: bsel_o = 8'b0000_0000; // unaligned
                endcase
            end
            3'b011: begin // LD or SD
                bsel_o = 8'b1111_1111;
            end
            default: bsel_o = 8'b0000_0000; // unsupported
        endcase
    end

endmodule 