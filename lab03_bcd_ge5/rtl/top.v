
`timescale 1ns/1ps

module top #(
    parameter integer CLK_FREQ = 27_000_000
)(
    input  wire clk,
    output wire [5:0] led
);

    localparam integer WIDTH =
        (CLK_FREQ > 1) ? $clog2(CLK_FREQ) : 1;

    reg [WIDTH-1:0] counter = 0;
    reg [3:0] digit = 0;

    wire y_sop;
    wire y_strict;
    wire y_min;
    wire y_cmp;

    always @(posedge clk) begin
        if (counter == CLK_FREQ - 1) begin
            counter <= 0;
            digit <= digit + 4'd1;
        end else begin
            counter <= counter + 1'b1;
        end
    end
    
endmodule