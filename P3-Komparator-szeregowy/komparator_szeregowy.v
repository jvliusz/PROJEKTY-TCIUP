`timescale 1ns / 1ps

module d_ff (
    input  wire clk,
    input  wire rst,
    input  wire d,
    output reg  q
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 1'b0;
        else
            q <= d;
    end
endmodule

module komparator_szeregowy (
    input  wire clk,
    input  wire rst,
    input  wire a,
    input  wire b,
    output wire eq, // A == B
    output wire gt, // A > B
    output wire lt  // A < B
);
    wire q1, q0;
    wire d1, d0;

    // Równania z map Karnaugha zrobione na kartce
    assign d1 = (~a & b) | (q1 & ~a) | (q1 & b);
    assign d0 = (a & ~b) | (q0 & a) | (q0 & ~b);

    assign eq = ~q1 & ~q0;
    assign gt = q0;
    assign lt = q1;

    d_ff ff1 (.clk(clk), .rst(rst), .d(d1), .q(q1));
    d_ff ff0 (.clk(clk), .rst(rst), .d(d0), .q(q0));

endmodule
