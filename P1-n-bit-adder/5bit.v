`timescale 1ns / 1ps

module adder_5bit(
    input [4:0] A,
    input [4:0] B,
    output [4:0] SUM,
    output Cout
);

    wire c1, c2, c3, c4;

    assign SUM[0] = A[0] ^ B[0];
    assign c1     = A[0] & B[0];

    assign SUM[1] = A[1] ^ B[1] ^ c1;
    assign c2     = (A[1] & B[1]) | (c1 & B[1]) | (c1 & A[1]);

    assign SUM[2] = A[2] ^ B[2] ^ c2;
    assign c3     = (A[2] & B[2]) | (c2 & B[2]) | (c2 & A[2]);

    assign SUM[3] = A[3] ^ B[3] ^ c3;
    assign c4     = (A[3] & B[3]) | (c3 & B[3]) | (c3 & A[3]);

    assign SUM[4] = A[4] ^ B[4] ^ c4;
    assign Cout   = (A[4] & B[4]) | (c4 & B[4]) | (c4 & A[4]);

endmodule
