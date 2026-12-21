`timescale 1ns/1ps

module tb_regfile_4x8;
  reg clk=0;
  reg wr_en;
  reg [1:0] wr_addr, rd_addr;
  reg [7:0] din;
  wire [7:0] dout;
  
  regfile_4x8 dut (.clk(clk), .wr_en(wr_en), .wr_addr(wr_addr), .rd_addr(rd_addr), .din(din), .dout(dout));
  
  always #5 clk= ~clk;
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_regfile_4x8);
    wr_en = 1;
    wr_addr = 2'd2;
    rd_addr = 2'd2;
    din = 8'd30;
    #20;
    if ( dout === 8'd30) $display("pass : at (t=%0t)", $time);
    else $display (" fail: expected 30 but got %b at (t=%0t)", dout, $time);
    
    din=8'd20;
    wr_addr = 2'd1;
    #10;
    if ( dout === 8'd30) $display("pass : at (t=%0t)", $time);
    else $display (" fail: expected 30 but got %b at (t=%0t)", dout, $time);
    
    wr_en = 0;
    rd_addr = 2'b1;
    #20;
    if ( dout === 8'd20) $display("pass : at (t=%0t)", $time);
    else $display (" fail: expected 20 but got %b at (t=%0t)", dout, $time);
    
    rd_addr= 2'd3;
    din= 8'd10;
    #16;
    if ( dout === 8'bxxxxxxxx) $display("pass : at (t=%0t)", $time);
    else $display (" fail: expected xx but got %b at (t=%0t)", dout, $time);
    
    wr_en = 1;
    rd_addr = 2'd1;
    #10;
    if ( dout === 8'd10) $display("pass : at (t=%0t)", $time);
    else $display (" fail: expected 10 but got %b at (t=%0t)", dout, $time);
    #10;
  
    $finish;
  end
endmodule
