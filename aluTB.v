`timescale 1ns/1ps

module aluTB;

    reg [7:0] a;
    reg [7:0] b;
    reg [2:0] alu_ctrl;

    wire [7:0] result;
    wire zero;

    alu uut (
        .a(a),
        .b(b),
        .alu_ctrl(alu_ctrl),
        .result(result),
        .zero(zero)
    );

    initial begin
        $display("Time | a   b   ctrl | result zero");
        $monitor("%4t | %d %d %b | %d %b", $time, a, b, alu_ctrl, result, zero);

        a = 8'd10; b = 8'd5;

        alu_ctrl = 3'b000; #10;
        alu_ctrl = 3'b001; #10;
        alu_ctrl = 3'b010; #10;
        alu_ctrl = 3'b011; #10;
        alu_ctrl = 3'b100; #10;
        alu_ctrl = 3'b101; #10;

        $finish;
    end

endmodule