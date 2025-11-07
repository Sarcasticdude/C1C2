module store_unit (
    input logic clk, 
    input logic reset_n,
    input logic [63:0] store_data,
    input logic [7:0]  store_mask,
    input logic [63:0] store_address,

    input logic commit, 

    output logic store_ready, 
    output logic [63:0] mem_address,
    output logic [63:0] mem_data,
    output logic [7:0]  mem_mask
);



endmodule 