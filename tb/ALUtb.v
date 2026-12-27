module alu_tb;

    reg  [31:0] A, B;
    reg  [3:0]  ALUSel;
    wire [31:0] result;

    alu32bit dut (
        .A(A),
        .B(B),
        .ALUSel(ALUSel),
        .result(result)
    );

    initial begin
        A = 32'd10; B = 32'd3;
        $display("A = 10, B = 3");
        ALUSel = 4'b0000; #10; $display("ADD  = %h  (expected 0000000d)", result);
        ALUSel = 4'b0001; #10; $display("SUB  = %h  (expected 00000007)", result);
        ALUSel = 4'b0010; #10; $display("SLL  = %h  (expected 00000050)", result);
        ALUSel = 4'b0011; #10; $display("SLT  = %h  (expected 00000000)", result);
        ALUSel = 4'b0100; #10; $display("SLTU = %h  (expected 00000000)", result);
        ALUSel = 4'b0101; #10; $display("XOR  = %h  (expected 00000009)", result);
        ALUSel = 4'b0110; #10; $display("SRL  = %h  (expected 00000001)", result);
        ALUSel = 4'b0111; #10; $display("SRA  = %h  (expected 00000001)", result);
        ALUSel = 4'b1000; #10; $display("OR   = %h  (expected 0000000b)", result);
        ALUSel = 4'b1001; #10; $display("AND  = %h  (expected 00000002)", result);
        ALUSel = 4'b1010; #10; $display("BSEL = %h  (expected 00000003)", result);

        A = 32'hFFFFFFF0; B = 32'd4;
        $display("");
        $display("A = FFFFFFF0 (-16), B = 4");
        ALUSel = 4'b0011; #10; $display("SLT  = %h  (expected 00000001)", result);
        ALUSel = 4'b0100; #10; $display("SLTU = %h  (expected 00000000)", result);
        ALUSel = 4'b0110; #10; $display("SRL  = %h  (expected 0fffffff)", result);
        ALUSel = 4'b0111; #10; $display("SRA  = %h  (expected ffffffff)", result);

        $finish;
    end

endmodule
