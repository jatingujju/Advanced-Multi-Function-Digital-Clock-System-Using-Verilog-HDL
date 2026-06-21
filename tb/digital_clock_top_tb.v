`timescale 1ns/1ps

module digital_clock_top_tb;

reg clk;
reg rst;

reg mode_btn;
reg select_btn;
reg inc_btn;
reg snooze_btn;

wire alarm_out;

wire [6:0] seg;
wire [3:0] an;

digital_clock_top dut(
    .clk(clk),
    .rst(rst),

    .mode_btn(mode_btn),
    .select_btn(select_btn),
    .inc_btn(inc_btn),
    .snooze_btn(snooze_btn),

    .alarm_out(alarm_out),

    .seg(seg),
    .an(an)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin

    $dumpfile("digital_clock.vcd");
    $dumpvars(0,digital_clock_top_tb);

    rst = 1;

    mode_btn   = 0;
    select_btn = 0;
    inc_btn    = 0;
    snooze_btn = 0;

    #100;
    rst = 0;

    // VIEW -> SET_TIME
    #200;
    mode_btn = 1;
    #20;
    mode_btn = 0;

    // Select Hours
    #200;
    select_btn = 1;
    #20;
    select_btn = 0;

    // Increment
    #200;
    inc_btn = 1;
    #20;
    inc_btn = 0;

    // SET_TIME -> SET_ALARM
    #200;
    mode_btn = 1;
    #20;
    mode_btn = 0;

    // SET_ALARM -> FORMAT
    #200;
    mode_btn = 1;
    #20;
    mode_btn = 0;

    // FORMAT -> VIEW
    #200;
    mode_btn = 1;
    #20;
    mode_btn = 0;

    // Snooze Test
    #200;
    snooze_btn = 1;
    #20;
    snooze_btn = 0;

    #5000;

    $display("--------------------------------");
    $display("Simulation Completed");
    $display("Alarm Output = %b", alarm_out);
    $display("--------------------------------");

    $finish;

end

endmodule