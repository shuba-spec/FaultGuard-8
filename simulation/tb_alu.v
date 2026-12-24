module tb_alu;
reg [3:0] op; reg [7:0] a,b; wire [7:0] y; reg [7:0] expected; integer i,j,k;
alu dut(op,a,b,y);
initial begin
for(k=4;k<=11;k=k+1) for(i=0;i<256;i=i+1) for(j=0;j<256;j=j+1) begin
op=k;a=i;b=j;
case(k)
4:expected=i+j;5:expected=i-j;6:expected=i&j;7:expected=i|j;8:expected=i^j;9:expected=~i;10:expected=i*2;11:expected=i/2;
endcase
#1;if(y!==expected) $fatal(1,"ALU mismatch");
end
$display("PASS: exhaustive ALU operations");$finish;
end
endmodule
