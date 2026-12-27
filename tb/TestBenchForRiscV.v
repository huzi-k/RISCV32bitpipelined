module riscv_tb;

    reg clk;
    reg reset;
    wire [31:0] pc, inst, alu, wb;

    riscv_top dut (
        .clk(clk),
        .reset(reset),
        .pc(pc),
        .inst(inst),
        .alu(alu),
        .wb(wb)
    );

    always #5 clk = ~clk;

    initial begin
        clk   = 0;
        reset = 1;
        #10;
        reset = 0;

        $display("PC        INST      ALU       WB");
        repeat (8) begin
            #10;
            $display("%h  %h  %h  %h", pc, inst, alu, wb);
        end

        $display("");
        $display("x1 = %h  (expected 0000000c)", dut.u_rf.registers[1]);
        $display("x2 = %h  (expected 00000004)", dut.u_rf.registers[2]);
        $display("x3 = %h  (expected 00000008)", dut.u_rf.registers[3]);
        $display("x4 = %h  (expected 00000020)", dut.u_rf.registers[4]);
        $display("x5 = %h  (expected 00000020)", dut.u_rf.registers[5]);
        $display("x6 = %h  (expected 00000000)", dut.u_rf.registers[6]);
        $display("DMEM[0x08] = %h  (expected 00000020)", dut.u_dmem.mem[2]);

        if (dut.u_rf.registers[1] == 32'h0000000C &&
            dut.u_rf.registers[2] == 32'h00000004 &&
            dut.u_rf.registers[3] == 32'h00000008 &&
            dut.u_rf.registers[4] == 32'h00000020 &&
            dut.u_rf.registers[5] == 32'h00000020 &&
            dut.u_rf.registers[6] == 32'h00000000 &&
            dut.u_dmem.mem[2]     == 32'h00000020)
            $display("TEST PASSED");
        else
            $display("TEST FAILED");

        $finish;
    end

endmodule