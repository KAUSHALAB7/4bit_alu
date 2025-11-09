# 4-bit ALU (4bit_alu)

A small, modular 4-bit Arithmetic Logic Unit (ALU) that implements fifteen operations, a clean structural top-level, and a self-checking testbench. The design is written in Verilog and organized so each operation lives in its own module for clarity and easy testing.

## What this project does

- Accepts two unsigned 4-bit operands A and B (0–15)
- Executes one of fifteen operations selected by a 4-bit opcode
- Produces an 8-bit result (to avoid truncation, e.g., multiplication) and a single carry/status flag
- Runs entirely as combinational logic (no clock required); the top integrates submodules and multiplexes outputs

## Operation set (opcodes)

| Opcode | Operation      | Notes |
|-------:|----------------|-------|
| 0000   | ADD            | Carry=overflow beyond 4 bits |
| 0001   | SUB            | Carry=borrow (A < B) |
| 0010   | MUL            | Full 8-bit product |
| 0011   | DIV            | Result[7:4]=remainder, Result[3:0]=quotient; div-by-zero ⇒ result=0, Carry=1 |
| 0100   | AND            | Bitwise |
| 0101   | OR             | Bitwise |
| 0110   | XOR            | Bitwise |
| 0111   | NOT            | Bitwise NOT of A (B ignored) |
| 1000   | SHIFT LEFT     | Barrel shifter; shift by B[1:0]; Carry if bits shifted out |
| 1001   | SHIFT RIGHT    | Logical right shift by B[1:0] |
| 1010   | COMPARE        | Result[3]=A>B, [2]=A==B, [1]=A<B, [0]=A==0; Carry also set if A>B |
| 1011   | INCREMENT      | A+1; Carry on overflow (15+1→0) |
| 1100   | DECREMENT      | A−1; Carry on underflow (0−1→15) |
| 1101   | NAND           | Bitwise |
| 1110   | PARITY         | Result[0]=even parity of A |
| 1111   | Reserved       | For future extension |

A few quick examples:
- ADD: 5 + 3 = 8 (Carry=0)
- MUL: 7 × 4 = 28 (0x1C)
- DIV: 15 / 4 → quotient=3, remainder=3 → result=0x33
- SHIFT LEFT: A<<B[1:0], Carry if any bits leave the high end

## Architecture

The ALU is organized in three clean layers:

1) Operation modules (one file per operation)
- add.v, sub.v, mul.v, div.v
- logic_and.v, logic_or.v, logic_xor.v, logic_not.v, logic_nand.v
- shift_left.v, shift_right.v
- comparator.v, increment.v, decrement.v, parity.v

Each module has a consistent interface: 4-bit A/B inputs, 8-bit result, and 1-bit carry/status.

2) Top-level integration (`alu_top.v`)
- Instantiates all operation modules
- Lets them compute in parallel
- Selects the required output using a multiplexer driven by `opcode`
- Performs no arithmetic itself (purely structural)

3) Testbench (`testbench/alu_tb.v`)
- 50+ test cases
- Self-checking with clear PASS/FAIL outputs
- Generates a VCD waveform for inspection

## Design choices and assumptions

- Unsigned data path: A and B are 4-bit unsigned, result is 8-bit unsigned
- 8-bit result: prevents truncation for operations like multiply; also used to pack DIV remainder/quotient
- 4-bit opcode: leaves one opcode for future expansion
- Carry/status flag: meaning depends on operation (documented above)
- Combinational timing: outputs are available after propagation delay

Shift operations
- Only B[1:0] is used as shift amount (0–3)
- Logical right shift; left shift uses a small barrel shifter

Division by zero
- Returns result=0 and sets Carry=1

## How to build and run

The repository includes a makefile in `sim/` that compiles and runs the testbench.

```bash
cd 4bit_alu_yukti_chip_design/sim
make run
```

Inspect waveforms (generated VCD):

```bash
gtkwave alu_waveform.vcd
```

A reference waveform image is also included at the project root: `WAVEFORM.png`.

## Test coverage and results

- 50+ directed tests covering arithmetic, logic, shifts, compare, increment/decrement, parity
- Edge cases: 0 and 15 boundaries, overflow/underflow, divide-by-zero, zero/maximum shifts
- Last run: all tests passed

## Project structure

```
4bit_alu_yukti_chip_design/
├── README.md            # This document (merged)
├── REPORT.txt           # Original detailed report (kept for history)
├── features.txt         # Original opcode notes (kept for history)
├── WAVEFORM.png         # Example waveform screenshot
├── rtl/                 # All operation modules + alu_top.v
├── testbench/           # alu_tb.v
└── sim/                 # Makefile and generated files
```

## If you want to extend it

- Add signed arithmetic (two’s complement)
- Add rotate operations
- Add a small status register to hold multiple flags
- Parameterize width (e.g., 8-bit ALU) and generate from a template
- Pipeline for higher frequency targets

---

This README consolidates the original `features.txt` and `REPORT.txt` into a single, straightforward document while keeping the originals for reference.
