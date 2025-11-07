module store_buffer (
    input logic clk, 
    input logic reset_n, 
    input logic write_enable,
    input logic [63:0] data_in,
    
    output logic [63:0] data_out,
    output logic valid_out
);
