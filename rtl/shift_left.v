// 4-bit Left Shift Module (Custom Operation)
// Performs left shift on operand A by B positions
// Innovative feature: Barrel shifter implementation

module shift_left (
    input  [3:0] a,
    input  [3:0] b,
    output [7:0] result,
    output       carry_out
);

    reg [7:0] shifted;
    
    always @(*) begin
        case (b[1:0])  // Use lower 2 bits for shift amount
            2'b00: shifted = {4'b0, a};
            2'b01: shifted = {3'b0, a, 1'b0};
            2'b10: shifted = {2'b0, a, 2'b0};
            2'b11: shifted = {1'b0, a, 3'b0};
        endcase
    end
    
    assign result = shifted;
    assign carry_out = shifted[7] | shifted[6] | shifted[5] | shifted[4];  // Any overflow beyond 4 bits

endmodule
