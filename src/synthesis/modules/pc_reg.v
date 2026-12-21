module pc_reg (
    input clk,
    input rst_n,
    input ld,
    input inc,
    input [7:0] in,
    output [7:0] out
);

    register #(
        .DATA_WIDTH(8)
    ) reg_inst (
        .clk(clk),
        .rst_n(rst_n),
        .cl(1'b0),
        .ld(ld),
        .inc(inc),
        .dec(1'b0),
        .sr(1'b0),
        .sl(1'b0),
        .ir(1'b0),
        .il(1'b0),
        .in(in),
        .out(out)
    );

endmodule