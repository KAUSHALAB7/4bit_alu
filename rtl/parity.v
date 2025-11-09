// 4-bit Parity Generator Module (Custom Operation)
// Calculates even parity of operand A
// Result: Lower 4 bits = A, Bit 4 = parity bit

module parity (
    input  [3:0] a,
    input  [3:0] b,
    output [7:0] result,
    output       carry_out
);

    wire parity_bit;
    
    assign parity_bit = ^a;  // XOR reduction for even parity
    assign result = {3'b0, parity_bit, a};
    assign carry_out = parity_bit;

endmodule
