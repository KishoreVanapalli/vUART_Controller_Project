`timescale 1ns/1ps

module uart_rx(
    input clk,
    input rst,
    input baud_tick,
    input rx,
    output reg [7:0] rx_data,
    output rx_done
);

wire sample;

rx_fsm RX_FSM(
    .clk(clk),
    .rst(rst),
    .baud_tick(baud_tick),
    .rx(rx),
    .sample(sample),
    .rx_done(rx_done)
);

reg [9:0] shift_reg;
reg [3:0] count;

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        shift_reg <= 0;
        rx_data <= 0;
        count <= 0;
    end
    else
    begin
        if(sample)
        begin
            shift_reg[count] <= rx;

            count <= count + 1;

            if(count == 9)
            begin
                rx_data <= shift_reg[8:1];
                count <= 0;
            end
        end
    end
end

endmodule