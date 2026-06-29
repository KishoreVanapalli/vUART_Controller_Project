`timescale 1ns/1ps

module uart_tx(
    input clk,
    input rst,
    input baud_tick,
    input tx_start,
    input [7:0] tx_data,
    output reg tx,
    output tx_busy,
    output tx_done
);

wire load;
wire shift;

tx_fsm TX_FSM (
    .clk(clk),
    .rst(rst),
    .baud_tick(baud_tick),
    .tx_start(tx_start),
    .load(load),
    .shift(shift),
    .tx_busy(tx_busy),
    .done(tx_done)
);

reg [9:0] shift_reg;

always @(posedge clk or posedge rst)
begin
    if (rst)
    begin
        shift_reg <= 10'h3FF;
        tx <= 1'b1;
    end
    else if (load)
    begin
        shift_reg <= {1'b1, tx_data, 1'b0};
    end
    else if (shift)
    begin
        tx <= shift_reg[0];
        shift_reg <= {1'b1, shift_reg[9:1]};
    end
end

endmodule