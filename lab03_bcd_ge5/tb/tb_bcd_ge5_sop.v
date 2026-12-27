`timescale 1ns/1ps

module tb_bcd_ge5_sop;

    reg [3:0] digit;
    wire      y;
    reg expected;
    integer i;

    bcd_ge5_sop dut (
                     .digit(digit),
                     .y(y)
);
    initial begin

        for (i=0; i < 16; i = i + 1) begin
            digit = i;
            #10;
            $display("digit=%2d y=%b", digit, y);

            expected = (i >= 5) && (i <= 9);
            if (y !== expected) begin
            $display("ERROR: digit=%d", digit);
            $fatal(1, "Test failed");
            end
            
        end // for (i=0; i < 16; i = i + 1)

        $display("PASS: All 16 tests");
        
        $finish;
        
    end // initial begin
    
endmodule // tb_bcd_ge5_sop
