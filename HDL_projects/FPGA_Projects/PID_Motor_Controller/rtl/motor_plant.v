// ============================================================================
// Simulated Motor Plant (TUNED)
// Max speed: 5000 (visible on 7-seg)
// Smooth first-order response
// ============================================================================
module motor_plant(
    input  wire        clk,
    input  wire        reset,
    input  wire [15:0] pid_out,        // PID output 0..65535
    output reg [15:0]  plant_speed     // feedback to PID
);

    parameter integer PLANT_MAX_SPEED = 5000; // motor max speed
    parameter integer ALPHA = 16'd400;        // acceleration factor

    reg signed [31:0] speed_q16 = 0;
    reg signed [47:0] target_q16 = 0;

    always @(posedge clk) begin
        if (reset) begin
            speed_q16   <= 0;
            plant_speed <= 0;

        end else begin
            // Convert PID output to target speed
            target_q16 <= ((pid_out * PLANT_MAX_SPEED) << 16) / 16'd65535;

            // First-order motor response
            speed_q16 <= speed_q16 +
                        ((ALPHA * (target_q16 - speed_q16)) >>> 16);

            // Clip output
            if (speed_q16 < 0)
                plant_speed <= 0;
            else if (speed_q16 > (PLANT_MAX_SPEED << 16))
                plant_speed <= PLANT_MAX_SPEED;
            else
                plant_speed <= speed_q16[31:16];
        end
    end
endmodule
