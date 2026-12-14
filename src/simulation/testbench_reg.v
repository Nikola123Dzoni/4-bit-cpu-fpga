module testbench_reg;

    parameter DATA_WIDTH = 4;

    reg clk, rst_n;
    reg cl, ld, inc, dec;
    reg sr, sl;
    reg ir, il;

    reg [DATA_WIDTH-1:0] in;
    wire [DATA_WIDTH-1:0] out;

    register #(
        .DATA_WIDTH(DATA_WIDTH)
    ) reg_inst (
        clk, rst_n, cl, ld, inc, dec,
        sr, sl, ir, il, in, out
    );

    integer i,j;

    initial begin
        clk = 1'b0;
        rst_n = 1'b0;

        cl = 1'b0;
        ld = 1'b0;
        inc = 1'b0;
        dec = 1'b0;
        sr = 1'b0;
        sl = 1'b0;
        ir = 1'b0;
        il = 1'b0;
        in = 1'b0;

        #2 rst_n = 1'b1;
        for(i=0;i<2**8;i=i+1)begin
            for(j=0;j<2**DATA_WIDTH;j=j+1)begin
                #10;
                {cl, ld, inc, dec, sr, sl, ir, il} = i;
                in = j;
            end
        end
        #10 $finish;
    end


    always #5 clk = ~clk;

endmodule