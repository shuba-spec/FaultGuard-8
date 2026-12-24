# FaultGuard-8 Architecture

## Datapath

- 8-bit accumulator with parity
- Four 8-bit registers with individual parity
- Shared 8-bit ALU
- 4-bit program counter
- 8-bit instruction register

## Instruction Interface

Instructions are supplied externally using
serial_in and serial_valid.

Eight valid bits are shifted into the instruction
register, most significant bit first.

instruction_ready indicates a complete instruction.
Execution consumes the instruction and clears
the ready state.

The program counter tracks sequential execution
and jump targets. The external instruction source
must supply the appropriate instruction stream.
There is no internal instruction-fetch memory
connected to the active processor top level.

## Control

A two-phase control unit coordinates execution.
Reset is synchronous and active low.

HALT stops execution until reset.

## Fault Detection

The accumulator and register file store parity
alongside their data.

Accumulator parity is monitored continuously.
Selected register parity is checked when an
instruction reads that register.

Invalid register operands also trigger fault
detection.

Fault injection flips accumulator bit zero
without updating its stored parity.

Detected faults block execution and latch the
fault output until reset.

The halted output indicates either a HALT
instruction or a detected fault.

Parity detects odd-bit storage corruption,
not every possible hardware fault.

## Architectural Scope

The active processor does not implement RAM,
UART, interrupts or the RISC-V ISA.

The program_rom module is retained as historical
prototype source and is not instantiated by
faultguard8_top.
