`timescale 1ns / 1ps

module synchro_single_bit_tb;

parameter SCLK_PER = 6.4ns;
parameter DCLK_PER = 3.10303ns;


bit sclk, dclk, sb, db, rst_n;
initial begin
forever 
  #(SCLK_PER/2) sclk = ~sclk; 
end

initial begin
forever 
  #(DCLK_PER/2) dclk = ~dclk;
end

synchro_single_bit u0_synchro_single_bit(
  .src_clk(sclk),
  .dst_clk(dclk),
  .src_b(sb),
  .dst_b(db),
  .rst_n(rst_n)
  );

initial begin
  $dumpfile("dump.vcd"); $dumpvars;
  rst_n = 1'b0;
  #20ns; rst_n = 1'b1;
  for(int i = 0; i <= 99; i=i+1) begin
    sb = 1'b0;
    #($urandom_range(100, 1) * 1ns);
    sb = 1'b1;
    #($urandom_range(100, 1) * 1ns);
  end

  #(100ns);
  $finish;
end

endmodule 
