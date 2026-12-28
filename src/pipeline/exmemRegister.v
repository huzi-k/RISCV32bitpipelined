module exmem(
input wire clk,
input wire reset,
input [31:0] ALUresult,
input [31:0] rs2Data,
input [31:0] PC4,
input [4:0] rd,
input [2:0] func3,

input MemRW,
input RegWEn,
input [1:0] WBsel,

output reg [31:0] StoredALUresult,
output reg [31:0] StoredPC4,
output reg [31:0] Storedrs2Data,
output reg [4:0] Storedrd,
output reg [2:0] Storedfunc3,

output reg StoredMemRW,
output reg StoredRegWEn,
output reg [1:0] StoredWBsel
);

always @(posedge clk or posedge reset) begin
if (reset)begin
StoredALUresult<=32'd0;
StoredPC4<=32'd0;
Storedrs2Data<=32'd0;
Storedrd<=5'd0;
Storedfunc3<=3'd0;


StoredMemRW<=1'd0;
StoredRegWEn<=1'd0;
StoredWBsel<=2'd0;
end
else begin

StoredALUresult<=ALUresult;
StoredPC4<=PC4;
Storedrs2Data<=rs2Data;
Storedrd<=rd;
Storedfunc3<=func3;


StoredMemRW<=MemRW;
StoredRegWEn<=RegWEn;
StoredWBsel<=WBsel;
end
end
endmodule

