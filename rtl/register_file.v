module register_file(input clk,reset_n,we,input [1:0] addr,input [7:0] d,output [7:0] q,output bad);
reg [8:0] r[0:3]; integer i;
always @(posedge clk) begin
if(!reset_n) for(i=0;i<4;i=i+1) r[i]<=0;
else if(we) r[addr]<={^d,d};
end
assign q=r[addr][7:0]; assign bad=^r[addr];
endmodule
