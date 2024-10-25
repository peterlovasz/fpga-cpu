module register_file (
    input [4:0] rd,          // address of destination register
    input [4:0] rs,          // address of source register 1
    input [4:0] rt,          // address of source register 2
    input clk,               // Clock signal
    input [15:0] writeData,  // Data to be written to the register
    input InstrType,         // Instruction type signal (R or I type)
    input [0:0] rd_enable,   // Enable signal for register write operation
    input [3:0] opcode,      // Opcode to determine instruction type
    input [15:0] data_out,   // Data to be written in special cases
    
    output reg [15:0] rso,   // Output for source register 2
    output reg [15:0] rto,   // Output for source register 1
    output reg [15:0] data_in // Output used to hold data for specific operations
);

    // Register file: 32 registers, each 16 bits wide
    reg [15:0] registers [0:31];
    
    // Initialize all registers to 0 at the start
    integer i;
    initial begin
        for (i = 0; i < 32; i = i + 1) begin
            registers[i] = 16'b0;  
        end
    end

    // Write logic:
    always @(posedge clk) begin
        if (rd != 0 && rd_enable == 1 && opcode != 4'b0000) begin
            registers[rd] <= writeData;  // Write writeData to register rd if rd is not zero because that register always hold 0 value
        end 
        else if (rd != 0 && rd_enable == 1 && opcode == 4'b0000) begin
            registers[rd] <= data_out;   // Write data_out to register rd if opcode is lw
        end
    end

    // Read logic:
    always @(*) begin
        if (opcode == 4'b1000 || opcode == 4'b1001) begin  // For load word (lw), branch if equal (beq), or branch not equal (bneq)
            rto <= registers[rd];      // Set rto to register rd value
            data_in <= 16'b0;          // Clear data_in for these operations
        end
        else if (opcode == 4'b0001) begin
            data_in <= registers[rd];  // For a store word, set data_in to rd register value
            rto <= 16'b0;              // Clear rto for this operation
        end
        else begin
            rto <= registers[rt];      // Default case: set rto to register rt value
            data_in <= 16'b0;          // Clear data_in in default case
        end

        rso <= registers[rs];          // Always set rso to register rs value
    end

endmodule
