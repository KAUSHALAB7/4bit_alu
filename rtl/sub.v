// 4-bit Subtractor Module
// Performs subtraction of two 4-bit numbers with borrow output

module sub (
    input  [3:0] a,
    input  [3:0] b,
    output [7:0] result,
    output       carry_out
);

    wire [4:0] diff;
    
    assign diff = a - b;
    assign result = {4'b0, diff[3:0]};
    assign carry_out = diff[4];  // Borrow flag

endmodule
