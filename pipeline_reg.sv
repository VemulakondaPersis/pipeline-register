module pipeline_reg (
    input  logic        clk,
    input  logic        rst_n,

    // Input side
    input  logic        in_valid,
    output logic        in_ready,
    input  logic [31:0] in_data,

    // Output side
    output logic        out_valid,
    input  logic        out_ready,
    output logic [31:0] out_data
);

    logic [31:0] buffer;
    logic        buffer_full;

    // Output reflects buffer state
    assign out_valid = buffer_full;
    assign out_data  = buffer;

    // Ready to accept data when buffer is not full
    // or when current data will be consumed
    assign in_ready = !buffer_full || (out_ready && out_valid);

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            buffer      <= 32'd0;
            buffer_full <= 1'b0;
        end
        else begin
            case ({in_valid && in_ready, out_ready && out_valid})
                // Load new data only
                2'b10: begin
                    buffer      <= in_data;
                    buffer_full <= 1'b1;
                end

                // Consume data only
                2'b01: begin
                    buffer_full <= 1'b0;
                end

                // Consume and load in same cycle
                2'b11: begin
                    buffer      <= in_data;
                    buffer_full <= 1'b1;
                end

                // Hold state
                default: begin
                    buffer      <= buffer;
                    buffer_full <= buffer_full;
                end
            endcase
        end
    end

endmodule
