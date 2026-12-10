// Digital read-interface model with synthetic contents.
module rom_read_model (
    input logic clk, rst, request,
    input logic [7:0] address,
    output logic ready, valid,
    output logic [1:0] data
);
    typedef enum logic [1:0] {IDLE, PRECHARGE, SENSE} state_t;
    state_t state;
    logic [4:0] row;
    logic [2:0] col;
    wire [15:0] word_lines = (16'hbeef ^ (16'(row)*16'h073b));
    assign ready = state == IDLE && !rst;

    always_ff @(posedge clk) begin
        valid <= 0;
        if (rst) begin
            state <= IDLE;
            row <= 0;
            col <= 0;
            data <= 0;
        end else case (state)
            IDLE: if (request) begin
                row <= address[7:3];
                col <= address[2:0];
                state <= PRECHARGE;
            end
            PRECHARGE: state <= SENSE;
            SENSE: begin
                data <= {word_lines[8+int'(col)], word_lines[col]};
                valid <= 1;
                state <= IDLE;
            end
            default: state <= IDLE;
        endcase
    end
endmodule

