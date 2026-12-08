`default_nettype none

module blinky #(parameter DIVISOR = 12500000) (
    output wire [7:0] led,
    input wire btn_f1,
    input wire clk_25mhz
);

    reg [($clog2(DIVISOR)-1):0] div_counter = 0;
    reg [7:0]                   out_counter = 0;

    always @(posedge clk_25mhz)
        if(btn_f1) begin
            div_counter <= 0;
            out_counter <= 0;
        end
        else if(div_counter == (DIVISOR-1)) begin
            div_counter <= 0;
            out_counter <= out_counter + 1;
        end
        else
            div_counter <= div_counter +1;

    assign led = out_counter;

endmodule // blinky
