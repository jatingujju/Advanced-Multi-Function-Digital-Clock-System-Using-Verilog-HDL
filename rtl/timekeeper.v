module timekeeper(
    input  wire       clk,
    input  wire       rst,

    input  wire       tick_1khz,

    input  wire       edit_freeze,

    output reg [4:0] hours,
    output reg [5:0] minutes,
    output reg [5:0] seconds,

    output reg        tick_1hz
);

reg [9:0] ms_count;

always @(posedge clk or posedge rst) begin

    if(rst) begin
        ms_count <= 0;
        tick_1hz <= 1'b0;
    end
    else begin

        tick_1hz <= 1'b0;

        if(tick_1khz) begin

            if(ms_count == 999) begin
                ms_count <= 0;
                tick_1hz <= 1'b1;
            end
            else begin
                ms_count <= ms_count + 1'b1;
            end

        end

    end

end

always @(posedge clk or posedge rst) begin

    if(rst) begin

        hours   <= 0;
        minutes <= 0;
        seconds <= 0;

    end

    else if(!edit_freeze && tick_1hz) begin

        if(seconds == 59) begin

            seconds <= 0;

            if(minutes == 59) begin

                minutes <= 0;

                if(hours == 23)
                    hours <= 0;
                else
                    hours <= hours + 1'b1;

            end
            else begin
                minutes <= minutes + 1'b1;
            end

        end
        else begin
            seconds <= seconds + 1'b1;
        end

    end

end

endmodule