`timescale 1ns / 1ps

module tb_5bit;

    reg [4:0] A;
    reg [4:0] B;
    wire [4:0] SUM;
    wire Cout;
    integer i, j;

    adder_5bit uut (
        .A(A),
        .B(B),
        .SUM(SUM),
        .Cout(Cout)
    );

    initial begin
        for (i = 0; i < 32; i = i + 1) begin
            for (j = 0; j < 32; j = j + 1) begin
                A = i;
                B = j;
                #10;
            end
        end
        $finish;
    end

endmodule
