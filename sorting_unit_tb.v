`timescale 1ns / 1ps

module sorting_unit_tb;

    reg clk, reset, start;
    reg [3:0] A, B, C, D;
    wire [3:0] Y0, Y1, Y2, Y3;
    wire done;

    sorting_unit uut(
        .clk(clk), .reset(reset), .start(start),
        .A(A), .B(B), .C(C), .D(D),
        .Y0(Y0), .Y1(Y1), .Y2(Y2), .Y3(Y3),
        .done(done)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        reset = 1'b1;
        start = 1'b0;
        A = 0; B = 0; C = 0; D = 0;
        #12;
        reset = 1'b0;

        // Test 1: 9, 2, 12, 5 -> 12, 9, 5, 2
        A = 9; B = 2; C = 12; D = 5;
        start = 1'b1; #10; start = 1'b0;
        wait(done); #1;
        $display("Test 1: %0d %0d %0d %0d", Y0, Y1, Y2, Y3);
        if ({Y0,Y1,Y2,Y3} !== {4'd12,4'd9,4'd5,4'd2})
            $display("TEST 1 FAILED");
        else
            $display("TEST 1 PASSED");
        #10;

        // Reset before the next independent test.
        reset = 1'b1; #10; reset = 1'b0; #1;

        // Test 2: already descending
        A = 15; B = 10; C = 5; D = 0;
        start = 1'b1; #10; start = 1'b0;
        wait(done); #1;
        $display("Test 2: %0d %0d %0d %0d", Y0, Y1, Y2, Y3);
        if ({Y0,Y1,Y2,Y3} !== {4'd15,4'd10,4'd5,4'd0})
            $display("TEST 2 FAILED");
        else
            $display("TEST 2 PASSED");
        #10;

        reset = 1'b1; #10; reset = 1'b0; #1;

        // Test 3: repeated values
        A = 4; B = 4; C = 2; D = 4;
        start = 1'b1; #10; start = 1'b0;
        wait(done); #1;
        $display("Test 3: %0d %0d %0d %0d", Y0, Y1, Y2, Y3);
        if ({Y0,Y1,Y2,Y3} !== {4'd4,4'd4,4'd4,4'd2})
            $display("TEST 3 FAILED");
        else
            $display("TEST 3 PASSED");
        #10;

        reset = 1'b1; #10; reset = 1'b0; #1;

        // Test 4: all equal
        A = 7; B = 7; C = 7; D = 7;
        start = 1'b1; #10; start = 1'b0;
        wait(done); #1;
        $display("Test 4: %0d %0d %0d %0d", Y0, Y1, Y2, Y3);
        if ({Y0,Y1,Y2,Y3} !== {4'd7,4'd7,4'd7,4'd7})
            $display("TEST 4 FAILED");
        else
            $display("TEST 4 PASSED");

        #10;
        $finish;
    end

endmodule
