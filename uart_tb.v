`timescale 1ns/1ps

module tb_uart_tx;

    reg clk;
    reg reset;
    reg tx_start;
    reg [7:0] tx_data;

    wire tx;
    wire busy;

    // Instantiate design
    uart_tx #(
        .CLKS_PER_BIT(4)
    ) uut (
        .clk(clk),
        .reset(reset),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx(tx),
        .busy(busy)
    );

    // Clock generation: 50 MHz
    always #10 clk = ~clk;

    initial begin

        clk = 0;
        reset = 1;
        tx_start = 0;
        tx_data = 0;

        #100;
        reset = 0;

        #40;
        tx_data = 8'b11001010;
        tx_start = 1;

        #20;
        tx_start = 0;

        wait (busy == 0);

        #100;

        $display("UART transmission completed!");

        $finish;
    end

    // Waveform dump
    initial begin
        $dumpfile("uart_tx.vcd");
        $dumpvars(0, tb_uart_tx);
    end

endmodule