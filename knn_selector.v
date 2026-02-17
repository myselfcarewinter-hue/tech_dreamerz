module knn_selector(
    input clk,
    input [15:0] distance,
    input class_in,
    output reg [2:0] classes
);

always @(posedge clk) begin
    classes <= {classes[1:0], class_in};
end

endmodule
