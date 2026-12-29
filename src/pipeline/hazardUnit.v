module hazardunit(
input [4:0] rs1_ID,
input [4:0] rs2_ID,
input [4:0] rd_EX,
input RegWEn_EX,
input [1:0] WBSel_EX,
output reg stall
);

always@(*) begin
if( RegWEn_EX && WBSel_EX == 2'b00 && rd_EX != 5'd0&& (rd_EX==rs1_ID || rd_EX == rs2_ID))
stall = 1'b1;
else
stall = 1'b0;
end
endmodule 