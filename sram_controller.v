`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/04/2026 09:36:28 PM
// Design Name: 
// Module Name: sram_controller
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module sram_controller #(
    parameter ADDR_WIDTH = 10,
    parameter DATA_WIDTH = 32
)
(
   input wire clk,
   input wire rst,
   input wire we,
   input wire re,
   input wire [ADDR_WIDTH-1:0] addr,
   input wire [DATA_WIDTH-1:0] din,
   output reg [DATA_WIDTH-1:0] dout,
   output reg ready
   );
   localparam DEPTH = 1 << ADDR_WIDTH;
   reg [DATA_WIDTH-1:0] memory [0:DEPTH-1];
   always @(posedge clk)
   begin
      if (rst)
      begin
         dout <= 0;
         ready <= 0;
      end
      else
      begin
         ready <= 0;
         if  (we)
         begin
            memory[addr] <= din;
            ready <= 1;
         end
         else if (re)
         begin
            dout <= memory[addr];
            ready <= 1;
            end
      end
    end 
  
endmodule
