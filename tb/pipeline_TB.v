module riscv_pipeline_tb;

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

        #1 $readmemh("programs/pipe_test_nops.hex", dut.u_imem.memory);

        #9;
        reset = 0;

        $display("cycle  PC(IF)    INST(ID)  ALU(EX)   WB(WB)");
        repeat (20) begin
            #10;
            $display("%4t   %h  %h  %h  %h", $time/10, pc_IF, inst_ID, alu_EX, wb_WB);
        end

        $display("");
        $display("x1 = %h  (expected 0000000c)", dut.u_rf.registers[1]);
        $display("x2 = %h  (expected 00000004)", dut.u_rf.registers[2]);
        $display("x3 = %h  (expected 00000008)", dut.u_rf.registers[3]);
        $display("x4 = %h  (expected 00000020)", dut.u_rf.registers[4]);
        $display("x5 = %h  (expected 00000020)", dut.u_rf.registers[5]);
        $display("DMEM[0x08] = %h  (expected 00000020)", dut.u_dmem.mem[2]);

        if (dut.u_rf.registers[1] == 32'h0000000C &&
            dut.u_rf.registers[2] == 32'h00000004 &&
            dut.u_rf.registers[3] == 32'h00000008 &&
            dut.u_rf.registers[4] == 32'h00000020 &&
            dut.u_rf.registers[5] == 32'h00000020 &&
            dut.u_dmem.mem[2]     == 32'h00000020)
            $display("TEST PASSED");
        else
            $display("TEST FAILED");

        $finish;
    end

endmodule
