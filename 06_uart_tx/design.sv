`timescale 1ns/1ps
module baud_gen #(
  parameter clk_div = 4)(
  input clk , rst,
  output reg baud_tick);
  
  localparam w = $clog2(clk_div);
  reg [w-1:0] cnt;
  
  always @(posedge clk) begin
    if(rst) begin
      cnt<=0;
       baud_tick <= 0;
    end
    else if( cnt == clk_div-1)begin
      cnt<= 0;
      baud_tick <= 1;
    end
    else begin
      cnt<= cnt +1;
      baud_tick <= 0;
    end
  end
endmodule



module uart_tx_core (
  input clk, rst, baud_tick, tx_start,
  input [7:0] din,
  output reg tx, busy);
  
  reg [1:0] state, next_state;
  reg [7:0] shift_reg;
  reg [2:0] bit_idx;
  
  always @(posedge clk) begin
    if (rst) begin
      busy <= 0;
      tx<= 1;
      state <= 2'b00;
      shift_reg <= 8'd0;
      bit_idx <= 3'd0;
    end
    else begin
      case(state)
      2'd0: begin 
        tx<=1; 
        busy<=0; 
        if(tx_start ==1) begin
        	shift_reg<= din;
       		bit_idx <=3'd0;
        	state <= 2'd1;
      	end
      end
        
      2'd1: begin 
        tx<=0;
        busy<=1; 
        if(baud_tick ==1) 
          state <= 2'd2; 
      end
        
      2'd2: begin
        tx <= shift_reg[0];
        busy<= 1; 
        if(baud_tick ==1) begin
          shift_reg <= shift_reg >>8'd1; 
          if(bit_idx == 3'd7)
            state<=2'd3;
          else  
            bit_idx<= bit_idx + 3'd1; 
        end
      end
        
        2'd3:begin
          tx<=1; 
          busy<=1 ; 
          if(baud_tick==1) 
            state<= 2'd0; 
        end
    endcase
    end
  end
endmodule


module uart_tx_top #(
  parameter clk_div=4)(
  input clk, rst, tx_start,
  input [7:0] din,
  output tx, busy);
  
  wire baud_tick;
  
  baud_gen #(.clk_div(clk_div)) inst1  (.clk(clk),.rst(rst),.baud_tick(baud_tick));
  uart_tx_core inst2 (.clk(clk), .rst(rst),.baud_tick(baud_tick), .tx_start(tx_start), .din(din), .tx(tx), .busy(busy));
  
  
endmodule
      
      
      
  
    
  
