  `timescale 1ns/1ps

  module tb_bcd_ge5;
reg [4095:0] vcd_path;
    
    reg [3:0] digit;
    wire      y_sop;
    wire      y_strict;
    wire      y_min;
    wire      y_cmp;

    reg       expected_strict;
    reg       expected_min;

    integer   i;

    bcd_ge5_sop dut_sop (
                     .digit(digit),
                     .y(y_sop)
                     );

    bcd_ge5_min_strict dut_strict (
                                   .digit(digit),
                                   .y(y_strict)
);

    bcd_ge5_min dut_min (
                         .digit(digit),
                         .y(y_min)
);
    bcd_ge5_cmp dut_cmp (
                         .digit(digit),
                         .y(y_cmp)
);
    
    
    initial begin

    $display("DEC SOP STRICT MIN CMP");

        if (!$value$plusargs("VCD=%s", vcd_path))
    vcd_path = "build/tb_bcd_ge5.vcd";
$dumpfile(vcd_path);
$dumpvars(0, tb_bcd_ge5);
        
    for (i = 0; i < 16; i = i + 1) begin

        digit = i;

        expected_strict = (i >= 5) && (i <= 9);
        expected_min = (i >= 5);

        #10;

        $display("%2d   %b     %b    %b   %b",
                 digit, y_sop, y_strict, y_min, y_cmp);

        if (y_sop !== expected_strict)
            $fatal(1, "SOP failed: digit=%d", digit);

        if (y_strict !== expected_strict)
            $fatal(1, "STRICT failed: digit=%d", digit);

        if (y_min !== expected_min)
            $fatal(1, "MIN failed: digit=%d", digit);

        if (y_cmp !== expected_min)
            $fatal(1, "CMP failed: digit=%d", digit);

    end // for (i = 0; i < 16; i = i + 1)

    $display("PASS: All 64 checks");
    $finish;
    end // initial begin
    
endmodule // tb_bcd_gen5
