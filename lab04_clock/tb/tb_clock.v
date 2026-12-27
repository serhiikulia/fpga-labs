`timescale 1ns / 1ps

module tb_clock;

    reg clk = 0;
    always begin
        #5;
        clk = ~clk;
    end

    always @(posedge clk) begin
        $display("Time %0d ns, posedge", $time);
    end

    always @(negedge clk) begin
        $display("Time %0d ns, negedge", $time);
    end

    initial begin
        #102;
        $finish;
    end

endmodule
