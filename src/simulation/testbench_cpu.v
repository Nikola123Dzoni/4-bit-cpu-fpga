module testbench_cpu;

    reg clk;
    reg rst_n;
    wire [7:0] acc_out;

    cpu cpu_inst (
        .clk(clk),
        .rst_n(rst_n),
        .acc_out(acc_out)
    );

    always #5 clk = ~clk;

    task reset_cpu;
        begin
            rst_n = 1'b0;
            #20;
            rst_n = 1'b1;
        end
    endtask

    task test_add;
        begin
            reset_cpu;

            cpu_inst.mem_inst.mem[0] = 16'h8005; // LOAD #5
            cpu_inst.mem_inst.mem[1] = 16'h0003; // ADD #3
            cpu_inst.mem_inst.mem[2] = 16'h9464; // STORE 100
            cpu_inst.mem_inst.mem[3] = 16'hFC00; // HLT

            #200;

            if (cpu_inst.mem_inst.mem[100] === 16'd8 &&
                acc_out === 8'd8)
                $display("ADD TEST PASSED");
            else
                $display("ADD TEST FAILED");
        end
    endtask

    task test_sub;
        begin
            reset_cpu;

            cpu_inst.mem_inst.mem[0] = 16'h800A; // LOAD #10
            cpu_inst.mem_inst.mem[1] = 16'h1003; // SUB #3
            cpu_inst.mem_inst.mem[2] = 16'h9465; // STORE 101
            cpu_inst.mem_inst.mem[3] = 16'hFC00; // HLT

            #200;

            if (cpu_inst.mem_inst.mem[101] === 16'd7 &&
                acc_out === 8'd7)
                $display("SUB TEST PASSED");
            else
                $display("SUB TEST FAILED");
        end
    endtask

    initial begin
        clk = 1'b0;
        rst_n = 1'b0;

        test_add;
        test_sub;

        $finish;
    end

endmodule