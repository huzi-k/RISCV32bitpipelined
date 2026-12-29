module forwarding_unit(
input[4:0] rs1_EX,
input [4:0] rs2_EX,
input [4:0] rd_MEM,
input RegWEn_MEM,
input [4:0] rd_WB,
input RegWEn_WB,
output reg [1:0] ForwardA,
output reg [1:0] ForwardB
);

//00 no forward
//10 forward from EX/MEM
//01 forward from MEM/WB

always @(*) begin
//rs1

if(RegWEn_MEM && rd_MEM != 5'd0 && rd_MEM== rs1_EX)
ForwardA = 2'b10;
else if (RegWEn_WB && rd_WB != 5'd0 && rd_WB == rs1_EX)
ForwardA = 2'b01;
else
ForwardA = 2'b00;
//rs2
if(RegWEn_MEM && rd_MEM != 5'd0 && rd_MEM== rs2_EX)
ForwardB = 2'b10;
else if (RegWEn_WB && rd_WB != 5'd0 && rd_WB == rs2_EX)
ForwardB = 2'b01;
else
ForwardB = 2'b00;
end
endmodule 


