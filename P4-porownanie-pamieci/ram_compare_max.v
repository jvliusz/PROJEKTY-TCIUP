`timescale 1ns / 1ps

module ram_compare_max #(
    parameter awidth = 4,
    parameter dwidth = 8
)(
    input clk,
    input we_a,
    input we_b,
    input we_c,
    input [awidth-1 : 0] addr,
    input [dwidth-1 : 0] din_a,
    input [dwidth-1 : 0] din_b,
    output [dwidth-1 : 0] dout_a,
    output [dwidth-1 : 0] dout_b,
    output [dwidth-1 : 0] dout_c
);

    wire [dwidth-1 : 0] max_val;

    ram_dist #(
        .awidth(awidth),
        .dwidth(dwidth)
    ) mem_a (
        .clk(clk),
        .we(we_a),
        .addr(addr),
        .din(din_a),
        .dout(dout_a)
    );

    ram_dist #(
        .awidth(awidth),
        .dwidth(dwidth)
    ) mem_b (
        .clk(clk),
        .we(we_b),
        .addr(addr),
        .din(din_b),
        .dout(dout_b)
    );

    assign max_val = (dout_a >= dout_b) ? dout_a : dout_b;

    ram_dist #(
        .awidth(awidth),
        .dwidth(dwidth)
    ) mem_c (
        .clk(clk),
        .we(we_c),
        .addr(addr),
        .din(max_val),
        .dout(dout_c)
    );

endmodule
