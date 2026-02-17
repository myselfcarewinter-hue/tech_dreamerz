module top_knn(
    input clk, rst, start,
    input [7:0] in_x, in_y,
    output result_led
);


wire [3:0] index;
wire done;

wire [7:0] mem_x, mem_y;
wire mem_class;

wire [15:0] distance;
wire [2:0] classes;
wire result;



control_fsm FSM(
    .clk(clk),
    .rst(rst),
    .start(start),
    .index(index),
    .done(done)
);

dataset_mem MEM(
    .index(index),
    .x_mem(mem_x),
    .y_mem(mem_y),
    .class_mem(mem_class)
);

distance_unit DIST(
    .in_x(in_x),
    .in_y(in_y),
    .mem_x(mem_x),
    .mem_y(mem_y),
    .distance(distance)
);

knn_selector KSEL(
    .clk(clk),
    .distance(distance),
    .class_in(mem_class),
    .classes(classes)
);

voting_block VOTE(
    .classes(classes),
    .result(result)
);


assign result_led = result;

endmodule
