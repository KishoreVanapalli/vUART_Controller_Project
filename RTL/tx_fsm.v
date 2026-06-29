`timescale 1ns/1ps

module tx_fsm(
    input clk,
    input rst,
    input baud_tick,
    input tx_start,
    output reg load,
    output reg shift,
    output reg tx_busy,
    output reg done
);

localparam IDLE  = 2'b00;
localparam LOAD  = 2'b01;
localparam SHIFT = 2'b10;
localparam DONE  = 2'b11;

reg [1:0] state;
reg [3:0] bit_count;

always @(posedge clk or posedge rst)
begin
    if (rst)
    begin
        state <= IDLE;
        bit_count <= 0;
        load <= 0;
        shift <= 0;
        tx_busy <= 0;
        done <= 0;
    end
    else
    begin
        load <= 0;
        shift <= 0;
        done <= 0;

        case(state)

        IDLE:
        begin
            tx_busy <= 0;
            bit_count <= 0;

            if(tx_start)
                state <= LOAD;
        end

        LOAD:
        begin
            load <= 1;
            tx_busy <= 1;
            state <= SHIFT;
        end

        SHIFT:
        begin
            tx_busy <= 1;

            if(baud_tick)
            begin
                shift <= 1;
                bit_count <= bit_count + 1;

                if(bit_count == 9)
                    state <= DONE;
            end
        end

        DONE:
        begin
            tx_busy <= 0;
            done <= 1;
            state <= IDLE;
        end

        endcase
    end
end

endmodule