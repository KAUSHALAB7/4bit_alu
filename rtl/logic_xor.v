// 4-bit Bitwise XOR Module
// Performs bitwise XOR operation

module logic_xor (
    input  [3:0] a,
    input  [3:0] b,
    output [7:0] result,
    output       carry_out
);

    assign result = {4'b0, a ^ b};
    assign carry_out = 1'b0;

endmodule
