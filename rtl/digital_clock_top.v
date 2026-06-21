module digital_clock_top(

    input  wire clk,
    input  wire rst,

    input  wire mode_btn,
    input  wire select_btn,
    input  wire inc_btn,
    input  wire snooze_btn,

    output wire alarm_out,

    output wire [6:0] seg,
    output wire [3:0] an
);

wire tick_1khz;
wire tick_1hz;

wire [4:0] hours;
wire [5:0] minutes;
wire [5:0] seconds;

wire [1:0] ui_mode;
wire [1:0] edit_field;

wire snooze_active;

wire blink_tick;

assign blink_tick = tick_1hz;

reg mode_12hr;

reg [4:0] alarm_hour;
reg [5:0] alarm_minute;

always @(posedge clk or posedge rst) begin

    if(rst) begin
        mode_12hr    <= 1'b0;
        alarm_hour   <= 5'd6;
        alarm_minute <= 6'd0;
    end

end

clock_enable_tick #(
    .CLK_FREQ_HZ(50_000_000),
    .TICK_FREQ_HZ(1000)
)
u_tick(
    .clk(clk),
    .rst(rst),
    .tick_1khz(tick_1khz)
);

timekeeper u_timekeeper(
    .clk(clk),
    .rst(rst),

    .tick_1khz(tick_1khz),

    .edit_freeze(ui_mode != 0),

    .hours(hours),
    .minutes(minutes),
    .seconds(seconds),

    .tick_1hz(tick_1hz)
);

ui_controller_fsm u_ui(
    .clk(clk),
    .rst(rst),

    .mode_btn(mode_btn),
    .select_btn(select_btn),
    .inc_btn(inc_btn),

    .ui_mode(ui_mode),
    .edit_field(edit_field)
);

alarm_controller u_alarm(
    .clk(clk),
    .rst(rst),

    .tick_1hz(tick_1hz),

    .current_hour(hours),
    .current_minute(minutes),
    .current_second(seconds),

    .alarm_hour(alarm_hour),
    .alarm_minute(alarm_minute),

    .alarm_enable(1'b1),

    .snooze_btn(snooze_btn),

    .alarm_out(alarm_out),
    .snooze_active(snooze_active)
);

seven_segment_scanner u_display(
    .clk(clk),
    .rst(rst),

    .tick_1khz(tick_1khz),
    .blink_tick(blink_tick),

    .hours(hours),
    .minutes(minutes),

    .mode_12hr(mode_12hr),

    .edit_mode(ui_mode != 0),
    .edit_field(edit_field),

    .seg(seg),
    .an(an)
);

endmodule