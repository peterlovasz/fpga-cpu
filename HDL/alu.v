module alu (
    input [15:0] rso,        // Operand from source register 1
    input [15:0] rto,        // Operand from source register 2 or immediate value
    input [15:0] imm,        // Immediate value for I-type instructions
    input InstrType,         // Instruction type signal (1 for I-type, 0 for R-type)
    input [12:0] shift,      // Shift amount for shift operations
    input [3:0] opcode,      // Opcode to determine the ALU function
    
    output reg [15:0] result, // Result of the ALU operation
    output reg [0:0] branch,  // Branch flag indicating if a branch should be taken
    output reg [15:0] address // Calculated memory address for load/store instructions
);

    // Operand selector: chooses between rto (register) and imm (immediate) based on InstrType
    reg [15:0] operand_a;

    // ALU operations
    always @(*) begin
        // Select operand for operations: immediate if InstrType = 1, else rto
        operand_a <= InstrType ? imm : rto;

        case(opcode)
            4'b0000: begin
                result = 16'b0;
                address = rso + imm;       // Load word (lw): calculate address
                branch = 1'b0;
            end
            4'b0001: begin
                result = 16'b0;
                address = rso + imm;       // Store word (sw): calculate address
                branch = 1'b0;
            end
            4'b0010: begin
                result = $signed(operand_a) * $signed(rso); // Multiply signed integers
                address = 16'b0;
                branch = 1'b0;
            end
            4'b0011: begin
                result = $signed(operand_a) + $signed(rso); // Add signed values
                address = 16'b0;
                branch = 1'b0;
            end
            4'b0100: begin
                result = $signed(operand_a) + $signed(rso); // Add immediate (addi)
                address = 16'b0;
                branch = 1'b0;
            end
            4'b0101: begin
                result = $signed(rso) >> shift;             // Shift right (shr)
                address = 16'b0;
                branch = 1'b0;
            end
            4'b0110: begin
                result = $signed(rso) << shift;             // Shift left (shl)
                address = 16'b0;
                branch = 1'b0;
            end
            4'b1000: begin
                branch = (operand_a == rso) ? 1'b1 : 1'b0;  // Branch if equal (beq)
                address = 16'b0;
                result = 16'b0;
            end
            4'b1001: begin
                branch = (operand_a != rso) ? 1'b1 : 1'b0;  // Branch if not equal (bneq)
                address = 16'b0;
                result = 16'b0;
            end
            4'b1010: begin
                result = operand_a | rso;                   // Logical OR
                address = 16'b0;
                branch = 1'b0;
            end
            4'b1011: begin
                result = operand_a & rso;                   // Logical AND
                address = 16'b0;
                branch = 1'b0;
            end
            4'b1100: begin
                result = operand_a ^ rso;                   // Logical XOR
                address = 16'b0;
                branch = 1'b0;
            end
            4'b1101: begin
                result = ~rso;                              // Logical NOT
                address = 16'b0;
                branch = 1'b0;
            end
            4'b1110: begin
                result = 16'b0;                             // No operation (nop)
                address = 16'b0;
                branch = 1'b0;
            end
            4'b1111: begin
                result = 16'b0;                             // Wait for debug
                address = 16'b0;
                branch = 1'b0;
            end
            default: begin
                result = 16'b0;                             // Default case: clear outputs
                address = 16'b0;
                branch = 1'b0;
            end
        endcase
    end
 
endmodule
