`timescale 1ns/1ps

module tb_sync_fifo;
  reg clk=0;
  reg rst;
  reg wr_en;
  reg rd_en;
  reg [7:0] din;
  wire full;
  wire empty;
  wire [7:0] dout;
  
  sync_fifo dut (.clk(clk), .rst (rst), .wr_en(wr_en), .rd_en(rd_en),.din(din), .full(full), .empty(empty), .dout(dout));
  
  always #5 clk= ~clk;
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_sync_fifo);
    rst=1;
    wr_en = 0;
    rd_en=0;
    din = 8'd20;
    #10;
    if ( dout === 8'd0) $display("pass, at (t=%0t)", $time);
    else $display("fail, expected 0, got %b, at (t=%0t)", dout, $time);
    
    rst = 0;
    wr_en = 1;
    #10;
    if ( dout === 8'd0) $display("pass, at (t=%0t)", $time);
    else $display("fail, expected 0, got %b, at (t=%0t)", dout, $time);
    
    rd_en = 1;
    #20;
    if ( dout === 8'd20) $display("pass, at (t=%0t)", $time);
    else $display("fail, expected 20, got %b, at (t=%0t)", dout, $time);
    
    din= 8'd40;
    wr_en = 0;
    #10;
    if ( dout === 8'd20) $display("pass, at (t=%0t)", $time);
    else $display("fail, expected 20, got %b, at (t=%0t)", dout, $time);
    
    rd_en = 0;
    wr_en = 1;
    #40;
    if ( dout === 8'd20) $display("pass, at (t=%0t)", $time);
    else $display("fail, expected 20, got %b, at (t=%0t)", dout, $time);
    
    wr_en = 0;
    rd_en= 1;
    #40;
    if ( dout === 8'd40) $display("pass, at (t=%0t)", $time);
    else $display("fail, expected 40, got %b, at (t=%0t)", dout, $time);
    
    $finish;
  end
endmodule

    
    
    
