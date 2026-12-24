module instruction_decoder(input [7:0] instruction,output [3:0] op,operand,output uses_reg,illegal);
assign op=instruction[7:4]; assign operand=instruction[3:0];
assign uses_reg=(op>=2 && op<=8);
assign illegal=uses_reg && (operand[3:2]!=0);
endmodule
