
module riscv_top (
    input clk,
    input reset,
    output [31:0] pc,
    output [31:0] inst,
    output [31:0] alu,
    output [31:0] wb
);

    wire [31:0] pc4, next_pc;
    wire [31:0] rs1d, rs2d, imm;
    wire [31:0] aluA, aluB;
    wire [31:0] mem;

    wire PCSel, RegWEn, BrUn, Asel, Bsel, MemRW;
    wire [2:0]  ImmSel;
    wire [3:0]  ALUSel;
    wire [1:0]  WBSel;
    wire BrEq, BrLT;

    wire [4:0]  rd = inst[11:7];
    wire [2:0]  funct3 = inst[14:12];
    wire [4:0]  rs1    = inst[19:15];
    wire [4:0]  rs2    = inst[24:20];

    pc32bit u_pc (
        .clk(clk),
        .reset(reset),
        .next_pc(next_pc),
        .pc_out(pc)
    );

    pc_adder u_pc_adder (
        .pc(pc),
        .pc4(pc4)
    );

    pc_mux u_pc_mux (
        .pc4(pc4),
        .target(alu),
        .PCSel(PCSel),
        .next_pc(next_pc)
    );

    intrucmem32bit u_imem (
        .addr(pc),
        .instruction(inst)
    );

    control_unit u_ctrl (
        .Inst(inst),
        .BrEq(BrEq),
        .BrLT(BrLT),
        .PCSel(PCSel),
        .ImmSel(ImmSel),
        .RegWEn(RegWEn),
        .BrUn(BrUn),
        .Asel(Asel),
        .Bsel(Bsel),
        .ALUSel(ALUSel),
        .MemRW(MemRW),
        .WBSel(WBSel)
    );

    registerfile u_rf (
        .clk(clk),
        .RegWEn(RegWEn),
        .AddrA(rs1),
        .AddrB(rs2),
        .AddrD(rd),
        .DataD(wb),
        .DataA(rs1d),
        .DataB(rs2d)
    );

    immgen u_immgen (
        .Inst(inst),
        .ImmSel(ImmSel),
        .Imm(imm)
    );

    branch_comparator u_brcomp (
        .DataA(rs1d),
        .DataB(rs2d),
        .BrUn(BrUn),
        .BrEq(BrEq),
        .BrLT(BrLT)
    );

    mux_alu_a u_amux (
        .DataA(rs1d),
        .PC(pc),
        .ASel(Asel),
        .A(aluA)
    );

    mux_alu_b u_bmux (
        .DataB(rs2d),
        .Imm(imm),
        .BSel(Bsel),
        .B(aluB)
    );

    alu32bit u_alu (
        .A(aluA),
        .B(aluB),
        .ALUSel(ALUSel),
        .result(alu)
    );

    data_memory u_dmem (
        .clk(clk),
        .MemRW(MemRW),
        .addr(alu),
        .DataW(rs2d),
        .funct3(funct3),
        .DataR(mem)
    );

    mux_writeback u_wbmux (
        .mem(mem),
        .ALUResult(alu),
        .PC4(pc4),
        .WBSel(WBSel),
        .WB(wb)
    );

endmodule