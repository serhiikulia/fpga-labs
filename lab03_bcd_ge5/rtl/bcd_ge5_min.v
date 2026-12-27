module bcd_ge5_min (
input wire [3:0] digit,
output wire y
);
    wire a, b, c, d;
    assign {a, b, c, d} = digit;
    assign y = a | (b & d) | (b & c) ;
    endmodule
