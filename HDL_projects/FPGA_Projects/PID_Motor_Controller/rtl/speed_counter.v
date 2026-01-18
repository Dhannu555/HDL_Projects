// speed_counter.v
`timescale 1ns/1ps

module speed_counter(
    input  wire        clk,
    input  wire        reset,
    input  wire        sensor_in,
    output reg [15:0]  speed_feedback
);
    reg sensor_prev;
    reg [15:0] pulse_count;
    reg [15:0] time_counter;
    
    // Realistic measurement window for hardware mode
    parameter [15:0] MEASUREMENT_WINDOW = 16'd10000;
    
    always @(posedge clk) begin
        if (reset) begin
            sensor_prev <= 1'b0;
            pulse_count <= 16'd0;
            time_counter <= 16'd0;
            speed_feedback <= 16'd0;
        end else begin
            // Count time
            time_counter <= time_counter + 1'b1;

            // Rising edge detection
            if (sensor_in & ~sensor_prev)
                pulse_count <= pulse_count + 1'b1;

            // Update previous sample
            sensor_prev <= sensor_in;

            // Latch and reset at measurement window end
            if (time_counter >= MEASUREMENT_WINDOW) begin
                speed_feedback <= pulse_count;
                pulse_count <= 16'd0;
                time_counter <= 16'd0;
            end
        end
    end
endmodule
