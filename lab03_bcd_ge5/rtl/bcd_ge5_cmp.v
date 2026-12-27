module bcd_ge5_cmp (
                    input wire [3:0] digit,
                    output wire y
);
    assign y = (digit >= 4'd5);
    
endmodule // bcd_ge5_cmp
