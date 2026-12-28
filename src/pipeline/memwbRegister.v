module memwb(
input wire clk,
input wire reset,
input [31:0] ALUresult,
input [31:0] DataR,
input [31:0] PC4,
input [4:0] rd,

input RegWEn,
input [1:0] WBsel,

output reg [31:0] StoredALUresult,
output reg [31:0] StoredPC4,
output reg [31:0] StoredDataR,
output reg [4:0] Storedrd,

output reg StoredRegWEn,
output reg [1:0] StoredWBsel
);

always @(posedge clk or posedge reset) begin
if (reset)begin
StoredALUresult<=32'd0;
StoredPC4<=32'd0;
StoredDataR<=32'd0;
Storedrd<=5'd0;

StoredRegWEn<=1'd0;
StoredWBsel<=2'd0;
end
else begin

StoredALUresult<=ALUresult;
StoredPC4<=PC4;
StoredDataR<=DataR;
Storedrd<=rd;

StoredRegWEn<=RegWEn;
StoredWBsel<=WBsel;
end
end
endmodule

