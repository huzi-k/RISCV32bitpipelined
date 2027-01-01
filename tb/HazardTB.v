module pipeline_hazardtb;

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

        #1 $readmemh("programs/pipe_test_loaduse.hex", dut.u_imem.memory);

        #9;
        reset = 0;

        $display("cycle  PC(IF)    INST(ID)  ALU(EX)   ALU(MEM)  WB(WB)    rs1_ID rs2_ID rd_EX  stall");
        repeat (12) begin
            #10;
            $display("%4t   %h  %h  %h  %h  %h   x%-4d  x%-4d  x%-4d  %b",
                     $time/10, pc_IF, inst_ID, alu_EX, dut.alu_MEM, wb_WB,
                     dut.rs1_ID, dut.rs2_ID, dut.rd_EX, dut.stall);
        end

        $display("");
        $display("x3 = %h  (expected 00000005)", dut.u_rf.registers[3]);
        $display("x4 = %h  (expected 0000000a, 0000000d means no stall)", dut.u_rf.registers[4]);

        if (dut.u_rf.registers[3] == 32'h00000005 &&
            dut.u_rf.registers[4] == 32'h0000000A)
            $display("TEST PASSED");
        else
            $display("TEST FAILED");

        $finish;
    end

endmodule
