module datapath (
    input [4:0] rd,            // Destination register address
    input [4:0] rs,            // Source register 1 address
    input [4:0] rt,            // Source register 2 address
    input clk,                 // Clock signal
    input [15:0] imm,          // 16-bit immediate value for ALU operations
    input InstrType,           // Instruction type signal (R-type or I-type) for ALU control
    input [12:0] shift,        // Shift amount for shift operations in ALU
    input [3:0] opcode,        // Opcode to determine ALU operation
    input [0:0] rd_enable,     // Enable signal for register file write
    input [15:0] data_out,     // Data output from memory for register write-back
    
    output [0:0] branch,       // Branch signal from ALU for conditional branching
    output [15:0] data_in,     // Data going to memory from register file
    output [15:0] address      // Memory address calculated by ALU
);

    // Internal connections
    wire [15:0] extended;      
    wire [15:0] reg_rso;       // Data from source register rs
    wire [15:0] reg_rto;       // Data from source register rt or immediate value
    wire [15:0] alu_output;    // Output result from ALU

    // Register File Instantiation
    register_file register_inst (
        .rd(rd),                // Destination register address
        .rs(rs),                // Source register 1 address
        .rt(rt),                // Source register 2 address
        .clk(clk),              // Clock signal
        .writeData(alu_output), // Data to be written back to destination register
        .InstrType(InstrType),  // Instruction type for selecting register or immediate
        .rd_enable(rd_enable),  // Write enable signal for register file
        .opcode(opcode),        // Opcode to control specific write operations
        .data_out(data_out),    // Data from memory to register for certain operations
        
        .rso(reg_rso),          // Output data of source register rs
        .rto(reg_rto),          // Output data of source register rt
        .data_in(data_in)       // Data input to memory from register
    );

    // ALU Instantiation
    alu alu_inst (
        .rso(reg_rso),          // Source operand from rs register
        .rto(reg_rto),          // Source operand from rt register or immediate
        .imm(imm),              // Immediate value passed to ALU
        .InstrType(InstrType),  // Selects between register and immediate for operand
        .shift(shift),          // Shift amount for ALU shift operations
        .opcode(opcode),        // Opcode for determining ALU operation
        .result(alu_output),    // Result output from ALU
        .branch(branch),        // Branch flag output from ALU for conditional branches
        .address(address)       // Calculated address output from ALU for memory operations
    );

endmodule
