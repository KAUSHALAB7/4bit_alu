// 4-bit Comparator Module (Custom Operation)
// Compares two 4-bit numbers and sets flags
// Result encoding: [7:4] reserved, [3] A>B, [2] A==B, [1] A<B, [0] zero flag

module comparator (
    input  [3:0] a,
    input  [3:0] b,
    output [7:0] result,
    output       carry_out
);

    wire greater, equal, less, zero;
    
    assign greater = (a > b);
    assign equal   = (a == b);
    assign less    = (a < b);
    assign zero    = (a == 4'b0);
    
    assign result = {4'b0, greater, equal, less, zero};
    assign carry_out = equal;  // Carry indicates equality

endmodule
