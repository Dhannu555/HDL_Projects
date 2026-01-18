// ============================================================================
// TOP MODULE - PID Motor Controller (Fully Simulated, No Encoder Required)
// Tuned Version for Basys-3
// ============================================================================
module top_pid_motor_simulated(
    input  wire        clk,
    input  wire        reset,          // active-high
    input  wire [15:0] sw,             // switches = set_speed (SW0-SW12 used)
    output wire        pwm_motor,      // optional PWM out
    output wire [6:0]  seg,
    output wire [3:0]  an
);

    //-----------------------------------------------------------------------
    // 1. USER SET SPEED FROM SWITCHES (0-5000 range)
    //-----------------------------------------------------------------------
    // SW0-SW12 mapped to 0-5000 for smooth 7-seg display
    wire [15:0] set_speed = (sw[12:0] * 4);   
    // max possible = 8191*4 ≈ 32764, but PID limits further


    //-----------------------------------------------------------------------
    // 2. SIMULATED MOTOR PLANT
    //-----------------------------------------------------------------------
    wire [15:0] speed_feedback;   // final speed from plant
    wire [15:0] pid_output;

    motor_plant SIM(
        .clk(clk),
        .reset(reset),
        .pid_out(pid_output),
        .plant_speed(speed_feedback)
    );


    //-----------------------------------------------------------------------
    // 3. PID CONTROLLER
    //-----------------------------------------------------------------------
    pid_controller PID(
        .clk(clk),
        .reset(reset),
        .set_speed(set_speed),
        .speed_feedback(speed_feedback),
        .pid_output(pid_output)
    );


    //-----------------------------------------------------------------------
    // 4. PWM GENERATOR (optional output)
    //-----------------------------------------------------------------------
    pwm_generator #(.CNT_WIDTH(16)) PWM(
        .clk(clk),
        .reset(reset),
        .pid_output(pid_output),
        .pwm_motor(pwm_motor)
    );


    //-----------------------------------------------------------------------
    // 5. DISPLAY SIMULATED SPEED ON 7-SEGMENT
    //-----------------------------------------------------------------------
    seven_seg_driver DISP(
        .clk(clk),
        .num(speed_feedback),     // show real-time simulated speed
        .an(an),
        .seg(seg)
    );

endmodule
