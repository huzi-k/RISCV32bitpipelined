module ifid(
input wire clk,
input wire reset,
input [31:0] StoredInst,
input [31:0] StoredPC,

output reg [31:0] inst,
output reg [31:0] PC
);

always @(posedge clk or posedge reset) begin
if(reset) begin
inst<= 32'h00000013;
PC<=32'd0;
end
else begin
inst<=StoredInst;
PC<=StoredPC;	
end
end

endmodule 

	
