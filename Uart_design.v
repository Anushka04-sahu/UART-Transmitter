module uart_tx (
    input wire clk,
    input wire reset,
    input wire tx_start,
    input wire [7:0] tx_data,
    output reg tx,
    output reg busy
);

    parameter CLKS_PER_BIT = 5208;

    localparam IDLE  = 2'b00,
               START = 2'b01,
               DATA  = 2'b10,
               STOP  = 2'b11;

    reg [1:0] state;
    reg [12:0] baud_count;
    reg [2:0] bit_count;
    reg [7:0] data_reg;

    always @(posedge clk or posedge reset) begin

        if (reset) begin
            state      <= IDLE;
            tx         <= 1'b1;
            busy       <= 1'b0;
            baud_count <= 0;
            bit_count  <= 0;
            data_reg   <= 0;
        end

        else begin
            case (state)

                IDLE: begin
                    tx <= 1'b1;
                    busy <= 1'b0;
                    baud_count <= 0;

                    if (tx_start) begin
                        data_reg <= tx_data;
                        bit_count <= 0;
                        baud_count <= 0;
                        busy <= 1'b1;
                        state <= START;
                    end
                end

                START: begin
                    tx <= 1'b0;
                    busy <= 1'b1;

                    if (baud_count < CLKS_PER_BIT - 1)
                        baud_count <= baud_count + 1;
                    else begin
                        baud_count <= 0;
                        state <= DATA;
                    end
                end

                DATA: begin
                    busy <= 1'b1;

                    if (baud_count == 0)
                        tx <= data_reg[bit_count];

                    if (baud_count < CLKS_PER_BIT - 1)
                        baud_count <= baud_count + 1;
                    else begin
                        baud_count <= 0;

                        if (bit_count == 7) begin
                            bit_count <= 0;
                            state <= STOP;
                        end
                        else
                            bit_count <= bit_count + 1;
                    end
                end

                STOP: begin
                    tx <= 1'b1;
                    busy <= 1'b1;

                    if (baud_count < CLKS_PER_BIT - 1)
                        baud_count <= baud_count + 1;
                    else begin
                        baud_count <= 0;
                        state <= IDLE;
                    end
                end

                default: begin
                    state <= IDLE;
                    tx <= 1'b1;
                    busy <= 1'b0;
                    baud_count <= 0;
                    bit_count <= 0;
                end

            endcase
        end
    end

endmodule