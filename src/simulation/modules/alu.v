module alu #(
    parameter DATA_WIDTH = 8
)(
    input [3:0] oc,
    input [DATA_WIDTH-1:0] a,
    input [DATA_WIDTH-1:0] b,
    output reg [DATA_WIDTH-1:0] f
);

    localparam
    ADD   = 4'b0000,
    SUB   = 4'b0001,
    MUL   = 4'b0010,
    DIV   = 4'b0011,
    NOT   = 4'b0100,
    XOR   = 4'b0101,
    OR    = 4'b0110,
    AND   = 4'b0111,
    LOAD  = 4'b1000;

    always @(*) begin
        case (oc)
            ADD: f = a + b;
            SUB: f = a - b;
            MUL: f = a * b;
            DIV: f = a / b;
            NOT: f = ~a;
            XOR: f = a ^ b;
            OR:  f = a | b;
            AND: f = a & b;
            LOAD: f = b;
            default: f = 0;
        endcase
    end
    
endmodule