//--------------------------------------------------------------------------------
// Module: led_blink
// Description: Blinks external LED on Pin 71 every 0.5 seconds (27MHz clock)
//--------------------------------------------------------------------------------

module led_blink (
    input wire clk,      // 27MHz clock -> Pin 77
    output reg led       // LED -> Pin 71
);

    parameter CLK_FREQ = 27_000_000;
    localparam COUNTER_MAX = CLK_FREQ / 2;      // 0.5 seconds
    localparam COUNTER_WIDTH = $clog2(COUNTER_MAX);

    reg [COUNTER_WIDTH-1:0] counter = 0;        // initial value 0

    always @(posedge clk) begin
        if (counter == COUNTER_MAX - 1) begin
            counter <= 0;
            led <= ~led;                        // reverse LED
        end else begin
            counter <= counter + 1'b1;
        end
    end

endmodule