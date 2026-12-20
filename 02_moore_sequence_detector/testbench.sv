`timescale 1ns/1ps

module tb_seq_fsm;
  reg clk=0;
  reg rst;
  reg in;
  wire out;
  integer e=0;
  
  seq_fsm dut ( .clk(clk), .rst(rst), .in(in), .out (out));
  
  always #5 clk= ~clk;
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_seq_fsm);
    rst=1;
    in=0;
    #8;
    rst=0;
    #5;
   
    in <= 1;
    @(posedge clk);
     #1;
    if (out==0) $display ("pass : at (t=%0t)", $time);
    else begin
      $display ("fail: expected 0, got %b at (t=%0t)", out, $time);
      e=e+1;
    end
    
    
    in<=0;
    @(posedge clk);
      #1;
       if (out==0) $display ("pass : at (t=%0t)", $time);
    else begin
      $display ("fail: expected 0, got %b at (t=%0t)", out, $time);
      e=e+1;
    end
    
    
    in<=1;
    @(posedge clk);
      #1;
    if (out==1) $display ("pass : at (t=%0t)", $time);
    else begin
      $display ("fail: expected 1, got %b at (t=%0t)", out, $time);
      e=e+1;
    end
    
    
    in<=0;
    @(posedge clk);
      #1;
    if (out==0) $display ("pass : at (t=%0t)", $time);
    else begin
      $display ("fail: expected 0, got %b at (t=%0t)", out, $time);
      e=e+1;
    end
    
      if (e==0) $display("test pass");
      else $display ("test fail at (t=%0t) with %0d errors", $time, e);
    
    $finish;
  end
endmodule
