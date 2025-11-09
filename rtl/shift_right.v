// 4-bit Right Shift Module (Custom Operation)
// Performs logical right shift on operand A by B positions

module shift_right (
    input  [3:0] a,
    input  [3:0] b,
    output [7:0] result,
    output       carry_out
);

    reg [3:0] shifted;
    
    always @(*) begin
        case (b[1:0])  // Use lower 2 bits for shift amount
            2'b00: shifted = a;
            2'b01: shifted = a >> 1;
            2'b10: shifted = a >> 2;
            2'b11: shifted = a >> 3;
        endcase
    end
    
    assign result = {4'b0, shifted};
    assign carry_out = 1'b0;

endmodule
