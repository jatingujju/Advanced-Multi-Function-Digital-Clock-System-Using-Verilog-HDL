module button_debouncer #(
    parameter DEBOUNCE_MS = 20
)(
    input  wire clk,
    input  wire rst,

    input  wire tick_1khz,

    input  wire btn_in,

    output reg  btn_level,
    output reg  btn_pulse
);

localparam integer COUNT_MAX = DEBOUNCE_MS;

reg sync0;
reg sync1;

reg [$clog2(COUNT_MAX+1)-1:0] count;

always @(posedge clk or posedge rst) begin

    if(rst) begin
        sync0 <= 0;
        sync1 <= 0;
    end
    else begin
        sync0 <= btn_in;
        sync1 <= sync0;
    end

end

always @(posedge clk or posedge rst) begin

    if(rst) begin
        count     <= 0;
        btn_level <= 0;
    end
    else if(tick_1khz) begin

        if(sync1 == btn_level) begin
            count <= 0;
        end
        else begin

            if(count == COUNT_MAX-1) begin
                btn_level <= sync1;
                count     <= 0;
            end
            else begin
                count <= count + 1'b1;
            end

        end

    end

end

reg btn_level_d;

always @(posedge clk or posedge rst) begin

    if(rst) begin
        btn_level_d <= 0;
        btn_pulse   <= 0;
    end
    else begin

        btn_level_d <= btn_level;

        btn_pulse <= btn_level & ~btn_level_d;

    end

end

endmodule