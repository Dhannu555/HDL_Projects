// ============================================================================
// Simple 4-digit Seven Segment Driver for Basys-3
// Displays a 16-bit number (0-9999)
// ============================================================================

module seven_seg_driver(
    input  wire       clk,
    input  wire [15:0] num,
    output reg  [3:0] an,
    output reg  [6:0] seg
);

    reg [1:0] digit_select = 0;
    reg [15:0] refresh_count = 0;

    wire [3:0] digit0 = num % 10;
    wire [3:0] digit1 = (num / 10) % 10;
    wire [3:0] digit2 = (num / 100) % 10;
    wire [3:0] digit3 = (num / 1000) % 10;

    // Slow the refresh clock (100MHz → ~1kHz)
    always @(posedge clk) begin
        refresh_count <= refresh_count + 1;
        if (refresh_count == 16'd20000) begin
            refresh_count <= 0;
            digit_select <= digit_select + 1;
        end
    end

    // Select which digit is ON
    always @(*) begin
        case (digit_select)
            2'd0: an = 4'b1110; 
            2'd1: an = 4'b1101; 
            2'd2: an = 4'b1010; 
            2'd3: an = 4'b0111; 
        endcase
    end

    reg [3:0] current_digit;

    // Pick current digit value
    always @(*) begin
        case (digit_select)
            2'd0: current_digit = digit0;
            2'd1: current_digit = digit1;
            2'd2: current_digit = digit2;
            2'd3: current_digit = digit3;
        endcase
    end

    // Decode digit to seven-seg LED encoding
    always @(*) begin
        case (current_digit)
            4'd0: seg = 7'b1000000;
            4'd1: seg = 7'b1111001;
            4'd2: seg = 7'b0100100;
            4'd3: seg = 7'b0110000;
            4'd4: seg = 7'b0011001;
            4'd5: seg = 7'b0010010;
            4'd6: seg = 7'b0000010;
            4'd7: seg = 7'b1111000;
            4'd8: seg = 7'b0000000;
            4'd9: seg = 7'b0010000;
            default: seg = 7'b1111111;
        endcase
    end

endmodule
