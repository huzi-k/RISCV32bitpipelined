module control_unit (
    input      [31:0] Inst,
    input             BrEq,
    input             BrLT,
    output reg        PCSel,
    output reg [2:0]  ImmSel,
    output reg        RegWEn,
    output reg        BrUn,
    output reg        Asel,
    output reg        Bsel,
    output reg [3:0]  ALUSel,
    output reg        MemRW,
    output reg [1:0]  WBSel,
    output reg 	      jump,
    output reg        branch
);

    wire [6:0] opcode = Inst[6:0];
    wire [2:0] funct3 = Inst[14:12];
    wire       i30    = Inst[30];

    localparam OP_R     = 7'b0110011;
    localparam OP_I     = 7'b0010011;
    localparam OP_LOAD  = 7'b0000011;
    localparam OP_STORE = 7'b0100011;
    localparam OP_BR    = 7'b1100011;
    localparam OP_JAL   = 7'b1101111;
    localparam OP_JALR  = 7'b1100111;
    localparam OP_LUI   = 7'b0110111;
    localparam OP_AUIPC = 7'b0010111;

    localparam IMM_I = 3'b000, IMM_S = 3'b001, IMM_B = 3'b010,
               IMM_U = 3'b011, IMM_J = 3'b100;

    localparam ALU_ADD  = 4'b0000, ALU_SUB = 4'b0001, ALU_SLL  = 4'b0010,
               ALU_SLT  = 4'b0011, ALU_SLTU = 4'b0100, ALU_XOR = 4'b0101,
               ALU_SRL  = 4'b0110, ALU_SRA = 4'b0111, ALU_OR   = 4'b1000,
               ALU_AND  = 4'b1001, ALU_BSEL = 4'b1010;

    localparam WB_MEM = 2'b00, WB_ALU = 2'b01, WB_PC4 = 2'b10;

    reg [3:0] alu_op;
    always @(*) begin
        case (funct3)
            3'b000: alu_op = (opcode == OP_R && i30) ? ALU_SUB : ALU_ADD;
            3'b001: alu_op = ALU_SLL;
            3'b010: alu_op = ALU_SLT;
            3'b011: alu_op = ALU_SLTU;
            3'b100: alu_op = ALU_XOR;
            3'b101: alu_op = i30 ? ALU_SRA : ALU_SRL;
            3'b110: alu_op = ALU_OR;
            3'b111: alu_op = ALU_AND;
        endcase
    end

    reg br_taken;
    always @(*) begin
        case (funct3)
            3'b000:  br_taken = BrEq;
            3'b001:  br_taken = ~BrEq;
            3'b100:  br_taken = BrLT;
            3'b101:  br_taken = ~BrLT;
            3'b110:  br_taken = BrLT;
            3'b111:  br_taken = ~BrLT;
            default: br_taken = 1'b0;
        endcase
    end

    always @(*) begin
        PCSel  = 1'b0;
        ImmSel = IMM_I;
        RegWEn = 1'b0;
        BrUn   = funct3[1];
        Asel   = 1'b0;
        Bsel   = 1'b0;
        ALUSel = ALU_ADD;
        MemRW  = 1'b0;
        WBSel  = WB_ALU;
	branch = 1'b0;
	jump = 1'b0;

        case (opcode)
            OP_R: begin
                RegWEn = 1'b1;
                ALUSel = alu_op;
                WBSel  = WB_ALU;
            end
            OP_I: begin
                ImmSel = IMM_I;
                RegWEn = 1'b1;
                Bsel   = 1'b1;
                ALUSel = alu_op;
                WBSel  = WB_ALU;
            end
            OP_LOAD: begin
                ImmSel = IMM_I;
                RegWEn = 1'b1;
                Bsel   = 1'b1;
                WBSel  = WB_MEM;
            end
            OP_STORE: begin
                ImmSel = IMM_S;
                Bsel   = 1'b1;
                MemRW  = 1'b1;

            end
            OP_BR: begin
                PCSel  = br_taken;
                ImmSel = IMM_B;
                Asel   = 1'b1;
                Bsel   = 1'b1;
		branch = 1'b1;
            end
            OP_JAL: begin
                PCSel  = 1'b1;
                ImmSel = IMM_J;
                RegWEn = 1'b1;
                Asel   = 1'b1;
                Bsel   = 1'b1;
                WBSel  = WB_PC4;
		jump = 1'b1;
            end
            OP_JALR: begin
                PCSel  = 1'b1;
                ImmSel = IMM_I;
                RegWEn = 1'b1;
                Bsel   = 1'b1;
                WBSel  = WB_PC4;
		jump = 1'b1;
            end
            OP_LUI: begin
                ImmSel = IMM_U;
                RegWEn = 1'b1;
                Bsel   = 1'b1;
                ALUSel = ALU_BSEL;
                WBSel  = WB_ALU;
            end
            OP_AUIPC: begin
                ImmSel = IMM_U;
                RegWEn = 1'b1;
                Asel   = 1'b1;
                Bsel   = 1'b1;
                WBSel  = WB_ALU;
            end
            default: ;
        endcase
    end

endmodule

