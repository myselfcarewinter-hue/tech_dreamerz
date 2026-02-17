module dataset_mem(
    input [3:0] index,
    output reg [7:0] x_mem,
    output reg [7:0] y_mem,
    output reg class_mem
);

always @(*) begin
    case(index)
        0:  begin x_mem=8'd10; y_mem=8'd20; class_mem=0; end
        1:  begin x_mem=8'd15; y_mem=8'd18; class_mem=0; end
        2:  begin x_mem=8'd40; y_mem=8'd45; class_mem=1; end
        3:  begin x_mem=8'd42; y_mem=8'd48; class_mem=1; end
        default: begin x_mem=0; y_mem=0; class_mem=0; end
    endcase
end

endmodule
