module shift (
  input clk,
  input d,
  input rst,
  output  [3:0] out);
  reg [3:0] q;
  always @ ( posedge clk) begin
    if (rst)
      q<= 4'd0;
    else 
      q<= {q[2:0] , d};
  end
  assign out = q;
endmodule
