// 4-bit Divider Module
// Performs division of two 4-bit numbers
// Result: Lower 4 bits = quotient, Upper 4 bits = remainder

module div (
    input  [3:0] a,
    input  [3:0] b,
    output [7:0] result,
    output       carry_out
);

    wire [3:0] quotient;
    wire [3:0] remainder;
    
    assign quotient  = (b != 4'b0) ? (a / b) : 4'b0;
    assign remainder = (b != 4'b0) ? (a % b) : 4'b0;
    assign result = {remainder, quotient};
    assign carry_out = (b == 4'b0) ? 1'b1 : 1'b0;  // Division by zero flag

endmodule
