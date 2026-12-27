module branch_comparator (
input [31:0] DataA,
input [31:0] DataB,
input BrUn,
output wire BrEq,
output reg BrLT);
assign BrEq = (DataA==DataB);
always @(*) begin
    if (BrUn)
        BrLT = (DataA < DataB);
    else
        BrLT = ($signed(DataA) < $signed(DataB));
end
endmodule