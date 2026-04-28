//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);
    wire [5:0] next_count;
    wire [5:0] plus1;
    wire is59;

    // current state
    wire [5:0] Q;

    // adder
    bit_adder connect (.A(Q), .S(plus1));

    // comparator
    comparetor cmp (.A(Q), .eq5(is59));

    // next state logic
    assign next_count = (is59) ? 6'b000000 : plus1;

    // DFFs for counter
    
    D_FF dff0 (.clk(clk), .rst(rst), .D(next_count[0]), .Q(Q[0]));
    D_FF dff1 (.clk(clk), .rst(rst), .D(next_count[1]), .Q(Q[1]));
    D_FF dff2 (.clk(clk), .rst(rst), .D(next_count[2]), .Q(Q[2]));
    D_FF dff3 (.clk(clk), .rst(rst), .D(next_count[3]), .Q(Q[3]));
    D_FF dff4 (.clk(clk), .rst(rst), .D(next_count[4]), .Q(Q[4]));
    D_FF dff5 (.clk(clk), .rst(rst), .D(next_count[5]), .Q(Q[5]));

    assign count = Q;

    // output clock toggle
    wire out_next;
    wire out_q;

    assign out_next = is59 ^ out_q;

    D_FF outff (
        .clk(clk),
        .rst(rst),
        .D(out_next),
        .Q(out_q)
    );

    assign out_clk = out_q;
   
endmodule




