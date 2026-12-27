module alu32bit(
input [31:0] A,
input [31:0] B,
input [3:0] ALUSel,
output reg [31:0] result);

always@(*) begin

case(ALUSel)
4'b0000: result = A+B;
4'b0001: result = A-B;
4'b0010: result = A<<B[4:0];
4'b0011: if ($signed(A)<$signed(B))
result = 32'd1;
else
result = 32'd0;
4'b0100: if (A<B)
result = 32'd1;
else
result = 32'd0;
4'b0101: result = A^B;
4'b0110: result = A>>B[4:0];
4'b0111: result = $signed(A) >>> B[4:0];
4'b1000: result = A|B;
4'b1001: result = A&B;
4'b1010: result =B;
default : result = 32'd0;
endcase
end
endmodule

