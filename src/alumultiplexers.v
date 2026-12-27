module mux_alu_a (
    input  wire [31:0] DataA,
    input  wire [31:0] PC,
    input  wire        ASel,
    output reg  [31:0] A
);
always @(*) begin
    if (ASel == 1'b0)
        A = DataA;
    else
        A = PC;
end
endmodule


module mux_alu_b (
    input  wire [31:0] DataB,
    input  wire [31:0] Imm,
    input  wire        BSel,
    output reg  [31:0] B
);
always @(*) begin
    if (BSel == 1'b0)
        B = DataB;
    else
        B = Imm;
end
endmodule


module mux_writeback(
    input [31:0] mem,
    input [31:0] ALUResult,
    input [31:0] PC4,
    input [1:0] WBSel,
    output reg [31:0] WB);

always @(*) begin
    case (WBSel)
        2'b00:   WB = mem;
        2'b01:   WB = ALUResult;
        2'b10:   WB = PC4;
        default: WB = 32'b0;
    endcase
end
endmodule
