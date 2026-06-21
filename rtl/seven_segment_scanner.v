module seven_segment_scanner(
    input  wire       clk,
    input  wire       rst,

    input  wire       tick_1khz,
    input  wire       blink_tick,

    input  wire [4:0] hours,
    input  wire [5:0] minutes,

    input  wire       mode_12hr,

    input  wire       edit_mode,
    input  wire [1:0] edit_field,

    output reg [6:0] seg,
    output reg [3:0] an
);

reg [1:0] digit_sel;
reg blink_state;

reg [3:0] digit_value;

wire [4:0] disp_hour;

assign disp_hour =
    mode_12hr ?
    ((hours == 0)  ? 12 :
     (hours > 12)  ? hours - 12 :
                      hours)
    :
    hours;

always @(posedge clk or posedge rst) begin

    if(rst)
        blink_state <= 1'b0;
    else if(blink_tick)
        blink_state <= ~blink_state;

end

always @(posedge clk or posedge rst) begin

    if(rst)
        digit_sel <= 0;
    else if(tick_1khz)
        digit_sel <= digit_sel + 1'b1;

end

always @(*) begin

    case(digit_sel)

        2'd0: begin
            an = 4'b1110;
            digit_value = disp_hour / 10;
        end

        2'd1: begin
            an = 4'b1101;
            digit_value = disp_hour % 10;
        end

        2'd2: begin
            an = 4'b1011;
            digit_value = minutes / 10;
        end

        default: begin
            an = 4'b0111;
            digit_value = minutes % 10;
        end

    endcase

end

always @(*) begin

    if(edit_mode &&
       blink_state &&
       ((edit_field == 2'd0 &&
         (digit_sel == 0 || digit_sel == 1)) ||

        (edit_field == 2'd1 &&
         (digit_sel == 2 || digit_sel == 3))))
    begin

        seg = 7'b1111111;

    end
    else begin

        case(digit_value)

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

            default:
                seg = 7'b1111111;

        endcase

    end

end

endmodule