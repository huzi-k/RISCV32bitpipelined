module data_memory_tb;

    reg         clk;
    reg         MemRW;
    reg  [31:0] addr;
    reg  [31:0] DataW;
    reg  [2:0]  funct3;
    wire [31:0] DataR;

    data_memory dut (
        .clk(clk),
        .MemRW(MemRW),
        .addr(addr),
        .DataW(DataW),
        .funct3(funct3),
        .DataR(DataR)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;

        MemRW = 1; addr = 32'h14; DataW = 32'hDEADBEEF; funct3 = 3'b010;
        #10;
        MemRW = 0;
        $display("SW  0x14 <- DEADBEEF");

        funct3 = 3'b010; #10; $display("LW  0x14 = %h  (expected deadbeef)", DataR);
        funct3 = 3'b000; #10; $display("LB  0x14 = %h  (expected ffffffef)", DataR);
        funct3 = 3'b100; #10; $display("LBU 0x14 = %h  (expected 000000ef)", DataR);
        funct3 = 3'b001; #10; $display("LH  0x14 = %h  (expected ffffbeef)", DataR);

        MemRW = 1; addr = 32'h15; DataW = 32'h000000AA; funct3 = 3'b000;
        #10;
        MemRW = 0;
        $display("SB  0x15 <- AA");

        addr = 32'h14; funct3 = 3'b010; #10;
        $display("LW  0x14 = %h  (expected deadaaef)", DataR);

        $finish;
    end

endmodule
