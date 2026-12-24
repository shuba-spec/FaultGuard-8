module faultguard8_top(
    input clk,
    input reset_n,
    input fault_inject,
    input serial_in,
    input serial_valid,
    output [3:0] pc,
    output instruction_ready,
    output reg [7:0] data_out,
    output fault,
    output halted
);

wire [3:0] op, operand;
wire [7:0] instruction, a, b, y;
wire uses_reg, illegal, acc_bad, reg_bad;
wire execute, stopped;

wire detect = acc_bad |
              (instruction_ready &&
              ((uses_reg && op != 3 && reg_bad) |
              illegal));

wire blocked = fault | detect |
               fault_inject | !instruction_ready;

wire aw = execute &&
          (op == 1 || op == 2 ||
          (op >= 4 && op <= 11));

wire [7:0] next_a =
    op == 1 ? {4'b0, operand} :
    op == 2 ? b : y;

wire jump = op == 12 ||
            (op == 13 && a == 0);

program_counter u_pc(
    clk, reset_n, execute && op != 15,
    jump, operand, pc
);

serial_instruction u_serial(
    clk, reset_n, serial_in,
    serial_valid, execute,
    instruction, instruction_ready
);

instruction_decoder u_dec(
    instruction, op, operand,
    uses_reg, illegal
);

register_file u_rf(
    clk, reset_n, execute && op == 3,
    operand[1:0], a, b, reg_bad
);

accumulator u_acc(
    clk, reset_n, aw,
    fault_inject && !fault &&
    !detect && !stopped,
    next_a, a, acc_bad
);

alu u_alu(op, a, b, y);

fault_detector u_fault(
    clk, reset_n, detect, fault
);

control_unit u_ctrl(
    clk, reset_n, blocked,
    op, execute, stopped
);

assign halted = stopped | fault;

always @(posedge clk)
    if (!reset_n)
        data_out <= 0;
    else if (execute && op == 14)
        data_out <= a;

endmodule
