
module pipeline_path (
input clk,
input reset,
output wire [31:0] pc_IF,
output wire [31:0] inst_ID,
output wire [31:0] alu_EX,
output wire  [31:0] wb_WB
);

// IF Stage
wire [31:0] pc4_IF, next_pc_IF, inst_IF;
//ID Stage
wire [31:0] pc_ID, pc4_ID, rs1d_ID, rs2d_ID, imm_ID;
wire [4:0] rd_ID, rs1_ID,rs2_ID;
wire [2:0] funct3_ID, ImmSel_ID;
wire [3:0] ALUSel_ID;
wire [1:0] WBSel_ID;
wire Asel_ID,Bsel_ID,BrUn_ID,branch_ID,jump_ID,MemRW_ID, RegWEn_ID;
wire stall;

//EX Stage

wire [31:0] pc_EX, pc4_EX, rs1d_EX, rs2d_EX, imm_EX,aluA_EX,aluB_EX;
wire [4:0] rd_EX,rs1_EX,rs2_EX;
wire [2:0] funct3_EX;
wire Asel_EX, Bsel_EX, BrUn_EX, branch_EX, jump_EX, MemRW_EX, RegWEn_EX;
wire [3:0] ALUSel_EX;
wire [1:0] WBSel_EX;
wire BrEq_EX, BrLT_EX,PCSel_EX;
reg br_taken_EX;

//MEM Stage
wire [31:0] alu_MEM, rs2d_MEM,pc4_MEM,mem_MEM;
wire [4:0] rd_MEM;
wire [2:0] funct3_MEM;
wire MemRW_MEM, RegWEn_MEM;
wire [1:0] WBSel_MEM;

// WB Stage
wire [31:0] alu_WB,mem_WB,pc4_WB;
wire [4:0] rd_WB;
wire RegWEn_WB;
wire [1:0] WBSel_WB;




// Initlizing Starting with IF Stage
pc32bit u_pc (
.clk(clk),
.reset(reset),
.next_pc(stall? pc_IF : next_pc_IF),
.pc_out(pc_IF)
);

pc_adder u_pc_adder (
.pc(pc_IF),
.pc4(pc4_IF)
);

pc_mux u_pc_mux (
.pc4(pc4_IF),
.target(alu_EX),
.PCSel(PCSel_EX),  // using the EX stage values 
.next_pc(next_pc_IF)
);

intrucmem32bit u_imem (
.addr(pc_IF),
.instruction(inst_IF)
);

ifid u_ifid(
.clk(clk),
.reset(reset),
.flush(PCSel_EX),
.stall(stall),
.PC(pc_IF),
.inst (inst_IF),
.StoredInst(inst_ID),
.StoredPC(pc_ID)
);

// ID Stage
assign rd_ID = inst_ID[11:7];
assign funct3_ID = inst_ID[14:12];
assign rs1_ID = inst_ID[19:15];
assign rs2_ID = inst_ID[24:20];
assign pc4_ID = pc_ID+32'd4;

