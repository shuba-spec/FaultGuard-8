`timescale 1ns/1ps

module tb_cpu;

reg clk=0, reset_n=0, fault_inject=0;
reg serial_in=0, serial_valid=0;

wire [3:0] pc;
wire instruction_ready;
wire [7:0] data_out;
wire fault, halted;

faultguard8_top dut(
    .clk(clk),
    .reset_n(reset_n),
    .fault_inject(fault_inject),
    .serial_in(serial_in),
    .serial_valid(serial_valid),
    .pc(pc),
    .instruction_ready(instruction_ready),
    .data_out(data_out),
    .fault(fault),
    .halted(halted)
);

always #5 clk=~clk;

task reset_cpu;
begin
    @(negedge clk);
    reset_n=0;
    serial_valid=0;
    fault_inject=0;
    repeat(2) @(negedge clk);
    reset_n=1;
end
endtask

task send_instruction;
input [7:0] instr;
integer i;
begin
    @(negedge clk);
    for(i=7;i>=0;i=i-1) begin
        serial_in=instr[i];
        serial_valid=1;
        @(negedge clk);
    end
    serial_valid=0;

    if(instruction_ready!==1)
        $fatal(1,"Serial reception failed");

    repeat(3) @(negedge clk);
end
endtask

task check_output;
input [7:0] expected;
begin
    send_instruction(8'hE0);
    if(data_out!==expected || fault!==0)
        $fatal(1,"Expected %h, got %h",
               expected,data_out);
end
endtask

initial begin

    reset_cpu;

    send_instruction(8'h00);
    if(pc!==1) $fatal(1,"NOP failed");
    $display("PASS: NOP");

    send_instruction(8'h15);
    check_output(8'h05);
    $display("PASS: LDI and OUT");

    send_instruction(8'h30);
    send_instruction(8'h13);
    send_instruction(8'h20);
    check_output(8'h05);
    $display("PASS: STORE and LOAD");

    send_instruction(8'h13);
    send_instruction(8'h40);
    check_output(8'h08);
    $display("PASS: ADD");

    send_instruction(8'h50);
    check_output(8'h03);
    $display("PASS: SUB");

    send_instruction(8'h60);
    check_output(8'h01);
    $display("PASS: AND");

    send_instruction(8'h70);
    check_output(8'h05);
    $display("PASS: OR");

    send_instruction(8'h80);
    check_output(8'h00);
    $display("PASS: XOR");

    send_instruction(8'h90);
    check_output(8'hFF);
    $display("PASS: NOT");

    send_instruction(8'hA0);
    check_output(8'hFE);
    $display("PASS: SHL");

    send_instruction(8'hB0);
    check_output(8'h7F);
    $display("PASS: SHR");

    send_instruction(8'hC5);
    if(pc!==5) $fatal(1,"JMP failed");
    $display("PASS: JMP");

    send_instruction(8'hD9);
    if(pc!==6) $fatal(1,"JZ not-taken failed");

    send_instruction(8'h10);
    send_instruction(8'hD9);
    if(pc!==9) $fatal(1,"JZ taken failed");
    $display("PASS: JZ taken and not taken");

    send_instruction(8'hF0);
    if(halted!==1 || fault!==0)
        $fatal(1,"HALT failed");
    $display("PASS: HALT");

    reset_cpu;
    send_instruction(8'h18);
    check_output(8'h08);

    @(negedge clk);
    fault_inject=1;
    @(negedge clk);
    fault_inject=0;

    repeat(3) @(negedge clk);

    if(fault!==1 || halted!==1 ||
       data_out!==8)
        $fatal(1,"Fault protection failed");

    $display("PASS: Parity fault and safe halt");

    reset_cpu;
    send_instruction(8'h17);
    check_output(8'h07);

    if(fault!==0 || halted!==0)
        $fatal(1,"Reset recovery failed");

    $display("PASS: Reset recovery");

    send_instruction(8'h24);
    if(fault!==1 || halted!==1)
        $fatal(1,"Illegal operand detection failed");

    $display("PASS: Illegal operand detection");

    $display("ALL CPU TESTS PASSED");
    $finish;
end

initial begin
    #100000;
    $fatal(1,"Simulation timeout");
end

endmodule
