# FaultGuard-8 Logical Pinout

## Functional Inputs

| Signal | Width | Description |
|---|---:|---|
| clk | 1 | System clock |
| reset_n | 1 | Synchronous active-low reset |
| fault_inject | 1 | Accumulator fault injection |
| serial_in | 1 | Serial instruction data |
| serial_valid | 1 | Serial input validity |

## Functional Outputs

| Signal | Width | Description |
|---|---:|---|
| pc | 4 | Program counter |
| instruction_ready | 1 | Complete instruction available |
| data_out | 8 | Processor output data |
| fault | 1 | Latched fault indication |
| halted | 1 | Processor halted |

## Physical Interface

- Package target: DIP-28 COB
- Functional inputs: 5
- Functional outputs: 15
- Unused input pads: 4
- VDD pads: 2
- Ground pads: 2
- Total pads: 28

Detailed fabrication-specific pad assignments
are maintained separately in the engineering
deliverables.
