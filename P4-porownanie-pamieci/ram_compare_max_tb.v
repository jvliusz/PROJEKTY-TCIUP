`timescale 1ns / 1ps

module ram_compare_max_tb;

    reg clk;
    reg we_a, we_b, we_c;
    reg [3:0] addr;
    reg [7:0] din_a, din_b;
    wire [7:0] dout_a, dout_b, dout_c;

    ram_compare_max uut (
        .clk(clk),
        .we_a(we_a),
        .we_b(we_b),
        .we_c(we_c),
        .addr(addr),
        .din_a(din_a),
        .din_b(din_b),
        .dout_a(dout_a),
        .dout_b(dout_b),
        .dout_c(dout_c)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        we_a = 0; we_b = 0; we_c = 0;
        addr = 0; din_a = 0; din_b = 0;

        // Zapis par wartosci do mem_a i mem_b
        @(negedge clk);
        we_a = 1; we_b = 1;
        addr = 4'd0; din_a = 8'd10;  din_b = 8'd25;  @(negedge clk);
        addr = 4'd1; din_a = 8'd100; din_b = 8'd42;  @(negedge clk);
        addr = 4'd2; din_a = 8'd55;  din_b = 8'd55;  @(negedge clk);
        addr = 4'd3; din_a = 8'd7;   din_b = 8'd200; @(negedge clk);

        // Porownanie i zapis wiekszej do mem_c
        we_a = 0; we_b = 0; we_c = 1;
        din_a = 0; din_b = 0;
        addr = 4'd0; @(negedge clk);
        addr = 4'd1; @(negedge clk);
        addr = 4'd2; @(negedge clk);
        addr = 4'd3; @(negedge clk);

        // Odczyt z mem_c 
        we_c = 0;
        addr = 4'd0; #10;
        addr = 4'd1; #10;
        addr = 4'd2; #10;
        addr = 4'd3; #10;

        $finish;
    end

endmodule
