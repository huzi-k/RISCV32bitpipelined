module ifid(
input wire clk,
input wire reset,
input flush,
input stall,
input [31:0] inst,
input [31:0] PC,

output reg [31:0] StoredInst,
output reg [31:0] StoredPC
);

always @(posedge clk or posedge reset) begin
if(reset) begin
StoredInst<= 32'h00000013;
StoredPC<=32'd0;
end
else if(flush) begin
StoredInst<= 32'h00000013;
StoredPC<=32'd0;
end
else if (!stall) begin
StoredInst<=inst;
StoredPC<=PC;	
end
end

endmodule 

	
