`timescale 1ns/1ps

module tb_shift;
  reg clk =0;
  reg d;
  reg rst;
  wire [3:0] out;
  
  shift dut ( .clk(clk), .d(d), .rst (rst), .out(out));
  
  always #5 clk= ~clk;
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_shift);
    d=0;
    rst=1;
    #10;
    d=1;
    #10;
    rst=0;
    #20;
    d=0;
    #20
    rst=1;
    #30;
    $finish;
  end
endmodule
