// Top-Level 4-bit ALU Module
// Integrates all operation modules and performs operation selection
// Author: Competition Submission
// Date: November 2025

module alu_top (
    input  [3:0] a,           // First operand
    input  [3:0] b,           // Second operand
    input  [3:0] opcode,      // Operation selector (4-bit for 16 operations)
    output reg [7:0] result,  // 8-bit result
    output reg carry_out      // Carry/overflow flag
);

    // Wire declarations for all operation outputs
    wire [7:0] add_result, sub_result, mul_result, div_result;
    wire [7:0] and_result, or_result, xor_result, not_result;
    wire [7:0] shl_result, shr_result, cmp_result, inc_result;
    wire [7:0] dec_result, nand_result, par_result;
    
    wire add_carry, sub_carry, mul_carry, div_carry;
    wire and_carry, or_carry, xor_carry, not_carry;
    wire shl_carry, shr_carry, cmp_carry, inc_carry;
    wire dec_carry, nand_carry, par_carry;

    // Instantiate all operation modules
    
    // Basic Arithmetic Operations
    add add_inst (
        .a(a),
        .b(b),
        .result(add_result),
        .carry_out(add_carry)
    );
    
    sub sub_inst (
        .a(a),
        .b(b),
        .result(sub_result),
        .carry_out(sub_carry)
    );
    
    mul mul_inst (
        .a(a),
        .b(b),
        .result(mul_result),
        .carry_out(mul_carry)
    );
    
    div div_inst (
        .a(a),
        .b(b),
        .result(div_result),
        .carry_out(div_carry)
    );
    
    // Logical Operations
    logic_and and_inst (
        .a(a),
        .b(b),
        .result(and_result),
        .carry_out(and_carry)
    );
    
    logic_or or_inst (
        .a(a),
        .b(b),
        .result(or_result),
        .carry_out(or_carry)
    );
    
    logic_xor xor_inst (
        .a(a),
        .b(b),
        .result(xor_result),
        .carry_out(xor_carry)
    );
    
    logic_not not_inst (
        .a(a),
        .b(b),
        .result(not_result),
        .carry_out(not_carry)
    );
    
    logic_nand nand_inst (
        .a(a),
        .b(b),
        .result(nand_result),
        .carry_out(nand_carry)
    );
    
    // Shift Operations
    shift_left shl_inst (
        .a(a),
        .b(b),
        .result(shl_result),
        .carry_out(shl_carry)
    );
    
    shift_right shr_inst (
        .a(a),
        .b(b),
        .result(shr_result),
        .carry_out(shr_carry)
    );
    
    // Comparison and Special Operations
    comparator cmp_inst (
        .a(a),
        .b(b),
        .result(cmp_result),
        .carry_out(cmp_carry)
    );
    
    increment inc_inst (
        .a(a),
        .b(b),
        .result(inc_result),
        .carry_out(inc_carry)
    );
    
    decrement dec_inst (
        .a(a),
        .b(b),
        .result(dec_result),
        .carry_out(dec_carry)
    );
    
    parity par_inst (
        .a(a),
        .b(b),
        .result(par_result),
        .carry_out(par_carry)
    );
    
    // Operation selection using opcode (4-bit allows 16 operations)
    always @(*) begin
        case (opcode)
            4'b0000: begin  // ADD
                result = add_result;
                carry_out = add_carry;
            end
            4'b0001: begin  // SUB
                result = sub_result;
                carry_out = sub_carry;
            end
            4'b0010: begin  // MUL
                result = mul_result;
                carry_out = mul_carry;
            end
            4'b0011: begin  // DIV
                result = div_result;
                carry_out = div_carry;
            end
            4'b0100: begin  // AND
                result = and_result;
                carry_out = and_carry;
            end
            4'b0101: begin  // OR
                result = or_result;
                carry_out = or_carry;
            end
            4'b0110: begin  // XOR
                result = xor_result;
                carry_out = xor_carry;
            end
            4'b0111: begin  // NOT
                result = not_result;
                carry_out = not_carry;
            end
            4'b1000: begin  // SHL (Shift Left)
                result = shl_result;
                carry_out = shl_carry;
            end
            4'b1001: begin  // SHR (Shift Right)
                result = shr_result;
                carry_out = shr_carry;
            end
            4'b1010: begin  // CMP (Compare)
                result = cmp_result;
                carry_out = cmp_carry;
            end
            4'b1011: begin  // INC (Increment)
                result = inc_result;
                carry_out = inc_carry;
            end
            4'b1100: begin  // DEC (Decrement)
                result = dec_result;
                carry_out = dec_carry;
            end
            4'b1101: begin  // NAND
                result = nand_result;
                carry_out = nand_carry;
            end
            4'b1110: begin  // PARITY
                result = par_result;
                carry_out = par_carry;
            end
            default: begin  // Default case
                result = 8'b0;
                carry_out = 1'b0;
            end
        endcase
    end

endmodule
