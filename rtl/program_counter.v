module program_counter(input clk,reset_n,advance,jump,input [3:0] target,output reg [3:0] pc);
always @(posedge clk) if(!reset_n) pc<=0; else if(advance) pc<=jump?target:pc+4'd1;
endmodule
