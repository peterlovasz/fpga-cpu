# 16-bit CPU Datapath (Verilog)

This repo contains the Verilog code for the datapath of a 16-bit single-cycle CPU. It was built for an FPGA board as part of the Digital Hardware Project (Group 14). The full CPU runs at 50 MHz and uses 32-bit instructions inspired by MIPS.

This repo only includes the three datapath modules. It does not include the controller, instruction memory, memory map, debugger, or I/O units.

## Included Modules

- **`datapath`**: The top-level module in this repo. It connects the register file and the ALU. It takes register addresses, control signals, the clock, immediate values, shift values, and data from memory (`data_out`). It outputs a `branch` flag, a memory `address`, and data to write to memory (`data_in`).
- **`register_file`**: Holds 32 registers, each 16 bits wide. All registers start at 0, and register 0 always stays 0. Writes happen on the positive clock edge when `rd_enable` is 1 and `rd` is not 0. For `lw`, it saves `data_out` from memory. For other instructions, it saves the result from the ALU.
- **`alu`**: Runs math, logic, shift, compare, and address tasks based on the 4-bit `opcode`. It sets `operand_a` to `imm` when `InstrType` is 1, and to `rto` when `InstrType` is 0.

## ALU Opcodes

| Opcode | Instruction | Action |
| :--- | :--- | :--- |
| `0000` | `lw` | Calculates memory address (`rso + imm`) |
| `0001` | `sw` | Calculates memory address (`rso + imm`) |
| `0010` | `mult` | Signed multiply (`operand_a * rso`) |
| `0011` | `add` | Signed add (`operand_a + rso`) |
| `0100` | `addi` | Signed add with immediate (`operand_a + rso`) |
| `0101` | `shr` | Shift right (`rso >> shift`) |
| `0110` | `shl` | Shift left (`rso << shift`) |
| `1000` | `beq` | Sets `branch` to 1 if `operand_a == rso` |
| `1001` | `bneq` | Sets `branch` to 1 if `operand_a != rso` |
| `1010` | `or` | Bitwise OR (`operand_a \| rso`) |
| `1011` | `and` | Bitwise AND (`operand_a & rso`) |
| `1100` | `xor` | Bitwise XOR (`operand_a ^ rso`) |
| `1101` | `not` | Bitwise NOT (`~rso`) |
| `1110` | `nop` | No operation (outputs 0) |
| `1111` | Wait for debug | Outputs 0 |

Opcode `0111` (`j`) is not handled in the ALU. The controller handles unconditional jumps directly.

## How Register Reads Work

- `rso` always reads from register `rs`.
- For `beq` and `bneq`, `rto` reads from register `rd`.
- For `sw`, `data_in` reads from register `rd`.
- For all other opcodes, `rto` reads from register `rt`.

## About the Full Project

In the complete FPGA system, this datapath ran programs written for the CPU's custom instruction set. The team tested it with a Taylor series program for `e^x` and a two-player Pong game using a PS/2 keyboard and a VGA screen.

## Authors (Group 14)

- T.B. Schoonhoven (s3246647)
- P.A. Lovász (s3184668)
- J.N. Zwerver (s2850400)
- L. van Velzen (s3273474)
