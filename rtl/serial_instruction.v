module serial_instruction(
    input clk,
    input reset_n,
    input serial_in,
    input serial_valid,
    input consume,
    output reg [7:0] instruction,
    output reg ready
);

reg [2:0] bit_count;

always @(posedge clk) begin
    if (!reset_n) begin
        instruction <= 8'b0;
        bit_count <= 3'b0;
        ready <= 1'b0;
    end
    else if (consume) begin
        ready <= 1'b0;
        bit_count <= 3'b0;
    end
    else if (serial_valid && !ready) begin
        instruction <= {instruction[6:0], serial_in};
        if (bit_count == 3'd7) begin
            ready <= 1'b1;
            bit_count <= 3'b0;
        end
        else
            bit_count <= bit_count + 3'd1;
    end
end

endmodule
