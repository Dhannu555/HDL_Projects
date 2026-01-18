// pwm_generator.v
`timescale 1ns/1ps

module pwm_generator #(
    parameter CNT_WIDTH = 16
)(
    input  wire               clk,
    input  wire               reset,
    input  wire [15:0]        pid_output,   // 0..65535 duty fraction of full-scale
    output reg                pwm_motor
);
    reg [CNT_WIDTH-1:0] counter;
    wire [CNT_WIDTH-1:0] duty;

    // Map 16-bit pid_output to the counter width.
    // For CNT_WIDTH==16 this is direct mapping.
    assign duty = (CNT_WIDTH == 16) ? pid_output :
                  (pid_output >> (16 - CNT_WIDTH));

    always @(posedge clk) begin
        if (reset) begin
            counter <= {CNT_WIDTH{1'b0}};
            pwm_motor <= 1'b0;
        end else begin
            counter <= counter + 1'b1;    // natural wrap-around
            pwm_motor <= (counter < duty) ? 1'b1 : 1'b0;
        end
    end
endmodule
