module sync_fifo(
  input clk, 
  input rst,
  input wr_en, rd_en,
  input [7:0] din,
  output full, empty,
  output reg [7:0] dout);
  
  reg [7:0] mem [0:3];
  reg [1:0] wr_ptr, rd_ptr;
  reg [2:0] count;
  
  assign full = (count == 3'd4);
  assign empty = (count == 3'd0);
  
  always @ (posedge clk) begin
    if (rst) begin
      wr_ptr<=0;
      rd_ptr<=0;
      count<=0;
      dout<=0;
    end
    else if ((wr_en && !full) && !(rd_en && !empty)) begin
      mem[wr_ptr] <= din;
      wr_ptr <= wr_ptr +2'd1;
      count<= count +3'd1;
    end
    else if ((rd_en && !empty) && !(wr_en && !full)) begin
      dout <= mem[rd_ptr];
      rd_ptr <= rd_ptr +2'd1;
      count<= count -3'd1;
    end
    else if ( (wr_en && !full) &&  (rd_en && !empty)) begin
       mem[wr_ptr] <= din;
      wr_ptr <= wr_ptr +2'd1;
       dout <= mem[rd_ptr];
      rd_ptr <= rd_ptr +2'd1;
    end
  end
endmodule
