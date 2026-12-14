module testbench_alu;

    parameter DATA_WIDTH = 4;

    reg [2:0] oc;
    reg [DATA_WIDTH-1:0] a;
    reg [DATA_WIDTH-1:0] b;
    wire [DATA_WIDTH-1:0] f;

    integer i,j,k;

    alu #(
        .DATA_WIDTH(DATA_WIDTH)
    ) alu_inst(
        oc,a,b,f
    );

    initial begin
        for(i=0;i<8;i=i+1)
            for(j=0;j<2**DATA_WIDTH;j=j+1)
                for(k=0;k<2**DATA_WIDTH;k=k+1) begin
                    oc = i;
                    a=j;
                    b=k;
                    #10;
                end
        $finish;
    end

    
endmodule