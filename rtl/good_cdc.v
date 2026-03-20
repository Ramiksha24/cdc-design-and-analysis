`timescale 1ns / 1ps
module cdc_good (
    input  wire clk_200,
    input  wire rst,
    output reg  data_slow
);

    wire clk_50;
    reg  data_fast;

    // divider
    clock_divider u_div (
        .clk_200(clk_200),
        .rst   (rst),
        .clk_50  (clk_50)
    );

    // FAST DOMAIN (same as before)
    reg [2:0] cnt;
    always @(posedge clk_200 or negedge rst) begin
        if (!rst) begin
            cnt       <= 3'd0;
            data_fast <= 1'b0;
        end else begin
            cnt <= cnt + 1'b1;
            if (cnt == 3'd3) begin
                data_fast <= ~data_fast;
                cnt <= 3'd0;
            end
        end
    end

    // -----------------------------
    // CDC FIX: 2-FF synchronizer
    // -----------------------------
    reg sync_ff1, sync_ff2;

    always @(posedge clk_50 or negedge rst) begin
        if (!rst) begin
            sync_ff1  <= 1'b0;
            sync_ff2  <= 1'b0;
            data_slow <= 1'b0;
        end else begin
            sync_ff1  <= data_fast;   // may metastabilize
            sync_ff2  <= sync_ff1;    // safe
            data_slow <= sync_ff2;
        end
    end

endmodule
