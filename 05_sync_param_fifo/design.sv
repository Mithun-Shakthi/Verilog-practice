module sync_pfifo #(
     parameter dw = 8,
  parameter depth = 4)(
  input clk, rst, wr_en, rd_en,
  input [dw-1:0] din,
  output full, empty,
  output reg [dw-1:0] dout);

  localparam addr_w = $clog2(depth);
  reg [dw-1:0] mem [0:depth-1];
  reg [addr_w-1:0] wr_ptr, rd_ptr;
  reg [addr_w:0] count;
  
  assign empty = (count == 0);
  assign full = ( count == depth);
  
  always @(posedge clk) begin
    if (rst) begin
      wr_ptr<= 0;
      rd_ptr<= 0;
      count <= 0;
      dout <= 0;
    end
    else if ((wr_en && !full) && !(rd_en && !empty)) begin
      mem[wr_ptr] <= din;
      wr_ptr <= wr_ptr +1;
      count <= count +1;
    end
    else if ((rd_en && !empty) && !(wr_en && !full)) begin
      dout<= mem[rd_ptr];
      rd_ptr <= rd_ptr +1;
      count <= count -1;
    end
    else if ((wr_en && !full) && (rd_en && !empty)) begin
       dout<= mem[rd_ptr];
      rd_ptr <= rd_ptr +1;
       mem[wr_ptr] <= din;
      wr_ptr <= wr_ptr +1;
    end
  end
endmodule
