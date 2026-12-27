module data_memory (
    input             clk,
    input             MemRW,
    input      [31:0] addr,
    input      [31:0] DataW,
    input      [2:0]  funct3,
    output reg [31:0] DataR
);

    reg [31:0] mem [0:1023];

    wire [9:0]  waddr = addr[11:2];
    wire [1:0]  off   = addr[1:0];
    wire [31:0] word  = mem[waddr];

    integer i;
    initial begin
        for (i = 0; i < 1024; i = i + 1)
            mem[i] = 32'b0;
    end

    reg [7:0]  rbyte;
    reg [15:0] rhalf;

    always @(*) begin
        case (off)
            2'd0: rbyte = word[7:0];
            2'd1: rbyte = word[15:8];
            2'd2: rbyte = word[23:16];
            2'd3: rbyte = word[31:24];
        endcase

        rhalf = off[1] ? word[31:16] : word[15:0];

        case (funct3)
            3'b000:  DataR = {{24{rbyte[7]}}, rbyte};
            3'b001:  DataR = {{16{rhalf[15]}}, rhalf};
            3'b010:  DataR = word;
            3'b100:  DataR = {24'b0, rbyte};
            3'b101:  DataR = {16'b0, rhalf};
            default: DataR = 32'b0;
        endcase
    end

    reg [31:0] newword;

    always @(*) begin
        newword = word;
        case (funct3[1:0])
            2'b00: case (off)
                       2'd0: newword[7:0]   = DataW[7:0];
                       2'd1: newword[15:8]  = DataW[7:0];
                       2'd2: newword[23:16] = DataW[7:0];
                       2'd3: newword[31:24] = DataW[7:0];
                   endcase
            2'b01: if (off[1])
                       newword[31:16] = DataW[15:0];
                   else
                       newword[15:0]  = DataW[15:0];
            2'b10: newword = DataW;
            default: newword = word;
        endcase
    end

    always @(posedge clk) begin
        if (MemRW)
            mem[waddr] <= newword;
    end

endmodule

