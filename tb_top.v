`timescale 1ns/1ps

module tb_top;

    
    reg clk;
    reg rst;
    reg start;
    reg k_sel;          
    reg [7:0] in_x;
    reg [7:0] in_y;

    // Outputs
    wire result_led;
    wire done_led;

   
    top_knn DUT (
        .clk(clk),
        .rst(rst),
        .start(start),
        .k_sel(k_sel),
        .in_x(in_x),
        .in_y(in_y),
        .result_led(result_led),
        .done_led(done_led)
    );

    
    always #5 clk = ~clk;

    
    task run_test;
        input [7:0] x;
        input [7:0] y;
        input k_value;
        begin
            in_x = x;
            in_y = y;
            k_sel = k_value;

            
            @(negedge clk);
            start = 1;
            @(negedge clk);
            start = 0;

            
            wait(done_led == 1);

            @(posedge clk);
            $display("K=%0d  Input=(%0d,%0d)  => Predicted Class = %0d",
                     (k_sel?5:3), in_x, in_y, result_led);

            #20;
        end
    endtask

  
    initial begin
      
        clk = 0;
        rst = 1;
        start = 0;
        in_x = 0;
        in_y = 0;
        k_sel = 0;

        
        #20 rst = 0;

        
        run_test(8'd12, 8'd18, 1'b0); 
        run_test(8'd12, 8'd18, 1'b1); 

        
        run_test(8'd46, 8'd47, 1'b0); 
        run_test(8'd46, 8'd47, 1'b1); 

       
        run_test(8'd25, 8'd30, 1'b0);

        #100;
        $stop;
    end

endmodule
