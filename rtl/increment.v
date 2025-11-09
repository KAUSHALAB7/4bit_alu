// 4-bit Increment Module (Custom Operation)
// Increments operand A by 1
// Useful for counter and loop operations

module increment (
    input  [3:0] a,
    input  [3:0] b,
    output [7:0] result,
    output       carry_out
);

    wire [4:0] inc;
    
    assign inc = a + 1'b1;
    assign result = {4'b0, inc[3:0]};
    assign carry_out = inc[4];  // Overflow when incrementing 0xF

endmodule
