// Comprehensive Testbench for 4-bit ALU
// Tests all operations with multiple test cases
// Generates VCD waveform file for analysis

`timescale 1ns / 1ps

module alu_tb;

    // Testbench signals
    reg [3:0] a;
    reg [3:0] b;
    reg [3:0] opcode;
    wire [7:0] result;
    wire carry_out;
    
    // Test counters
    integer test_count;
    integer pass_count;
    integer fail_count;
    
    // Instantiate the ALU
    alu_top uut (
        .a(a),
        .b(b),
        .opcode(opcode),
        .result(result),
        .carry_out(carry_out)
    );
    
    // Operation name for display
    reg [80*8:1] op_name;
    
    // Task to display test results
    task display_result;
        input [80*8:1] operation;
        input [3:0] operand_a;
        input [3:0] operand_b;
        input [7:0] expected;
        input expected_carry;
        begin
            test_count = test_count + 1;
            if (result === expected && carry_out === expected_carry) begin
                $display("[PASS] %0s: A=%d, B=%d => Result=%d, Carry=%b", 
                         operation, operand_a, operand_b, result, carry_out);
                pass_count = pass_count + 1;
            end else begin
                $display("[FAIL] %0s: A=%d, B=%d => Expected=%d, Got=%d, Expected_Carry=%b, Got_Carry=%b",
                         operation, operand_a, operand_b, expected, result, expected_carry, carry_out);
                fail_count = fail_count + 1;
            end
        end
    endtask
    
    // Main test sequence
    initial begin
        // Initialize
        test_count = 0;
        pass_count = 0;
        fail_count = 0;
        a = 0;
        b = 0;
        opcode = 0;
        
        // Generate VCD file for waveform viewing
        $dumpfile("alu_waveform.vcd");
        $dumpvars(0, alu_tb);
        
        $display("\n========================================");
        $display("  4-BIT ALU COMPREHENSIVE TESTBENCH");
        $display("========================================\n");
        
        // Wait for initial setup
        #10;
        
        // ==================== TEST ADDITION ====================
        $display("\n--- Testing ADDITION (Opcode: 0000) ---");
        opcode = 4'b0000;
        
        a = 4'd3; b = 4'd5; #10;
        display_result("ADD", a, b, 8'd8, 1'b0);
        
        a = 4'd15; b = 4'd1; #10;
        display_result("ADD", a, b, 8'd0, 1'b1);  // Overflow
        
        a = 4'd7; b = 4'd8; #10;
        display_result("ADD", a, b, 8'd15, 1'b0);
        
        a = 4'd0; b = 4'd0; #10;
        display_result("ADD", a, b, 8'd0, 1'b0);
        
        // ==================== TEST SUBTRACTION ====================
        $display("\n--- Testing SUBTRACTION (Opcode: 0001) ---");
        opcode = 4'b0001;
        
        a = 4'd10; b = 4'd5; #10;
        display_result("SUB", a, b, 8'd5, 1'b0);
        
        a = 4'd5; b = 4'd10; #10;
        display_result("SUB", a, b, 8'd11, 1'b1);  // Borrow (underflow)
        
        a = 4'd15; b = 4'd15; #10;
        display_result("SUB", a, b, 8'd0, 1'b0);
        
        a = 4'd0; b = 4'd1; #10;
        display_result("SUB", a, b, 8'd15, 1'b1);
        
        // ==================== TEST MULTIPLICATION ====================
        $display("\n--- Testing MULTIPLICATION (Opcode: 0010) ---");
        opcode = 4'b0010;
        
        a = 4'd3; b = 4'd4; #10;
        display_result("MUL", a, b, 8'd12, 1'b0);
        
        a = 4'd15; b = 4'd15; #10;
        display_result("MUL", a, b, 8'd225, 1'b1);  // Overflow
        
        a = 4'd7; b = 4'd2; #10;
        display_result("MUL", a, b, 8'd14, 1'b0);
        
        a = 4'd0; b = 4'd10; #10;
        display_result("MUL", a, b, 8'd0, 1'b0);
        
        // ==================== TEST DIVISION ====================
        $display("\n--- Testing DIVISION (Opcode: 0011) ---");
        opcode = 4'b0011;
        
        a = 4'd10; b = 4'd3; #10;
        display_result("DIV", a, b, 8'b00010011, 1'b0);  // Q=3, R=1
        
        a = 4'd15; b = 4'd4; #10;
        display_result("DIV", a, b, 8'b00110011, 1'b0);  // Q=3, R=3
        
        a = 4'd7; b = 4'd2; #10;
        display_result("DIV", a, b, 8'b00010011, 1'b0);  // Q=3, R=1
        
        a = 4'd10; b = 4'd0; #10;
        display_result("DIV", a, b, 8'd0, 1'b1);  // Division by zero
        
        // ==================== TEST BITWISE AND ====================
        $display("\n--- Testing BITWISE AND (Opcode: 0100) ---");
        opcode = 4'b0100;
        
        a = 4'b1010; b = 4'b1100; #10;
        display_result("AND", a, b, 8'b00001000, 1'b0);
        
        a = 4'b1111; b = 4'b0000; #10;
        display_result("AND", a, b, 8'b00000000, 1'b0);
        
        a = 4'b1111; b = 4'b1111; #10;
        display_result("AND", a, b, 8'b00001111, 1'b0);
        
        // ==================== TEST BITWISE OR ====================
        $display("\n--- Testing BITWISE OR (Opcode: 0101) ---");
        opcode = 4'b0101;
        
        a = 4'b1010; b = 4'b0101; #10;
        display_result("OR", a, b, 8'b00001111, 1'b0);
        
        a = 4'b1100; b = 4'b0011; #10;
        display_result("OR", a, b, 8'b00001111, 1'b0);
        
        a = 4'b0000; b = 4'b0000; #10;
        display_result("OR", a, b, 8'b00000000, 1'b0);
        
        // ==================== TEST BITWISE XOR ====================
        $display("\n--- Testing BITWISE XOR (Opcode: 0110) ---");
        opcode = 4'b0110;
        
        a = 4'b1010; b = 4'b1100; #10;
        display_result("XOR", a, b, 8'b00000110, 1'b0);
        
        a = 4'b1111; b = 4'b1111; #10;
        display_result("XOR", a, b, 8'b00000000, 1'b0);
        
        a = 4'b1010; b = 4'b0101; #10;
        display_result("XOR", a, b, 8'b00001111, 1'b0);
        
        // ==================== TEST BITWISE NOT ====================
        $display("\n--- Testing BITWISE NOT (Opcode: 0111) ---");
        opcode = 4'b0111;
        
        a = 4'b1010; b = 4'b0000; #10;
        display_result("NOT", a, b, 8'b00000101, 1'b0);
        
        a = 4'b1111; b = 4'b0000; #10;
        display_result("NOT", a, b, 8'b00000000, 1'b0);
        
        a = 4'b0000; b = 4'b0000; #10;
        display_result("NOT", a, b, 8'b00001111, 1'b0);
        
        // ==================== TEST SHIFT LEFT ====================
        $display("\n--- Testing SHIFT LEFT (Opcode: 1000) ---");
        opcode = 4'b1000;
        
        a = 4'b0011; b = 4'd1; #10;
        display_result("SHL", a, b, 8'b00000110, 1'b0);
        
        a = 4'b0001; b = 4'd2; #10;
        display_result("SHL", a, b, 8'b00000100, 1'b0);
        
        a = 4'b1000; b = 4'd1; #10;
        display_result("SHL", a, b, 8'b00010000, 1'b1);  // Overflow
        
        // ==================== TEST SHIFT RIGHT ====================
        $display("\n--- Testing SHIFT RIGHT (Opcode: 1001) ---");
        opcode = 4'b1001;
        
        a = 4'b1100; b = 4'd1; #10;
        display_result("SHR", a, b, 8'b00000110, 1'b0);
        
        a = 4'b1000; b = 4'd2; #10;
        display_result("SHR", a, b, 8'b00000010, 1'b0);
        
        a = 4'b0001; b = 4'd1; #10;
        display_result("SHR", a, b, 8'b00000000, 1'b0);
        
        // ==================== TEST COMPARATOR ====================
        $display("\n--- Testing COMPARATOR (Opcode: 1010) ---");
        opcode = 4'b1010;
        
        a = 4'd10; b = 4'd5; #10;
        display_result("CMP", a, b, 8'b00001000, 1'b0);  // A > B
        
        a = 4'd5; b = 4'd5; #10;
        display_result("CMP", a, b, 8'b00000100, 1'b1);  // A == B
        
        a = 4'd3; b = 4'd7; #10;
        display_result("CMP", a, b, 8'b00000010, 1'b0);  // A < B
        
        a = 4'd0; b = 4'd5; #10;
        display_result("CMP", a, b, 8'b00000011, 1'b0);  // A < B and zero
        
        // ==================== TEST INCREMENT ====================
        $display("\n--- Testing INCREMENT (Opcode: 1011) ---");
        opcode = 4'b1011;
        
        a = 4'd5; b = 4'd0; #10;
        display_result("INC", a, b, 8'd6, 1'b0);
        
        a = 4'd15; b = 4'd0; #10;
        display_result("INC", a, b, 8'd0, 1'b1);  // Overflow
        
        a = 4'd0; b = 4'd0; #10;
        display_result("INC", a, b, 8'd1, 1'b0);
        
        // ==================== TEST DECREMENT ====================
        $display("\n--- Testing DECREMENT (Opcode: 1100) ---");
        opcode = 4'b1100;
        
        a = 4'd5; b = 4'd0; #10;
        display_result("DEC", a, b, 8'd4, 1'b0);
        
        a = 4'd0; b = 4'd0; #10;
        display_result("DEC", a, b, 8'd15, 1'b1);  // Underflow
        
        a = 4'd10; b = 4'd0; #10;
        display_result("DEC", a, b, 8'd9, 1'b0);
        
        // ==================== TEST NAND ====================
        $display("\n--- Testing NAND (Opcode: 1101) ---");
        opcode = 4'b1101;
        
        a = 4'b1010; b = 4'b1100; #10;
        display_result("NAND", a, b, 8'b00000111, 1'b0);
        
        a = 4'b1111; b = 4'b1111; #10;
        display_result("NAND", a, b, 8'b00000000, 1'b0);
        
        a = 4'b0000; b = 4'b1111; #10;
        display_result("NAND", a, b, 8'b00001111, 1'b0);
        
        // ==================== TEST PARITY ====================
        $display("\n--- Testing PARITY (Opcode: 1110) ---");
        opcode = 4'b1110;
        
        a = 4'b0011; b = 4'd0; #10;
        display_result("PARITY", a, b, 8'b00000011, 1'b0);  // Even parity
        
        a = 4'b0111; b = 4'd0; #10;
        display_result("PARITY", a, b, 8'b00010111, 1'b1);  // Odd parity
        
        a = 4'b1111; b = 4'd0; #10;
        display_result("PARITY", a, b, 8'b00001111, 1'b0);  // Even parity
        
        // ==================== SUMMARY ====================
        #50;
        $display("\n========================================");
        $display("  TEST SUMMARY");
        $display("========================================");
        $display("Total Tests: %0d", test_count);
        $display("Passed:      %0d", pass_count);
        $display("Failed:      %0d", fail_count);
        $display("Success Rate: %0d%%", (pass_count * 100) / test_count);
        $display("========================================\n");
        
        // Finish simulation
        $finish;
    end

endmodule
