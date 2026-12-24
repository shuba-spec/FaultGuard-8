module accumulator(input clk,reset_n,we,inject,input [7:0] d,output reg [7:0] q,output bad);
reg p;
always @(posedge clk) begin
if(!reset_n) begin q<=0;p<=0;end
else if(inject) q<=q^8'h01;
else if(we) begin q<=d;p<=^d;end
end
assign bad=(^q)^p;
endmodule
