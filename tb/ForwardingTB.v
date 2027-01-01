module pipeline_forwarding_tb;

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

        #1 $readmemh("programs/pipe_test_forwarding.hex", dut.u_imem.memory);

        #9;
        reset = 0;

        $display("cycle  PC(IF)    INST(ID)  ALU(EX)   ALU(MEM)  WB(WB)    rs1_EX rs2_EX rd_MEM rd_WB  FwdA FwdB");
        repeat (20) begin
            #10;
            $display("%4t   %h  %h  %h  %h  %h   x%-4d  x%-4d  x%-4d  x%-4d %b   %b",
                     $time/10, pc_IF, inst_ID, alu_EX, dut.alu_MEM, wb_WB,
                     dut.rs1_EX, dut.rs2_EX, dut.rd_MEM, dut.rd_WB,
                     dut.ForwardA, dut.ForwardB);
        end

        $display("");
        $display("x3  = %h  (expected 00000008)", dut.u_rf.registers[3]);
        $display("x4  = %h  (expected 00000020)", dut.u_rf.registers[4]);
        $display("x5  = %h  (expected 00000020)", dut.u_rf.registers[5]);
        $display("x6  = %h  (expected 00000028)", dut.u_rf.registers[6]);
        $display("x7  = %h  (expected 00000048)", dut.u_rf.registers[7]);
        $display("x8  = %h  (expected 00000000 - flushed)", dut.u_rf.registers[8]);
        $display("x10 = %h  (expected 0000000c - x0 not forwarded)", dut.u_rf.registers[10]);
        $display("DMEM[0x08] = %h  (expected 00000020)", dut.u_dmem.mem[2]);

        if (dut.u_rf.registers[3]  == 32'h00000008 &&
            dut.u_rf.registers[4]  == 32'h00000020 &&
            dut.u_rf.registers[5]  == 32'h00000020 &&
            dut.u_rf.registers[6]  == 32'h00000028 &&
            dut.u_rf.registers[7]  == 32'h00000048 &&
            dut.u_rf.registers[8]  == 32'h00000000 &&
            dut.u_rf.registers[10] == 32'h0000000C &&
            dut.u_dmem.mem[2]      == 32'h00000020)
            $display("TEST PASSED");
        else
            $display("TEST FAILED");

        $finish;
    end

endmodule