module memory #(
    parameter ADDR_WIDTH = 8,
    parameter DATA_WIDTH = 16
)(
    input clk,
    input we,
    input [ADDR_WIDTH-1:0] addr,
    input [DATA_WIDTH-1:0] data,
    output [DATA_WIDTH-1:0] out
);

    reg [DATA_WIDTH-1:0] mem [0:2**ADDR_WIDTH-1];

    integer i;

    initial begin
        for (i = 0; i < 2**ADDR_WIDTH; i = i + 1)
            mem[i] = 0;

        mem[0] = 16'h8005; // LOAD #5
        mem[1] = 16'h0003; // ADD #3
        mem[2] = 16'h9464; // STORE 100
        mem[3] = 16'hFC00; // HLT
    end

    assign out = mem[addr];

    always @(posedge clk) begin
        if (we)
            mem[addr] <= data;
    end

endmodule