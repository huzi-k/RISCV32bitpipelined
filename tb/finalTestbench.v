module pipeline_full_tb;

    reg clk;
    reg reset;
    wire [31:0] pc_IF, inst_ID, alu_EX, wb_WB;

    pipeline_path dut (
        .clk(clk),
        .reset(reset),
        .pc_IF(pc_IF),
        .inst_ID(inst_ID),
        .alu_EX(alu_EX),
        .wb_WB(wb_WB)
    );

    always #5 clk = ~clk;

    initial begin
        clk   = 0;
        reset = 1;

        #1 $readmemh("programs/pipe_test_loaduse_full.hex", dut.u_imem.memory);

        #9;
        reset = 0;

        $display("                                                       |  HAZARD UNIT        |  FORWARDING UNIT                          |");
        $display("cycle  PC(IF)    INST(ID)  ALU(EX)   ALU(MEM)  WB(WB)    | rs1_ID rs2_ID rd_EX | rs1_EX rs2_EX rd_MEM rd_WB  FwdA FwdB  | stall flush");
        repeat (26) begin
            #10;
            $display("%4t   %h  %h  %h  %h  %h  | x%-4d  x%-4d  x%-3d | x%-4d  x%-4d  x%-4d  x%-4d %b   %b    |   %b     %b",
                     $time/10, pc_IF, inst_ID, alu_EX, dut.alu_MEM, wb_WB,
                     dut.rs1_ID, dut.rs2_ID, dut.rd_EX,
                     dut.rs1_EX, dut.rs2_EX, dut.rd_MEM, dut.rd_WB,
                     dut.ForwardA, dut.ForwardB,
                     dut.stall, dut.PCSel_EX);
        end

        $display("");
        $display("x3  = %h", dut.u_rf.registers[3]);
        $display("x4  = %h", dut.u_rf.registers[4]);
        $display("x5  = %h", dut.u_rf.registers[5]);
        $display("x6  = %h", dut.u_rf.registers[6]);
        $display("x7  = %h", dut.u_rf.registers[7]);
        $display("x8  = %h", dut.u_rf.registers[8]);
        $display("DMEM[0x08] = %h", dut.u_dmem.mem[2]);
        $display("DMEM[0x0C] = %h", dut.u_dmem.mem[3]);

        $finish;
    end

endmodule
