module bcd_ge5_sop (
input wire [3:0] digit,
output wire y
);
    wire a, b, c, d;
    assign {a, b, c, d} = digit;
    assign y = (~a & b & ~c & d) | (~a & b & c & ~d) | (~a & b & c & d) | (a & ~b & ~c & ~d) | (a & ~b & ~c & d);  
    endmodule
