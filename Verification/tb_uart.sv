`timescale 1ns/1ps

module tb_uart;

    //------------------------------------------------
    // Parameters
    //------------------------------------------------
    parameter CLK_FREQ  = 50000000;
    parameter BAUD_RATE = 9600;

    //------------------------------------------------
    // DUT Signals
    //------------------------------------------------
    reg         clk;
    reg         rst;
    reg         tx_start;
    reg [7:0]   tx_data;

    wire        tx;
    wire        rx;
    wire [7:0]  rx_data;
    wire        tx_busy;
    wire        tx_done;
    wire        rx_done;

    //------------------------------------------------
    // Loopback Connection
    //------------------------------------------------
    assign rx = tx;

    //------------------------------------------------
    // DUT Instantiation
    //------------------------------------------------
    uart_top #(
        .CLK_FREQ(CLK_FREQ),
        .BAUD_RATE(BAUD_RATE)
    ) DUT (
        .clk(clk),
        .rst(rst),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .rx(rx),
        .tx(tx),
        .rx_data(rx_data),
        .tx_busy(tx_busy),
        .tx_done(tx_done),
        .rx_done(rx_done)
    );

    //------------------------------------------------
    // Clock Generation (50 MHz)
    //------------------------------------------------
    initial begin
        clk = 0;
        forever #10 clk = ~clk;
    end

    //------------------------------------------------
    // Reset Task
    //------------------------------------------------
    task reset_dut;
    begin
        rst = 1;
        tx_start = 0;
        tx_data = 8'h00;

        repeat (10)
            @(posedge clk);

        rst = 0;

        $display("--------------------------------");
        $display("Reset Completed");
        $display("--------------------------------");
    end
    endtask

    //------------------------------------------------
    // Send and Check Task
    //------------------------------------------------
    task send_byte(input [7:0] data);
    begin
        @(posedge clk);

        tx_data  <= data;
        tx_start <= 1'b1;

        @(posedge clk);
        tx_start <= 1'b0;

        wait(tx_done);
        wait(rx_done);

        if (rx_data == data)
            $display("PASS : Sent = %h, Received = %h, Time = %0t",
                      data, rx_data, $time);
        else
            $display("FAIL : Sent = %h, Received = %h, Time = %0t",
                      data, rx_data, $time);

        repeat(20)
            @(posedge clk);
    end
    endtask

    //------------------------------------------------
    // Single Transmission Test
    //------------------------------------------------
    task tx_single_test;
    begin
        $display("\n===== SINGLE BYTE TEST =====");
        send_byte(8'hA5);
    end
    endtask

    //------------------------------------------------
    // Multiple Transmission Test
    //------------------------------------------------
    task tx_multiple_test;
    integer i;
    begin
        $display("\n===== MULTIPLE BYTE TEST =====");

        for (i = 0; i < 10; i = i + 1)
            send_byte($urandom_range(0,255));
    end
    endtask

    //------------------------------------------------
    // Valid Data Test
    //------------------------------------------------
    task rx_valid_test;
    begin
        $display("\n===== VALID DATA TEST =====");

        send_byte(8'h55);
        send_byte(8'hAA);
        send_byte(8'h3C);
        send_byte(8'hF0);
    end
    endtask

    //------------------------------------------------
    // Loopback Stress Test
    //------------------------------------------------
    task loopback_test;
    integer i;
    begin
        $display("\n===== LOOPBACK TEST =====");

        for (i = 0; i < 20; i = i + 1)
            send_byte($urandom_range(0,255));
    end
    endtask

    //------------------------------------------------
    // Test Sequence
    //------------------------------------------------
    initial begin

        reset_dut();

        tx_single_test();

        tx_multiple_test();

        rx_valid_test();

        loopback_test();

        #1000;

        $display("\n=================================");
        $display("UART VERIFICATION COMPLETED");
        $display("=================================\n");

        $finish;
    end

endmodule