control_unit u_ctrl (
.Inst(inst_ID),
.BrEq(1'b0),
.BrLT(1'b0),
.PCSel(),
.ImmSel(ImmSel_ID),
.RegWEn(RegWEn_ID),
.BrUn(BrUn_ID),
.Asel(Asel_ID),
.Bsel(Bsel_ID),
.ALUSel(ALUSel_ID),
.MemRW(MemRW_ID),
.WBSel(WBSel_ID),
.jump(jump_ID),
.branch(branch_ID)
);

registerfile u_rf (
.clk(clk),
.RegWEn(RegWEn_WB),  // writing from the WB stage
.AddrA(rs1_ID),
.AddrB(rs2_ID),
.AddrD(rd_WB), // using rd from the WB stage making sure correct WB
.DataD(wb_WB),
.DataA(rs1d_ID),
.DataB(rs2d_ID)
);

immgen u_immgen (
.Inst(inst_ID),
.ImmSel(ImmSel_ID),
.Imm(imm_ID)
);

idex u_idex (
.clk(clk),
.reset(reset),
.flush(PCSel_EX|stall),
.PC(pc_ID),
.PC4(pc4_ID),
.rs1Data(rs1d_ID),
.rs2Data(rs2d_ID),
.rd(rd_ID),
.rs1(rs1_ID),
.rs2(rs2_ID),
.imm(imm_ID),
.func3(funct3_ID),
.Asel(Asel_ID),
.Bsel(Bsel_ID),
.ALUsel(ALUSel_ID),
.BrUN(BrUn_ID),
.branch(branch_ID),
.jump(jump_ID),
.MemRW(MemRW_ID),
.RegWEn(RegWEn_ID),
.WBsel(WBSel_ID),
.StoredPC(pc_EX),
.StoredPC4(pc4_EX),
.Storedrs1Data(rs1d_EX),
.Storedrs2Data(rs2d_EX),
.Storedrd(rd_EX),
.Storedrs1(rs1_EX),
.Storedrs2(rs2_EX),
.Storedimm(imm_EX),
.Storedfunc3(funct3_EX),
.StoredAsel(Asel_EX),
.StoredBsel(Bsel_EX),
.StoredALUsel(ALUSel_EX),
.StoredBrUN(BrUn_EX),
.Storedbranch(branch_EX),
.Storedjump(jump_EX),
.StoredMemRW(MemRW_EX),
.StoredRegWEn(RegWEn_EX),
.StoredWBsel(WBSel_EX)
);

//HAZARD CONTROL UNIT FOR LOADS
hazardunit u_hazard (
.rs1_ID(rs1_ID),
.rs2_ID(rs2_ID),
.rd_EX(rd_EX),
.RegWEn_EX(RegWEn_EX),
.WBSel_EX(WBSel_EX),
.stall(stall)
);


//EX Stage

// HERE WE ADD FORWARDING WIRES
wire [1:0] ForwardA, ForwardB;
wire [31:0] fwd_MEM;
reg [31:0] rs1f_EX, rs2f_EX;

branch_comparator u_brcomp (
.DataA(rs1f_EX),
.DataB(rs2f_EX),
.BrUn(BrUn_EX),
.BrEq(BrEq_EX),
.BrLT(BrLT_EX)
);

mux_alu_a u_amux (
.DataA(rs1f_EX),
.PC(pc_EX),
.ASel(Asel_EX),
.A(aluA_EX)
);

mux_alu_b u_bmux (
.DataB(rs2f_EX),
.Imm(imm_EX),
.BSel(Bsel_EX),
.B(aluB_EX)
);

alu32bit u_alu (
.A(aluA_EX),
.B(aluB_EX),
.ALUSel(ALUSel_EX),
.result(alu_EX)
);

// branch condition
always @(*) begin
case (funct3_EX)
3'b000:  br_taken_EX = BrEq_EX;    // BEQ
3'b001:  br_taken_EX = ~BrEq_EX;   // BNE
3'b100:  br_taken_EX = BrLT_EX;    // BLT
3'b101:  br_taken_EX = ~BrLT_EX;   // BGE
3'b110:  br_taken_EX = BrLT_EX;    // BLTU
3'b111:  br_taken_EX = ~BrLT_EX;   // BGEU
default: br_taken_EX = 1'b0;
endcase
end

assign PCSel_EX = jump_EX | (branch_EX & br_taken_EX);

exmem u_exmem (
.clk(clk),
.reset(reset),
.ALUresult(alu_EX),
.rs2Data(rs2f_EX),
.PC4(pc4_EX),
.rd(rd_EX),
.func3(funct3_EX),
.MemRW(MemRW_EX),
.RegWEn(RegWEn_EX),
.WBsel(WBSel_EX),
.StoredALUresult(alu_MEM),
.StoredPC4(pc4_MEM),
.Storedrs2Data(rs2d_MEM),
.Storedrd(rd_MEM),
.Storedfunc3(funct3_MEM),
.StoredMemRW(MemRW_MEM),
.StoredRegWEn(RegWEn_MEM),
.StoredWBsel(WBSel_MEM)
);

//MEM Stage

data_memory u_dmem (
.clk(clk),
.MemRW(MemRW_MEM),
.addr(alu_MEM),
.DataW(rs2d_MEM),
.funct3(funct3_MEM),
.DataR(mem_MEM)
);


//FORAWRDING
assign fwd_MEM = (WBSel_MEM == 2'b10) ? pc4_MEM : alu_MEM;

forwarding_unit u_fwd (
.rs1_EX(rs1_EX),
.rs2_EX(rs2_EX),
.rd_MEM(rd_MEM),
.RegWEn_MEM(RegWEn_MEM),
.rd_WB(rd_WB),
.RegWEn_WB(RegWEn_WB),
.ForwardA(ForwardA),
.ForwardB(ForwardB)
);

always @(*) begin
case (ForwardA)
2'b10: rs1f_EX = fwd_MEM;
2'b01: rs1f_EX = wb_WB;
default: rs1f_EX = rs1d_EX;
endcase
case (ForwardB)
2'b10: rs2f_EX = fwd_MEM;
2'b01: rs2f_EX = wb_WB;
default: rs2f_EX = rs2d_EX;
endcase
end

memwb u_memwb (
.clk(clk),
.reset(reset),
.ALUresult(alu_MEM),
.DataR(mem_MEM),
.PC4(pc4_MEM),
.rd(rd_MEM),
.RegWEn(RegWEn_MEM),
.WBsel(WBSel_MEM),
.StoredALUresult(alu_WB),
.StoredPC4(pc4_WB),
.StoredDataR(mem_WB),
.Storedrd(rd_WB),
.StoredRegWEn(RegWEn_WB),
.StoredWBsel(WBSel_WB)
);

//WB Stage

mux_writeback u_wbmux (
.mem(mem_WB),
.ALUResult(alu_WB),
.PC4(pc4_WB),
.WBSel(WBSel_WB),
.WB(wb_WB)
);

endmodule
