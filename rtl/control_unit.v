module control_unit(input clk,reset_n,blocked,input [3:0] op,output execute,output reg stopped);
reg phase;
assign execute=phase && !blocked && !stopped;
always @(posedge clk) begin
if(!reset_n) begin phase<=0;stopped<=0;end
else if(!blocked && !stopped) begin
phase<=!phase;
if(execute && op==15) stopped<=1;
end
end
endmodule
