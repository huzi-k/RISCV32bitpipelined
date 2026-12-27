module intrucmem32bit(
input  [31:0] addr,
output [31:0] instruction
);

reg [31:0] memory [0:1023];
initial $readmemh("programs/test8_verilog.hex", memory);
assign instruction = memory[addr[11:2]];
endmodule 

