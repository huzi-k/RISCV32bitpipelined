module imem_tb;

    reg  [31:0] addr;
    wire [31:0] instruction;

    intrucmem32bit dut (
        .addr(addr),
        .instruction(instruction)
    );

    initial begin
        $display("addr      instruction");

        addr = 32'h00; #10; $display("%h  %h", addr, instruction);
        addr = 32'h04; #10; $display("%h  %h", addr, instruction);
        addr = 32'h08; #10; $display("%h  %h", addr, instruction);
        addr = 32'h0C; #10; $display("%h  %h", addr, instruction);
        addr = 32'h10; #10; $display("%h  %h", addr, instruction);
        addr = 32'h14; #10; $display("%h  %h", addr, instruction);
        addr = 32'h18; #10; $display("%h  %h", addr, instruction);
        addr = 32'h1C; #10; $display("%h  %h", addr, instruction);

        $finish;
    end

endmodule
