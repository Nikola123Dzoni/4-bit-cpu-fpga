module alu #(
    parameter DATA_WIDTH = 8
)(
    input [3:0] oc,
    input [DATA_WIDTH-1:0] a,
    input [DATA_WIDTH-1:0] b,
    output reg [DATA_WIDTH-1:0] f,
    output [3:0] flags
);

    reg z;
    reg n;
    reg c;
    reg v;

    assign flags = {z, n, c, v};

    localparam
        ADD  = 4'b0000,
        SUB  = 4'b0001,
        SHL  = 4'b0010,
        SHR  = 4'b0011,
        NOT  = 4'b0100,
        XOR  = 4'b0101,
        OR   = 4'b0110,
        AND  = 4'b0111,
        LOAD = 4'b1000;

    always @(*) begin
        c = 1'b0;
        v = 1'b0;

        case (oc)
            ADD: begin
                {c, f} = {1'b0, a} + {1'b0, b};

                v = (a[DATA_WIDTH-1] == b[DATA_WIDTH-1]) &&
                    (f[DATA_WIDTH-1] != a[DATA_WIDTH-1]);
            end

            SUB: begin
                f = a - b;
                c = (a < b);

                v = (a[DATA_WIDTH-1] != b[DATA_WIDTH-1]) &&
                    (f[DATA_WIDTH-1] != a[DATA_WIDTH-1]);
            end

            SHL: begin
                c = a[DATA_WIDTH-1];
                f = a << 1;
            end

            SHR: begin
                c = a[0];
                f = a >> 1;
            end

            NOT:  f = ~a;
            XOR:  f = a ^ b;
            OR:   f = a | b;
            AND:  f = a & b;
            LOAD: f = b;

            default: f = 0;
        endcase

        z = (f == 0);
        n = f[DATA_WIDTH-1];
    end

endmodule