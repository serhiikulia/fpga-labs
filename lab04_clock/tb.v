`timescale 1ns/1ps

module tb;

    reg clk = 0;
    wire led;

    top dut (
        .clk(clk),
        .led(led)
    );

    always #18.5185 clk = ~clk;

    initial begin
        $dumpfile("build/wave.vcd");
        $dumpvars(0, tb);

        repeat (100) @(negedge clk);

        dut.counter = 24'h7ffffe;

        repeat (10) @(negedge clk);

        $finish;
    end

endmodule
