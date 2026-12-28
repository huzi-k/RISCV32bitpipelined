module registerfile (
    input  wire        clk,
    input  wire        RegWEn,
    input  wire [4:0]  AddrA,
    input  wire [4:0]  AddrB,
    input  wire [4:0]  AddrD,
    input  wire [31:0] DataD,
    output reg  [31:0] DataA,
    output reg  [31:0] DataB
);

    reg [31:0] registers [0:31];

    integer i;
    initial begin
        for (i = 0; i < 32; i = i + 1)
            registers[i] = 32'b0;
    end

    always @(negedge clk) begin
        if (RegWEn && AddrD != 5'd0)
            registers[AddrD] <= DataD;
    end

    always @(*) begin
        if (AddrA == 5'd0)
            DataA = 32'b0;
        else
            DataA = registers[AddrA];
    end

    always @(*) begin
        if (AddrB == 5'd0)
            DataB = 32'b0;
        else
            DataB = registers[AddrB];
    end

endmodule
