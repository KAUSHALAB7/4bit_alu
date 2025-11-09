// 4-bit Decrement Module (Custom Operation)
// Decrements operand A by 1
// Useful for counter and loop operations

module decrement (
    input  [3:0] a,
    input  [3:0] b,
    output [7:0] result,
    output       carry_out
);

    wire [4:0] dec;
    
    assign dec = a - 1'b1;
    assign result = {4'b0, dec[3:0]};
    assign carry_out = dec[4];  // Underflow when decrementing 0x0

endmodule
