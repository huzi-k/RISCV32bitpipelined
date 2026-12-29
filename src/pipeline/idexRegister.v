module idex(
input wire clk,
input wire reset,
input flush,
input [31:0] PC,
input [31:0] PC4,
input [31:0] rs1Data,
input [31:0] rs2Data,
input [4:0] rd,
input [4:0] rs1,
input [4:0] rs2,
input [31:0] imm,
input [2:0] func3,

input Asel,
input Bsel,
input [3:0] ALUsel,
input BrUN,
input branch,
input jump,
input MemRW,
input RegWEn,
input [1:0] WBsel,

output reg [31:0] StoredPC,
output reg [31:0] StoredPC4,
output reg [31:0] Storedrs1Data,
output reg [31:0] Storedrs2Data,
output reg [4:0] Storedrd,
output reg [4:0] Storedrs1,
output reg [4:0] Storedrs2,
output reg [31:0] Storedimm,
output reg [2:0] Storedfunc3,

output reg StoredAsel,
output reg StoredBsel,
output reg [3:0] StoredALUsel,
output reg StoredBrUN,
output reg Storedbranch,
output reg Storedjump,
output reg StoredMemRW,
output reg StoredRegWEn,
output reg [1:0] StoredWBsel
);

always @(posedge clk or posedge reset) begin
if (reset)begin
StoredPC<=32'd0;
StoredPC4<=32'd0;
Storedrs1Data<=32'd0;
Storedrs2Data<=32'd0;
Storedrd<=5'd0;
Storedrs1<=5'd0;
Storedrs2<=5'd0;
Storedimm<=32'd0;
Storedfunc3<=3'd0;

StoredAsel<=1'd0;
StoredBsel<=1'd0;
StoredALUsel<=4'd0;
StoredBrUN<=1'd0;
Storedbranch<=1'd0;
Storedjump<=1'd0;
StoredMemRW<=1'd0;
StoredRegWEn<=1'd0;
StoredWBsel<=2'd0;
end
else if (flush) begin
StoredPC<=32'd0;
StoredPC4<=32'd0;
Storedrs1Data<=32'd0;
Storedrs2Data<=32'd0;
Storedrd<=5'd0;
Storedrs1<=5'd0;
Storedrs2<=5'd0;
Storedimm<=32'd0;
Storedfunc3<=3'd0;

StoredAsel<=1'd0;
StoredBsel<=1'd0;
StoredALUsel<=4'd0;
StoredBrUN<=1'd0;
Storedbranch<=1'd0;
Storedjump<=1'd0;
StoredMemRW<=1'd0;
StoredRegWEn<=1'd0;
StoredWBsel<=2'd0;
end
else begin

StoredPC<=PC;
StoredPC4<=PC4;
Storedrs1Data<=rs1Data;
Storedrs2Data<=rs2Data;
Storedrd<=rd;
Storedrs1<=rs1;
Storedrs2<=rs2;
Storedimm<=imm;
Storedfunc3<=func3;

StoredAsel<=Asel;
StoredBsel<=Bsel;
StoredALUsel<=ALUsel;
StoredBrUN<=BrUN;
Storedbranch<=branch;
Storedjump<=jump;
StoredMemRW<=MemRW;
StoredRegWEn<=RegWEn;
StoredWBsel<=WBsel;
end
end
endmodule


