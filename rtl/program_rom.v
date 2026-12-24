module program_rom(input [3:0] addr,output reg [7:0] instruction);
always @* begin
case(addr)
0:instruction=8'h15; 1:instruction=8'h30; 2:instruction=8'h13; 3:instruction=8'h40; 4:instruction=8'hE0; 5:instruction=8'hC5; default:instruction=8'hF0;
endcase
end
endmodule
