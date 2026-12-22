`timescale 1ns/1ps

module tb_sync_pfifo;
  localparam dw =16;
  localparam depth = 8;
  
  reg clk=0;
  reg rst;
  reg wr_en;
  reg rd_en;
  reg [dw-1:0] din;
  wire full, empty;
  wire [dw-1:0] dout;
  
  sync_pfifo #(.dw(dw), .depth(depth))    dut (.clk(clk), .rst(rst), .wr_en(wr_en), .rd_en(rd_en), .din(din), .full(full), .empty(empty),.dout(dout));
  
  always #5 clk= ~clk;
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_sync_pfifo);
    
    rst=1;
    wr_en=0;
    rd_en=0;
    din = 30;
    repeat (2) @(posedge clk);
    #1;
    
    rst =0;
    repeat (2) @(posedge clk);
    #1;
    
    wr_en = 1;
    rd_en = 1;
    repeat (2) @(posedge clk);
    #1;
    
    rd_en = 0;
    repeat (7) @(posedge clk);
    #1;
    
    wr_en = 0;
    rd_en = 1;
    din = 15;
    repeat (2) @(posedge clk);
    #1;
    
    wr_en = 1;
    repeat (2) @(posedge clk);
    #61;
    
    $finish;
  end
endmodule
