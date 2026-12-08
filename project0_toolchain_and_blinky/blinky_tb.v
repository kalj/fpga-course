`timescale 1ns / 1ps

module test;
      
   reg clk = 1;

   always #20 clk = ~clk;

   wire [7:0] led;
   wire       btn = 0;
   
   blinky b(led, btn, clk);

   initial begin
      $timeformat(-9, 2, " ns", 10);
      $monitor("At time %t, led=%0d", $time, led);

      #10000000000;
      
      $finish;
      
   end
   
endmodule

   
