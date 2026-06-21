module ui_controller_fsm(

    input  wire clk,
    input  wire rst,

    input  wire mode_btn,
    input  wire select_btn,
    input  wire inc_btn,

    output reg [1:0] ui_mode,
    output reg [1:0] edit_field
);

localparam VIEW_MODE      = 2'd0;
localparam SET_TIME_MODE  = 2'd1;
localparam SET_ALARM_MODE = 2'd2;
localparam FORMAT_MODE    = 2'd3;

always @(posedge clk or posedge rst) begin

    if(rst) begin

        ui_mode    <= VIEW_MODE;
        edit_field <= 2'd0;

    end
    else begin

        //------------------------------------------------
        // Mode Button
        //------------------------------------------------

        if(mode_btn) begin

            case(ui_mode)

                VIEW_MODE:
                    ui_mode <= SET_TIME_MODE;

                SET_TIME_MODE:
                    ui_mode <= SET_ALARM_MODE;

                SET_ALARM_MODE:
                    ui_mode <= FORMAT_MODE;

                FORMAT_MODE:
                    ui_mode <= VIEW_MODE;

            endcase

        end

        //------------------------------------------------
        // Select Button
        //------------------------------------------------

        if(select_btn) begin

            if(ui_mode == SET_TIME_MODE ||
               ui_mode == SET_ALARM_MODE)
            begin

                edit_field <= edit_field + 1'b1;

            end

        end

    end

end

endmodule