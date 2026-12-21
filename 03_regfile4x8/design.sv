module regfile_4x8 (
  input clk,
  input wr_en,
  input [1:0] wr_addr, rd_addr,
  input [7:0] din,
  output [7:0] dout);
  reg [7:0] mem [0:3];
  always @ (posedge clk) begin
    if (wr_en) 
      mem[wr_addr] <= din;
  end
  assign dout = mem[rd_addr];
endmodule
      
