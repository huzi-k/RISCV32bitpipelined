module control_unit_tb;

    reg  [31:0] Inst;
    reg         BrEq, BrLT;
    wire        PCSel, RegWEn, BrUn, Asel, Bsel, MemRW;
    wire [2:0]  ImmSel;
    wire [3:0]  ALUSel;
    wire [1:0]  WBSel;

    control_unit dut (
        .Inst(Inst), .BrEq(BrEq), .BrLT(BrLT),
        .PCSel(PCSel), .ImmSel(ImmSel), .RegWEn(RegWEn), .BrUn(BrUn),
        .Asel(Asel), .Bsel(Bsel), .ALUSel(ALUSel), .MemRW(MemRW), .WBSel(WBSel)
    );

    initial begin
        BrEq = 0; BrLT = 0;

        Inst = 32'h00C00093; #10;   // addi x1, x0, 12
        $display("addi: RegWEn=%b Bsel=%b ALUSel=%b WBSel=%b", RegWEn, Bsel, ALUSel, WBSel);

        Inst = 32'h402081B3; #10;   // sub x3, x1, x2
        $display("sub : RegWEn=%b Bsel=%b ALUSel=%b WBSel=%b", RegWEn, Bsel, ALUSel, WBSel);

        Inst = 32'h00402423; #10;   // sw x4, 8(x0)
        $display("sw  : RegWEn=%b MemRW=%b ImmSel=%b", RegWEn, MemRW, ImmSel);

        Inst = 32'h00802283; #10;   // lw x5, 8(x0)
        $display("lw  : RegWEn=%b MemRW=%b WBSel=%b", RegWEn, MemRW, WBSel);

        Inst = 32'h00519463; BrEq = 0; #10;   // bne x3, x5, 8 (values not equal)
        $display("bne : PCSel=%b ImmSel=%b Asel=%b", PCSel, ImmSel, Asel);

        $finish;
    end

endmodule
