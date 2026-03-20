`timescale 1ns / 1ps


module CDC_design(
input wire clk_200,
input wire rst,
output reg data_slow
    );
wire clk_50;    
reg data_fast;

clock_divider c0(
.clk_200(clk_200),
.clk_50(clk_50),
.rst(rst)
);

// FAST DOMAIN (200 MHz)
reg [2:0] cnt;

always @(posedge clk_200 or negedge rst) begin
    if (!rst) begin
        cnt <= 3'd0;
        data_fast <= 1'b0;
    end else begin
        cnt <= cnt + 1'b1;
        if (cnt == 3'd3) begin   // toggle every 4 cycles
            data_fast <= ~data_fast;
            cnt <= 3'd0;
        end
    end
end


always @(posedge clk_50, negedge rst) begin 
if(!rst) 
data_slow <= 1'b0;
else 
data_slow <= data_fast;
end

endmodule
