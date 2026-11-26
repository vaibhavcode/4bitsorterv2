module swap4(
    input  [3:0] a,
    input  [3:0] b,
    input        swap_en,
    output [3:0] out_a,
    output [3:0] out_b
);
    assign out_a = swap_en ? b : a;
    assign out_b = swap_en ? a : b;
endmodule
