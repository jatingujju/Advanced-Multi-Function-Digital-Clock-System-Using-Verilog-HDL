module clock_enable_tick #(
    parameter CLK_FREQ_HZ  = 50_000_000,
    parameter TICK_FREQ_HZ = 1000
)(
    input  wire clk,
    input  wire rst,

    output reg tick_1khz
);

localparam integer COUNT_MAX =
    CLK_FREQ_HZ / TICK_FREQ_HZ;

localparam integer COUNTER_WIDTH =
    $clog2(COUNT_MAX);

reg [COUNTER_WIDTH-1:0] count;

always @(posedge clk or posedge rst) begin

    if(rst) begin
        count     <= 0;
        tick_1khz <= 1'b0;
    end
    else begin

        if(count == COUNT_MAX-1) begin
            count     <= 0;
            tick_1khz <= 1'b1;
        end
        else begin
            count     <= count + 1'b1;
            tick_1khz <= 1'b0;
        end

    end

end

endmodule