module top (
    input wire [1:0] btn,
    output wire [5:0] led
);

    wire a;
    wire b;
    wire [5:0] result;
    assign a = ~btn[0];
    assign b = ~btn[1];

    logic_gates u_gates (
			 .a(a),
			 .b(b),
			 .y(result)
			 );
    assign led = ~result;

endmodule
