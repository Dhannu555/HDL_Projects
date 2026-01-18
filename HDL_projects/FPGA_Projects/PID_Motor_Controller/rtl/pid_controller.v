// ============================================================================
// Tuned PID Controller (Q8 fixed-point arithmetic)

// Kp = 80, Ki = 2, Kd = 20
// Works smoothly with simulated motor plant (max speed ~5000)
// ============================================================================
module pid_controller(
    input  wire        clk,
    input  wire        reset,
    input  wire [15:0] set_speed,
    input  wire [15:0] speed_feedback,
    output reg [15:0]  pid_output
);

    reg  signed [31:0] error, integral, derivative, prev_error;
    reg  signed [63:0] pid_accum, pid_scaled;

    // Tuned PID gains (Q8)
    parameter signed [31:0] Kp = 32'd80;
    parameter signed [31:0] Ki = 32'd2;
    parameter signed [31:0] Kd = 32'd20;

    // Anti-windup limits
    parameter signed [31:0] INTEGRAL_MAX = 32'sd2000000;
    parameter signed [31:0] INTEGRAL_MIN = -32'sd2000000;

    always @(posedge clk) begin
        if (reset) begin
            error       <= 0;
            integral    <= 0;
            derivative  <= 0;
            prev_error  <= 0;
            pid_output  <= 0;
        end else begin

            // Compute error
            error <= $signed(set_speed) - $signed(speed_feedback);

            // Integral with anti-windup
            if   (integral + error > INTEGRAL_MAX) integral <= INTEGRAL_MAX;
            else if (integral + error < INTEGRAL_MIN) integral <= INTEGRAL_MIN;
            else integral <= integral + error;

            // Derivative
            derivative <= error - prev_error;
            prev_error <= error;

            // PID = Kp*e + Ki*int + Kd*der
            pid_accum <= Kp*error + Ki*integral + Kd*derivative;

            // Scale down from Q8
            pid_scaled <= pid_accum >>> 8;

            // Clip to 0-65535
            if (pid_scaled < 0)
                pid_output <= 0;
            else if (pid_scaled > 65535)
                pid_output <= 16'hFFFF;
            else
                pid_output <= pid_scaled[15:0];
        end
    end
endmodule
