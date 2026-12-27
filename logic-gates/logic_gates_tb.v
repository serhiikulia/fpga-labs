
`timescale 1ns/1ps

module logic_gates_tb;

    reg a;
    reg b;

    wire [5:0] y;

    logic_gates dut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        $dumpfile("build/logic_gates.vcd");
        $dumpvars(0, logic_gates_tb);

        $monitor(
            "A=%b B=%b AND=%b OR=%b XOR=%b NAND=%b NOR=%b XNOR=%b",
            a, b, y[0], y[1], y[2],
            y[3], y[4], y[5]
        );

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $finish;
    end

endmodule
