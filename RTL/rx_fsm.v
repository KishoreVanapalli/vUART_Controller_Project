`timescale 1ns/1ps

module rx_fsm(
    input clk,
    input rst,
    input baud_tick,
    input rx,
    output reg sample,
    output reg rx_done
);

localparam IDLE    = 2'b00;
localparam RECEIVE = 2'b01;
localparam DONE    = 2'b10;

reg [1:0] state;
reg [3:0] bit_count;

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        state <= IDLE;
        bit_count <= 0;
        sample <= 0;
        rx_done <= 0;
    end
    else
    begin
        sample <= 0;
        rx_done <= 0;

        case(state)

        IDLE:
        begin
            bit_count <= 0;

            if(rx == 1'b0)
                state <= RECEIVE;
        end

        RECEIVE:
        begin
            if(baud_tick)
            begin
                sample <= 1;

                bit_count <= bit_count + 1;

                if(bit_count == 9)
                    state <= DONE;
            end
        end

        DONE:
        begin
            rx_done <= 1;
            state <= IDLE;
        end

        endcase
    end
end

endmodule