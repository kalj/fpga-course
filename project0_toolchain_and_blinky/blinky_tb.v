`timescale 1ns/1ps

module test;

    reg clk = 0;

    // 25 MHz -> 1e9/25e6 ns = 40 ns period
    localparam real CLK_PERIOD = 40.0;

    always #(CLK_PERIOD/2) clk = ~clk; // toggle twice per period, with phase offset 20 ns / 180°

    parameter DIVISOR = 23;

    wire [7:0] led;
    reg       btn = 0;

    blinky #(.DIVISOR(DIVISOR)) b (.led(led), .btn_f1(btn), .clk_25mhz(clk));

    localparam count1=20;
    localparam count2=33;

    integer nerrors=0;

    initial begin

        $dumpfile("tst.vcd");
        $dumpvars(0);

        #(CLK_PERIOD*DIVISOR*count1);

        if( led !== count1) begin
            $error("expected %0d was %0d", count1, led);
            nerrors ++;
        end


        btn = 1; // reset for 2 clock edges
        #(2*CLK_PERIOD);

        // expect 0 after reset
        if (led !== 0) begin
            $error("expected 0 was %0d", led);
            nerrors ++;
        end

        btn = 0;
        #(CLK_PERIOD*DIVISOR*count2);

        if( led !== count2) begin
            $error("expected %0d was %0d", count2, led);
            nerrors ++;
        end

        if( nerrors == 0) $display("PASS");
        else $fatal(1, "FAIL (%0d errors)", nerrors);

        $finish;

    end

endmodule
