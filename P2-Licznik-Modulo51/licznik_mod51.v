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

module licznik_mod51_4_0 (
    input  wire       clk,
    input  wire       rst,
    input  wire       ce,       
    input  wire       up,      
    input  wire       load,     
    input  wire [5:0] data_in, 
    output wire [5:0] q
);
    wire [5:0] d_up;
    wire [5:0] d_down;
    wire [5:0] d_up_wrap;
    wire [5:0] d_down_wrap;
    wire [5:0] d_count;
    wire [5:0] d_next;


    assign d_up[0] = (~q[5] & ~q[0]) | (~q[4] & ~q[0]) | (~q[1] & ~q[0]);
    assign d_up[1] = (~q[1] & q[0]) | (~q[5] & q[1] & ~q[0]) | (~q[4] & q[1] & ~q[0]);
    assign d_up[2] = (q[2] & ~q[1]) | (q[2] & ~q[0]) | (~q[2] & q[1] & q[0]);
    assign d_up[3] = (q[3] & ~q[2]) | (q[3] & ~q[1]) | (q[3] & ~q[0]) | (~q[3] & q[2] & q[1] & q[0]);
    assign d_up[4] = (q[4] & ~q[1]) | (~q[5] & q[4] & ~q[3]) | (~q[5] & q[4] & ~q[2]) | (~q[5] & q[4] & ~q[0]) | (~q[4] & q[3] & q[2] & q[1] & q[0]);
    assign d_up[5] = (q[5] & ~q[4]) | (q[5] & ~q[1]) | (q[4] & q[3] & q[2] & q[1] & q[0]);

  
    assign d_down[0] = ~q[0] & (q[5] | q[4] | q[3] | q[2] | q[1]);
    assign d_down[1] = q[1] ^ ~q[0];
    assign d_down[2] = q[2] ^ (~q[1] & ~q[0] & (q[5] | q[4] | q[3] | q[2]));
    assign d_down[3] = q[3] ^ (~q[2] & ~q[1] & ~q[0] & (q[5] | q[4] | q[3]));
    assign d_down[4] = q[4] ^ (~q[3] & ~q[2] & ~q[1] & ~q[0]);
    assign d_down[5] = q[5] ^ (~q[4] & ~q[3] & ~q[2] & ~q[1] & ~q[0]);

 
    assign d_up_wrap   = (q == 6'd50) ? data_in : d_up;
    assign d_down_wrap = (q == data_in || q == 6'd0) ? 6'd50 : d_down;

   
    assign d_count = up   ? d_up_wrap : d_down_wrap;
    assign d_next  = load ? data_in   : (ce ? d_count : q);


    d_ff ff0 (.clk(clk), .rst(rst), .d(d_next[0]), .q(q[0]));
    d_ff ff1 (.clk(clk), .rst(rst), .d(d_next[1]), .q(q[1]));
    d_ff ff2 (.clk(clk), .rst(rst), .d(d_next[2]), .q(q[2]));
    d_ff ff3 (.clk(clk), .rst(rst), .d(d_next[3]), .q(q[3]));
    d_ff ff4 (.clk(clk), .rst(rst), .d(d_next[4]), .q(q[4]));
    d_ff ff5 (.clk(clk), .rst(rst), .d(d_next[5]), .q(q[5]));

endmodule
