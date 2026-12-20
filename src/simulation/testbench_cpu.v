module testbench_cpu;

    reg clk;
    reg rst_n;

    cpu cpu_inst (
        .clk(clk),
        .rst_n(rst_n)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 1'b0;
        rst_n = 1'b0;

        cpu_inst.mem_inst.mem[0] = 16'h8005; // LOAD #5
        cpu_inst.mem_inst.mem[1] = 16'h0003; // ADD  #3
        cpu_inst.mem_inst.mem[2] = 16'h9464; // STORE 100
        cpu_inst.mem_inst.mem[3] = 16'hFC00; // HLT

        #20;
        rst_n = 1'b1;

        #200;

        // Check
        if (cpu_inst.mem_inst.mem[100] === 16'd8)
            $display("TEST PASSED");
        else
            $display("TEST FAILED");

        $display("ACC = %d", cpu_inst.acc_out);
        $display("MEM[100] = %d", cpu_inst.mem_inst.mem[100]);

        $finish;
    end

endmodule