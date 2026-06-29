`timescale 1ns/1ps

module uart_top #(
    parameter CLK_FREQ = 50000000,
    parameter BAUD_RATE = 9600
)(
    input clk,
    input rst,

    input tx_start,
    input [7:0] tx_data,

    input rx,

    output tx,
    output [7:0] rx_data,
    output tx_busy,
    output tx_done,
    output rx_done
);

wire baud_tick;

baud_generator #(
    .CLK_FREQ(CLK_FREQ),
    .BAUD_RATE(BAUD_RATE)
)
BAUD_GEN(
    .clk(clk),
    .rst(rst),
    .baud_tick(baud_tick)
);

uart_tx UART_TX(
    .clk(clk),
    .rst(rst),
    .baud_tick(baud_tick),
    .tx_start(tx_start),
    .tx_data(tx_data),
    .tx(tx),
    .tx_busy(tx_busy),
    .tx_done(tx_done)
);

uart_rx UART_RX(
    .clk(clk),
    .rst(rst),
    .baud_tick(baud_tick),
    .rx(rx),
    .rx_data(rx_data),
    .rx_done(rx_done)
);

endmodule