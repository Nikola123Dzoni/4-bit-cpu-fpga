module testbench_mem;
    
    parameter ADDR_WIDTH = 4;
    parameter DATA_WIDTH = 8;

    reg clk;
    reg we;
    reg [ADDR_WIDTH-1:0] addr;
    reg [DATA_WIDTH-1:0] data;
    wire [DATA_WIDTH-1:0] out;

    integer i;

    memory #(
        .ADDR_WIDTH(ADDR_WIDTH),
        .DATA_WIDTH(DATA_WIDTH)
    ) mem_inst (
        .clk(clk),
        .we(we),
        .addr(addr),
        .data(data),
        .out(out)
    );
    
    initial begin
        clk = 1'b0;
        we = 1'b1;
        addr = 0;
        #2;
        for(i = 0; i < 2**ADDR_WIDTH; i = i + 1) begin
            addr = i;
            data = 0;
            #10;
        end

        we = 1'b0;

        for(i = 0; i < 2**ADDR_WIDTH; i = i + 1) begin
            addr = i;
            #10;
        end

        we = 1'b1;

        for(i = 0; i < 2**ADDR_WIDTH; i = i + 1) begin
            addr = i;
            data = $urandom % DATA_WIDTH;
            #10;
        end

        we = 1'b0;

        for(i = 0; i < 2**ADDR_WIDTH; i = i + 1) begin
            addr = i;
            #10;
        end
        $finish;
        

    end

    always #5 clk = ~clk;

    initial begin
        $monitor("Time: %0t, we: %b, addr: %d, data: %h, out: %h",
                $time, we, addr, data, out);
    end


endmodule