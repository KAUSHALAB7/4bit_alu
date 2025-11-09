// 4-bit Bitwise NOT Module
// Performs bitwise NOT operation on operand A

module logic_not (
    input  [3:0] a,
    input  [3:0] b,
    output [7:0] result,
    output       carry_out
);

    assign result = {4'b0, ~a};
    assign carry_out = 1'b0;

endmodule
