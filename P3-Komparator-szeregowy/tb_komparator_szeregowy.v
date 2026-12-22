`timescale 1ns / 1ps

module tb_komparator_szeregowy;
    reg  clk;
    reg  rst;
    reg  a;
    reg  b;
    wire eq;
    wire gt;
    wire lt;

    komparator_szeregowy uut (
        .clk(clk),
        .rst(rst),
        .a(a),
        .b(b),
        .eq(eq),
        .gt(gt),
        .lt(lt)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        // 1. Reset -> stan A == B (eq = 1)
        rst = 1; a = 0; b = 0;
        #15 rst = 0;

        // 2. Porównanie A = 0110 (6) z B = 0101 (5) od LSB do MSB:
        a = 0; b = 1; #10; 
        a = 1; b = 0; #10; 
        a = 1; b = 1; #10; 
        a = 0; b = 0; #10; 

        // 3. Reset przed kolejną parą liczb -> powrót do eq = 1
        rst = 1; #10;
        rst = 0;

        // 4. Porównanie A = 0010 (2) z B = 0111 (7) od LSB do MSB:
        a = 0; b = 1; #10; 
        a = 1; b = 1; #10; 
        a = 0; b = 1; #10; 
        a = 0; b = 0; #10; 

        #20 $finish;
    end
endmodule
