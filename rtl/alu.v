module alu(input [3:0] op,input [7:0] a,b,output reg [7:0] y);
always @* begin
case(op)
4: y=a+b; 5:y=a-b; 6:y=a&b; 7:y=a|b; 8:y=a^b; 9:y=~a; 10:y=a<<1; 11:y=a>>1; default:y=a;
endcase
end
endmodule
