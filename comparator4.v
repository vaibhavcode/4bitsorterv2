module comparator4(
    input  [3:0] a,
    input  [3:0] b,
    output       less
);
    // For descending order, swap when the left value is smaller.
    assign less = (a < b);
endmodule
