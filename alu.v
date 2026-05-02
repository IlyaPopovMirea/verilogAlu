module alu (
    input  [7:0] a,
    input  [7:0] b,
    input  [2:0] alu_ctrl,
    output reg [7:0] result,
    output reg zero
);

    always @(*) begin
        case (alu_ctrl)
            3'b000: result = a & b;
            3'b001: result = a | b;
            3'b010: result = a + b;
            3'b011: result = a - b;
            3'b100: result = a ^ b;
            3'b101: result = (a < b) ? 1 : 0;
            default: result = 8'b0;
        endcase

        zero = (result == 8'b0);
    end

endmodule