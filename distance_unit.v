module distance_unit(
    input [7:0] in_x, in_y,
    input [7:0] mem_x, mem_y,
    output [15:0] distance
);

wire signed [8:0] dx;
wire signed [8:0] dy;

assign dx = in_x - mem_x;
assign dy = in_y - mem_y;

assign distance = dx*dx + dy*dy;

endmodule
