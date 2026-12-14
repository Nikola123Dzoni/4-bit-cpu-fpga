module memory #(
    parameter ADDR_WIDTH = 4,
    parameter DATA_WIDTH = 8
)(
    input clk,
    input we,
    input [ADDR_WIDTH-1:0] addr,
    input [DATA_WIDTH-1:0] data,
    output [DATA_WIDTH-1:0] out

);
    reg [DATA_WIDTH-1:0] mem [0:2**ADDR_WIDTH-1];

    assign out = mem[addr];

    always @(posedge clk) begin
        if(we)
            mem[addr] <= data;
    end
    
endmodule