module core_logger (
  input  logic        clk,
  input  logic        rst_n,
  input  logic        write_wb,
  input  logic        valid_wb,
  input  logic [63:0] reg_wdata_wb
);

  integer fh;

  // 1) Open file once at start
  initial begin
    fh = $fopen("core_log.hex", "w");
    if (fh == 0) begin
      $fatal(1, "Cannot open core_log.hex for writing");
    end
  end

  // 2) On every write-back, dump the data in 8-digit hex
  always @(posedge clk) begin
    if (!rst_n) begin
      // nothing
    end else if (write_wb && valid_wb) begin
      // %08h prints exactly 8 hex digits with leading zeros
      $fdisplay(fh, "%08h", reg_wdata_wb);
    end
  end

  // 3) Close file at end of simulation (optional)
  final begin
       $fclose(fh);
  end

endmodule
