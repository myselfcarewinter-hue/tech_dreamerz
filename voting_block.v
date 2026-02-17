module voting_block(
    input [2:0] classes,
    output reg result
);

integer count;

always @(*) begin
    count = classes[0] + classes[1] + classes[2];
    result = (count >= 2) ? 1 : 0;
end

endmodule
