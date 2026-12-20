`timescale 1ns/1ps

module seq_fsm(
  input clk,
  input rst,
  input in,
  output out);
  
  parameter s0=2'd0, s1= 2'd1, s2 = 2'd2, s3= 2'd3;
  reg [1:0] state, next;
  
  always @ (posedge clk) begin
    if(rst)
      state <= s0;
    else state <= next;
  end
  
  always @ (*) begin
    case (state)
      s0: next = in?s1:s0;
      s1: next = in?s1:s2;
      s2: next = in?s3:s0;
      s3: next = in?s1:s2;
      default : next = s0;
    endcase
  end
  
  assign out = (state == s3);
endmodule
