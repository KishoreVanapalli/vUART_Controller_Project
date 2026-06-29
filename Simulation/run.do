vlib work
vmap work work

vlog ../RTL/baud_generator.v
vlog ../RTL/tx_fsm.v
vlog ../RTL/uart_tx.v
vlog ../RTL/rx_fsm.v
vlog ../RTL/uart_rx.v
vlog ../RTL/uart_top.v

vlog ../Verification/tb_uart.sv

vsim work.tb_uart

add wave *

run -all
