
module uart_top #(
    parameter CLKS_PER_BIT = 5208
)
(
    input clk,
    input rst,
    input tx_start,
    input [7:0] tx_data,

    output tx_serial,
    output tx_busy,
    output tx_done,

    output [7:0] rx_data,
    output rx_valid
);

    wire tx_to_rx;

    // UART Transmitter
    uart_tx #(
        .CLKS_PER_BIT(CLKS_PER_BIT)
    ) transmitter (
        .clk(clk),
        .rst(rst),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx(tx_to_rx),
        .tx_busy(tx_busy),
        .tx_done(tx_done)
    );

    // UART Receiver
    uart_rx #(
        .CLKS_PER_BIT(CLKS_PER_BIT)
    ) receiver (
        .clk(clk),
        .rst(rst),
        .rx(tx_to_rx),
        .rx_data(rx_data),
        .rx_valid(rx_valid)
    );

    assign tx_serial = tx_to_rx;

endmodule
