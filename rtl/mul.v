// 4-bit Multiplier Module
// Performs multiplication of two 4-bit numbers producing 8-bit result

module mul (
    input  [3:0] a,
    input  [3:0] b,
    output [7:0] result,
    output       carry_out
);

    wire [7:0] product;
    
    assign product = a * b;
    assign result = product;
    assign carry_out = (product > 8'd15) ? 1'b1 : 1'b0;  // Overflow detection

endmodule
