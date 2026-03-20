`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.02.2026 14:54:09
// Design Name: 
// Module Name: simulation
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


module simulation;
reg clk_200;
reg rst;
wire data_slow;

 cdc_good dut(.clk_200(clk_200), .rst(rst), .data_slow(data_slow));
 initial begin
        clk_200 = 1'b0;
        forever #2.5 clk_200 = ~clk_200;
    end

initial begin 
rst = 1'b0;
#100 
rst = 1'b1;
end

initial begin 
#1000 
$finish;
end

endmodule
