`timescale 1ns / 1ps


module clock_divider(
input wire clk_200,
input wire rst,
output reg clk_50
 );
 
reg [1:0] cnt;
always @(posedge clk_200, negedge rst) begin 
if(!rst) begin 
clk_50 <= 1'b0;
cnt <= 1'b0;
end 
else if (cnt == 1'b11) begin 
clk_50 <= ~clk_50;
cnt <= 1'b0; end
else begin 
clk_50 <= 1'b0;
cnt <= cnt + 1'b1;
end 
end 
endmodule
