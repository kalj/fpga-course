`default_nettype none

module blinky(output  [7:0] led,
              input  btn_f1,
              input clk_25mhz);

   reg[32:0] counter = 0;
   
   always @(posedge clk_25mhz or posedge btn_f1)
      if(btn_f1)
        counter <= 0;
      else 
        counter <= counter +1;
   
   assign led = counter[31:24]; // 

endmodule // blinky

