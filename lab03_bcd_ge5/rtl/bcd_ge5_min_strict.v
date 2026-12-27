module bcd_ge5_min_strict (
input wire [3:0] digit,
output wire y
);
    wire a, b, c, d;
    assign {a, b, c, d} = digit;
    assign y = (~a & b & (c | d)) | (a & ~b & ~c);
    endmodule
