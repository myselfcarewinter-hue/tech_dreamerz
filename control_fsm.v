module control_fsm(
    input clk, rst, start,
    output reg [3:0] index,
    output reg done
);

reg [2:0] state;

parameter IDLE=0, LOAD=1, CALC=2, NEXT=3, VOTE=4, DONE=5;

always @(posedge clk or posedge rst)
begin
    if(rst) begin
        state <= IDLE;
        index <= 0;
        done <= 0;
    end
    else begin
        case(state)
            IDLE: if(start) state <= LOAD;

            LOAD: state <= CALC;

            CALC: state <= NEXT;

            NEXT: begin
                if(index == 4'd15)
                    state <= VOTE;
                else begin
                    index <= index + 1;
                    state <= LOAD;
                end
            end

            VOTE: state <= DONE;

            DONE: done <= 1;
        endcase
    end
end

endmodule
