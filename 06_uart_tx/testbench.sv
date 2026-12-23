`timescale 1ns/1ps

module tb_uart_tx_top;
  localparam clk_div = 8;
  reg clk =0;
  reg rst,tx_start;
  reg [7:0] din;
  wire tx, busy;
  
  uart_tx_top # (.clk_div(8)) dut( .clk(clk), .rst(rst), .tx_start(tx_start), .din(din),.tx(tx),.busy(busy));
  
  always #5 clk= ~clk;
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0,tb_uart_tx_top);
    
    rst=1;
    tx_start=0;
    din = 8'd21;
    repeat (2) @(posedge clk);
    #1;
    
    tx_start = 1;
    rst=0;
    repeat (60) @(posedge clk);
    #1;
    
    din= 8'd25;
    repeat (25) @(posedge clk);
    #1;
    
    
    tx_start = 0;
    repeat (95) @(posedge clk);
    #1;
    $finish;
  end
endmodule

/*baudtick counts just after rst goes to 0, so it does not wait for tx_start to go high, unlike tx [{waits for tx_start to go high, which then tell state to go to 2'd1 (1st posedge) and that processes tx = 0, busy = 1 (2nd posedge)}] */
// the tx has 2 posedge delay
// baud tick look like 2 posedge ahead of tx,
    
// How baud_tick drives tx:
// - On the posedge clk where baud_tick is 1 (its falling 1 -> 0 edge),
//   `if (baud_tick)` is satisfied, so state advances (and in DATA, the next bit
//   slides into shift_reg[0] via `shift_reg <= shift_reg >> 1`).
// - On the next posedge clk, `tx <= shift_reg[0]` copies that new bit onto tx.
// - Therefore, after `baud_tick == 1` is satisfied, it takes 1 more posedge clk
//   for tx to react.
