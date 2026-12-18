module ir_reg (
    input clk,
    input rst_n,
    input ld,
    input [15:0] in,
    output [15:0] out
);
    //4 bit opcode 4 bit operand

    register #(
        .DATA_WIDTH(16)
    ) reg_inst (
        .clk(clk),
        .rst_n(rst_n),
        .cl(1'b0),
        .ld(ld),
        .inc(1'b0),
        .dec(1'b0),
        .sr(1'b0),
        .sl(1'b0),
        .ir(1'b0),
        .il(1'b0),
        .in(in),
        .out(out)
    );

endmodule