module pc_mux (
    input  [31:0] pc4,
    input  [31:0] target,
    input         PCSel,
    output reg [31:0] next_pc
);
always @(*) begin
    if (PCSel == 1'b0)
        next_pc = pc4;
    else
        next_pc = {target[31:1], 1'b0};
end
endmodule

module pc32bit (
    input  clk,
    input  reset,
    input  [31:0] next_pc,
    output reg [31:0] pc_out
);
always @(posedge clk or posedge reset) begin
    if (reset)
        pc_out <= 32'd0;
    else
        pc_out <= next_pc;
end
endmodule

module pc_adder (
    input  [31:0] pc,
    output [31:0] pc4
);
assign pc4 = pc + 32'd4;
endmodule
