# FaultGuard-8

## Fault-Aware 8-bit Processor ASIC

FaultGuard-8 is a custom 8-bit processor designed
with hardware-level fault detection and execution
protection, implemented using the SCL CP8D
0.8 um CMOS technology.

The project covers digital ASIC development from
RTL design and functional verification through
logic synthesis, physical implementation,
engineering change orders (ECOs), and physical
verification.

## Key Features

- Custom 16-opcode instruction set
- 8-bit accumulator-based datapath
- Four 8-bit general-purpose registers
- Parity-protected accumulator and register file
- External serial instruction interface
- 4-bit program counter
- Two-phase instruction execution
- Arithmetic and logical operations
- Illegal register operand detection
- Hardware fault injection
- Sticky fault indication
- Fault-triggered execution halt

## Architecture

The processor receives 8-bit instructions through
a synchronous serial interface. Each instruction
contains a 4-bit opcode and a 4-bit operand.

Instructions are decoded and executed using a
shared ALU, accumulator, register file and
two-phase control unit.

Parity checks detect odd-bit storage corruption
in protected data. Detected faults inhibit
instruction execution and latch the fault status
until reset.

The processor implements a custom ISA and is
independent of the RISC-V architecture.

## ASIC Implementation

| Parameter | Specification |
|---|---|
| Process | SCL CP8D CMOS |
| Technology node | 800 nm |
| Die dimensions | 3 mm x 3 mm |
| Target frequency | 1 MHz |
| Package target | DIP-28 COB |
| Functional inputs | 5 |
| Functional outputs | 15 |
| Total pads | 28 |

## Development Flow

1. RTL architecture and Verilog implementation
2. Functional simulation
3. Logic synthesis and technology mapping
4. Floorplanning and power planning
5. Placement and routing
6. Clock network repair
7. Electrical and physical ECO optimization
8. Formal equivalence verification
9. Parasitic extraction and timing analysis
10. GDSII generation
11. Design rule checking (DRC)
12. Layout versus schematic verification (LVS)
13. Engineering deliverable preparation

## Verification Status

- RTL functional verification completed
- Logic synthesis and technology mapping completed
- Physical implementation completed
- Formal equivalence verification performed
- Full-chip DRC: zero reported violations
- Full-chip LVS: matching netlists
- Final engineering functional regression: 17/17 passed
- Multicorner engineering timing analysis performed
- Engineering deliverables prepared

Foundry-qualified parasitic extraction, final
manufacturing acceptance and tapeout approval
remain subject to review.

The project is not represented as fabricated or
silicon-validated.

## Tools and Technologies

- Verilog HDL
- Icarus Verilog
- Yosys
- OpenLane
- OpenROAD
- OpenSTA
- KLayout
- Magic
- Python
- Tcl
- Linux and Bash
- Git and GitHub

## Repository Structure

    rtl/          Processor RTL modules
    simulation/   Functional testbenches
    synthesis/    Generic synthesis script
    docs/         Architecture, ISA and pinout

## Running RTL Simulation

Requirements: Icarus Verilog and Bash.

    bash simulation/run_regression.sh

## Running Generic Synthesis

Requirements: Yosys.

    yosys -s synthesis/synth.ys

## Fault Detection Limitations

Parity detects odd-bit corruption in protected
storage. It does not guarantee detection of
even-bit corruption or all combinational,
control-path and physical faults.

FaultGuard-8 provides fault detection and
execution protection rather than automatic
fault correction.

## Post-Silicon Validation Roadmap

- Power and reset validation
- Serial instruction interface testing
- Instruction set validation
- Arithmetic and logical operation testing
- Fault injection and detection testing
- Execution halt and reset recovery testing
- Frequency and power characterization

## Repository Scope

Proprietary PDK resources, fabrication layouts,
foundry materials and generated implementation
databases are excluded from this repository.

## Author

Shubaa Sri S V

Digital ASIC Design | RTL Design |
Functional Verification | Physical Design
