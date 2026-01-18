
// top_pid_motor.v
`timescale 1ns/1ps

module top_pid_motor(
    input  wire        clk,
    input  wire        reset,          // active-high reset
    input  wire        sensor_in,
    input  wire [15:0] set_speed,
    output wire        pwm_motor
);
    wire [15:0] speed_feedback;
    wire [15:0] pid_output;
    
    // SPEED COUNTER
    speed_counter SC(
        .clk(clk),
        .reset(reset),
        .sensor_in(sensor_in),
        .speed_feedback(speed_feedback)
    );
    
    // PID CONTROLLER
    pid_controller PID(
        .clk(clk),
        .reset(reset),
        .set_speed(set_speed),
        .speed_feedback(speed_feedback),
        .pid_output(pid_output)
    );
    
    // PWM GENERATOR (16-bit counter)
    pwm_generator #(.CNT_WIDTH(16)) PWM(
        .clk(clk),
        .reset(reset),
        .pid_output(pid_output),
        .pwm_motor(pwm_motor)
    );
endmodule
