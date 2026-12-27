`timescale 1ns/1ps

module tb_top;
    reg clk = 0;
    wire [5:0] led;
    integer i;
    reg expected;
    reg [4095:0] vcd_path;

    top #(.HALF_PERIOD(4)) dut (
        .clk(clk),
        .led(led)
    );

    always #5 clk = ~clk;

    initial begin
        if (!$value$plusargs("VCD=%s", vcd_path))
            vcd_path = "build/tb_top.vcd";
        $dumpfile(vcd_path);
        $dumpvars(0, tb_top);

        for (i = 1; i <= 16; i = i + 1) begin
            @(posedge clk);
            #1;
            expected = !((i / 4) % 2);
            if (led !== {5'b11111, expected})
                $fatal(1, "FAIL cycle %0d: led=%b expected LED0=%b", i, led, expected);
        end
        $display("PASS: Blink verified for 16 cycles");
        $finish;
    end
endmodule
