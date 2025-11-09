// 4-bit Adder Module
// Performs addition of two 4-bit numbers with carry output

module add (
    input  [3:0] a,
    input  [3:0] b,
    output [7:0] result,
    output       carry_out
);

    wire [4:0] sum;
    
    assign sum = a + b;
    assign result = {4'b0, sum[3:0]};
    assign carry_out = sum[4];

endmodule
