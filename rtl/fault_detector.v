module fault_detector(input clk,reset_n,detect,output reg fault);
always @(posedge clk) if(!reset_n) fault<=0; else if(detect) fault<=1;
endmodule
