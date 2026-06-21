module alarm_controller(
    input  wire       clk,
    input  wire       rst,

    input  wire       tick_1hz,

    input  wire [4:0] current_hour,
    input  wire [5:0] current_minute,
    input  wire [5:0] current_second,

    input  wire [4:0] alarm_hour,
    input  wire [5:0] alarm_minute,

    input  wire       alarm_enable,
    input  wire       snooze_btn,

    output reg        alarm_out,
    output reg        snooze_active
);

reg [5:0] ring_counter;
reg [2:0] snooze_minutes_left;

always @(posedge clk or posedge rst) begin

    if(rst) begin

        alarm_out           <= 1'b0;
        snooze_active       <= 1'b0;
        ring_counter        <= 0;
        snooze_minutes_left <= 0;

    end
    else if(tick_1hz) begin

        //--------------------------------------------------
        // Alarm Match Detection
        //--------------------------------------------------

        if(alarm_enable &&
           !snooze_active &&
           current_hour   == alarm_hour &&
           current_minute == alarm_minute &&
           current_second == 0)
        begin

            alarm_out    <= 1'b1;
            ring_counter <= 0;

        end

        //--------------------------------------------------
        // Ring Window = 60 Seconds
        //--------------------------------------------------

        if(alarm_out) begin

            if(ring_counter == 59) begin

                alarm_out    <= 1'b0;
                ring_counter <= 0;

            end
            else begin

                ring_counter <= ring_counter + 1'b1;

            end

        end

        //--------------------------------------------------
        // 5-Minute Snooze Timer
        //--------------------------------------------------

        if(snooze_active &&
           current_second == 0)
        begin

            if(snooze_minutes_left == 0) begin

                snooze_active <= 1'b0;
                alarm_out     <= 1'b1;
                ring_counter  <= 0;

            end
            else begin

                snooze_minutes_left <=
                    snooze_minutes_left - 1'b1;

            end

        end

    end

end

always @(posedge clk or posedge rst) begin

    if(rst) begin

        snooze_active <= 0;

    end
    else begin

        if(alarm_out && snooze_btn) begin

            alarm_out           <= 1'b0;
            snooze_active       <= 1'b1;
            snooze_minutes_left <= 5;

        end

    end

end

endmodule