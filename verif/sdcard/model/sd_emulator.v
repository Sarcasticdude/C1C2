/* Machine-generated using Migen */
module sd_emulator(
	input pads_clk,
	input pads_cmd_i,
	output pads_cmd_o,
	output pads_cmd_t,
	input [3:0] pads_dat_i,
	output [3:0] pads_dat_o,
	output [3:0] pads_dat_t,
	input sys_clk,
	input sys_rst
);

wire sd_ll_clk;
wire [6:0] __main___internal_rd_port_adr;
wire [31:0] __main___internal_rd_port_dat_r;
wire [6:0] __main___internal_wr_port_adr;
wire [31:0] __main___internal_wr_port_dat_r;
wire __main___internal_wr_port_we;
wire [31:0] __main___internal_wr_port_dat_w;
wire [3:0] __main___card_state;
wire __main___mode_4bit;
wire __main___mode_spi;
wire __main___mode_crc_disable;
wire __main___spi_sel;
wire [47:0] __main___cmd_in;
wire [5:0] __main___cmd_in_last;
wire __main___cmd_in_crc_good;
wire __main___cmd_in_act;
wire __main___data_in_act;
wire __main___data_in_busy;
wire __main___data_in_another;
wire __main___data_in_stop;
wire __main___data_in_done;
wire __main___data_in_crc_good;
wire [135:0] __main___resp_out;
wire [3:0] __main___resp_type;
wire __main___resp_busy;
wire __main___resp_act;
wire __main___resp_done;
wire [511:0] __main___data_out_reg;
wire __main___data_out_src;
wire [9:0] __main___data_out_len;
wire __main___data_out_busy;
wire __main___data_out_act;
wire __main___data_out_stop;
wire __main___data_out_done;
wire __main___info_card_desel;
wire __main___err_unhandled_cmd;
wire __main___err_cmd_crc;
wire __main___host_hc_support;
wire [5:0] __main___cmd_in_cmd;
wire [31:0] __main___card_status;
wire [10:0] __main___phy_idc;
wire [10:0] __main___phy_odc;
wire [6:0] __main___phy_istate;
wire [6:0] __main___phy_ostate;
wire [7:0] __main___phy_spi_cnt;
wire [6:0] __main___link_state;
wire [15:0] __main___link_ddc;
wire [15:0] __main___link_dc;
wire __main___block_read_act;
wire [31:0] __main___block_read_addr;
wire [31:0] __main___block_read_byteaddr;
wire [31:0] __main___block_read_num;
wire __main___block_read_stop;
wire __main___block_write_act;
wire [31:0] __main___block_write_addr;
wire [31:0] __main___block_write_byteaddr;
wire [31:0] __main___block_write_num;
wire [22:0] __main___block_preerase_num;
wire [31:0] __main___block_erase_start;
wire [31:0] __main___block_erase_end;
wire __main___block_read_go;
wire __main___block_write_done;

// synthesis translate_off
reg dummy_s;
initial dummy_s <= 1'd0;
// synthesis translate_on

assign sd_ll_clk = pads_clk;
assign __main___block_read_go = __main___block_read_act;
assign __main___block_write_done = __main___block_write_act;

reg [31:0] buffer[0:127];
reg [6:0] memadr;
reg [6:0] memadr_1;
always @(posedge sd_ll_clk) begin : mem_write_block
	memadr <= __main___internal_rd_port_adr;
end

always @(posedge sd_ll_clk) begin : mem_write_block_1
	if (__main___internal_wr_port_we)
		buffer[__main___internal_wr_port_adr] <= __main___internal_wr_port_dat_w;
	memadr_1 <= __main___internal_wr_port_adr;
end

assign __main___internal_rd_port_dat_r = buffer[memadr];
assign __main___internal_wr_port_dat_r = buffer[memadr_1];

initial begin
	begin : buffer_init integer k; for (k = 0; k < 128; k = k + 1) buffer[k] = k; end
end

