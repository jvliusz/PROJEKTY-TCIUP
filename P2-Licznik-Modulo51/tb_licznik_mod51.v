`timescale 1ns / 1ps

module tb_licznik_mod51_4_0;

    reg        clk;
    reg        rst;
    reg        ce;
    reg        up;
    reg        load;
    reg  [5:0] data_in;
    wire [5:0] q;

    licznik_mod51_4_0 uut (
        .clk(clk),
        .rst(rst),
        .ce(ce),
        .up(up),
        .load(load),
        .data_in(data_in),
        .q(q)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        rst = 1; ce = 0; up = 1; load = 0; data_in = 6'd30;
        #20;
        rst = 0;

        
        load = 1;
        #10;
        load = 0;
        ce   = 1;

        #450;
      
        up = 0;
        #60;

        $finish;
    end

endmodule
