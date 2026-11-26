module sorting_unit(
    input        clk,
    input        reset,
    input        start,
    input  [3:0] A,
    input  [3:0] B,
    input  [3:0] C,
    input  [3:0] D,
    output [3:0] Y0,
    output [3:0] Y1,
    output [3:0] Y2,
    output [3:0] Y3,
    output reg   done
);

    reg [3:0] x0, x1, x2, x3;
    reg [1:0] pass_count;
    reg [1:0] compare_index;
    reg [1:0] state;

    localparam IDLE = 2'b00;
    localparam SORT = 2'b01;
    localparam DONE = 2'b10;

    reg [3:0] left_value, right_value;
    wire less;
    wire [3:0] next_left, next_right;

    // Select the adjacent pair currently being compared.
    always @(*) begin
        left_value  = 4'b0000;
        right_value = 4'b0000;

        case (compare_index)
            2'd0: begin
                left_value  = x0;
                right_value = x1;
            end
            2'd1: begin
                left_value  = x1;
                right_value = x2;
            end
            2'd2: begin
                left_value  = x2;
                right_value = x3;
            end
            default: begin
                left_value  = x0;
                right_value = x1;
            end
        endcase
    end

    comparator4 cmp(
        .a(left_value),
        .b(right_value),
        .less(less)
    );

    swap4 swp(
        .a(left_value),
        .b(right_value),
        .swap_en(less),
        .out_a(next_left),
        .out_b(next_right)
    );

    // Three bubble-sort passes, with three adjacent comparisons per pass.
    always @(posedge clk) begin
        if (reset) begin
            state         <= IDLE;
            pass_count    <= 2'd0;
            compare_index <= 2'd0;
            x0            <= 4'd0;
            x1            <= 4'd0;
            x2            <= 4'd0;
            x3            <= 4'd0;
            done          <= 1'b0;
        end
        else begin
            case (state)
                IDLE: begin
                    done <= 1'b0;
                    if (start) begin
                        x0            <= A;
                        x1            <= B;
                        x2            <= C;
                        x3            <= D;
                        pass_count    <= 2'd0;
                        compare_index <= 2'd0;
                        state         <= SORT;
                    end
                end

                SORT: begin
                    // Descending order: exchange adjacent values if left < right.
                    if (less) begin
                        case (compare_index)
                            2'd0: begin
                                x0 <= next_left;
                                x1 <= next_right;
                            end
                            2'd1: begin
                                x1 <= next_left;
                                x2 <= next_right;
                            end
                            2'd2: begin
                                x2 <= next_left;
                                x3 <= next_right;
                            end
                            default: begin
                            end
                        endcase
                    end

                    if (compare_index == 2'd2) begin
                        compare_index <= 2'd0;
                        if (pass_count == 2'd2) begin
                            state <= DONE;
                        end
                        else begin
                            pass_count <= pass_count + 1'b1;
                        end
                    end
                    else begin
                        compare_index <= compare_index + 1'b1;
                    end
                end

                DONE: begin
                    done <= 1'b1;
                    if (!start) begin
                        state <= IDLE;
                    end
                end

                default: begin
                    state <= IDLE;
                    done  <= 1'b0;
                end
            endcase
        end
    end

    assign Y0 = x0;
    assign Y1 = x1;
    assign Y2 = x2;
    assign Y3 = x3;

endmodule
