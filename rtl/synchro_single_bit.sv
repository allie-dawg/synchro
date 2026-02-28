// Copyright (c) 2026 Author. All Rights Reserved.
module synchro_single_bit(
  input logic src_clk,
  input logic dst_clk,
  input logic src_b,
  output logic dst_b,
  input logic rst_n
  );

  logic inbetween_cdc_b;
  always_ff @(posedge src_clk)begin
    if (!rst_n) begin
      inbetween_cdc_b <= 1'b0;
    end else begin
      inbetween_cdc_b <= src_b;
    end
  end 

  logic dst_b_rg;
  always_ff@(posedge dst_clk) begin
    if(!rst_n) begin
      dst_b <= 1'b0;
      dst_b_rg <= 1'b0;
    end else begin
      dst_b_rg <=inbetween_cdc_b;
      dst_b <= dst_b_rg;
    end
  end

  endmodule