sd_phy sd_phy(
	.bram_rd_sd_q(__main___internal_rd_port_dat_r),
	.bram_wr_sd_q(__main___internal_wr_port_dat_r),
	.card_state(__main___card_state),
	.clk_50(sys_clk),
	.data_in_act(__main___data_in_act),
	.data_in_another(__main___data_in_another),
	.data_in_stop(__main___data_in_stop),
	.data_out_act(__main___data_out_act),
	.data_out_len(__main___data_out_len),
	.data_out_reg(__main___data_out_reg),
	.data_out_src(__main___data_out_src),
	.data_out_stop(__main___data_out_stop),
	.mode_4bit(__main___mode_4bit),
	.mode_crc_disable(__main___mode_crc_disable),
	.mode_spi(__main___mode_spi),
	.reset_n((~sys_rst)),
	.resp_act(__main___resp_act),
	.resp_busy(__main___resp_busy),
	.resp_out(__main___resp_out),
	.resp_type(__main___resp_type),
	.sd_clk(sd_ll_clk),
	.sd_cmd_i(pads_cmd_i),
	.sd_dat_i(pads_dat_i),
	.bram_rd_sd_addr(__main___internal_rd_port_adr),
	.bram_wr_sd_addr(__main___internal_wr_port_adr),
	.bram_wr_sd_data(__main___internal_wr_port_dat_w),
	.bram_wr_sd_wren(__main___internal_wr_port_we),
	.cmd_in(__main___cmd_in),
	.cmd_in_act(__main___cmd_in_act),
	.cmd_in_crc_good(__main___cmd_in_crc_good),
	.data_in_busy(__main___data_in_busy),
	.data_in_crc_good(__main___data_in_crc_good),
	.data_in_done(__main___data_in_done),
	.data_out_busy(__main___data_out_busy),
	.data_out_done(__main___data_out_done),
	.idc(__main___phy_idc),
	.istate(__main___phy_istate),
	.odc(__main___phy_odc),
	.ostate(__main___phy_ostate),
	.resp_done(__main___resp_done),
	.sd_cmd_o(pads_cmd_o),
	.sd_cmd_t(pads_cmd_t),
	.sd_dat_o(pads_dat_o),
	.sd_dat_t(pads_dat_t),
	.spi_cnt(__main___phy_spi_cnt),
	.spi_sel(__main___spi_sel)
);

sd_link sd_link(
	.block_read_go(__main___block_read_go),
	.block_write_done(__main___block_write_done),
	.clk_50(sys_clk),
	.opt_enable_hs(1'd1),
	.phy_cmd_in(__main___cmd_in),
	.phy_cmd_in_act(__main___cmd_in_act),
	.phy_cmd_in_crc_good(__main___cmd_in_crc_good),
	.phy_data_in_busy(__main___data_in_busy),
	.phy_data_in_crc_good(__main___data_in_crc_good),
	.phy_data_in_done(__main___data_in_done),
	.phy_data_out_busy(__main___data_out_busy),
	.phy_data_out_done(__main___data_out_done),
	.phy_resp_done(__main___resp_done),
	.phy_spi_sel(__main___spi_sel),
	.reset_n((~sys_rst)),
	.block_erase_end(__main___block_erase_end),
	.block_erase_start(__main___block_erase_start),
	.block_preerase_num(__main___block_preerase_num),
	.block_read_act(__main___block_read_act),
	.block_read_addr(__main___block_read_addr),
	.block_read_byteaddr(__main___block_read_byteaddr),
	.block_read_num(__main___block_read_num),
	.block_read_stop(__main___block_read_stop),
	.block_write_act(__main___block_write_act),
	.block_write_addr(__main___block_write_addr),
	.block_write_byteaddr(__main___block_write_byteaddr),
	.block_write_num(__main___block_write_num),
	.card_status(__main___card_status),
	.cmd_in_cmd(__main___cmd_in_cmd),
	.cmd_in_last(__main___cmd_in_last),
	.dc(__main___link_dc),
	.ddc(__main___link_ddc),
	.err_cmd_crc(__main___err_cmd_crc),
	.err_unhandled_cmd(__main___err_unhandled_cmd),
	.host_hc_support(__main___host_hc_support),
	.info_card_desel(__main___info_card_desel),
	.link_card_state(__main___card_state),
	.phy_data_in_act(__main___data_in_act),
	.phy_data_in_another(__main___data_in_another),
	.phy_data_in_stop(__main___data_in_stop),
	.phy_data_out_act(__main___data_out_act),
	.phy_data_out_len(__main___data_out_len),
	.phy_data_out_reg(__main___data_out_reg),
	.phy_data_out_src(__main___data_out_src),
	.phy_data_out_stop(__main___data_out_stop),
	.phy_mode_4bit(__main___mode_4bit),
	.phy_mode_crc_disable(__main___mode_crc_disable),
	.phy_mode_spi(__main___mode_spi),
	.phy_resp_act(__main___resp_act),
	.phy_resp_busy(__main___resp_busy),
	.phy_resp_out(__main___resp_out),
	.phy_resp_type(__main___resp_type),
	.state(__main___link_state)
);

endmodule
