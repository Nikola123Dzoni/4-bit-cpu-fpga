module cpu (
    input clk,
    input rst_n,
    output [7:0] acc_out
);

    // Control signals
    wire ir_ld;
    wire pc_inc;
    wire pc_ld;
    wire mar_ld;
    wire [1:0] addr_mx_select;
    wire op_mx_select;
    wire acc_ld;
    wire mem_we;
    wire [3:0] alu_oc;
    wire psw_ld;

    // Register outputs
    wire [7:0] pc_out;
    wire [7:0] mar_out;
    wire [15:0] ir_out;
    wire [3:0] psw_out;

    // Instruction fields
    wire [3:0] opcode;
    wire [1:0] mode;
    wire [7:0] ir_operand;

    // Memory signals
    wire [7:0] mem_addr;
    wire [15:0] mem_out;
    wire [15:0] mem_data;

    // ALU signals
    wire [7:0] alu_a;
    wire [7:0] alu_b;
    wire [7:0] alu_f;
    wire [3:0] alu_flags;

    // Instruction decoding
    assign opcode     = ir_out[15:12];
    assign mode       = ir_out[11:10];
    assign ir_operand = ir_out[7:0];

    // Datapath connections
    assign alu_a = acc_out;
    assign mem_data = {8'b0, acc_out};

    // Control Unit
    control_unit control_init_inst (
        .clk(clk),
        .rst_n(rst_n),
        .opcode(opcode),
        .mode(mode),
        .ir_ld(ir_ld),
        .pc_inc(pc_inc),
        .pc_ld(pc_ld),
        .mar_ld(mar_ld),
        .addr_mx_select(addr_mx_select),
        .op_mx_select(op_mx_select),
        .acc_ld(acc_ld),
        .mem_we(mem_we),
        .alu_oc(alu_oc),
        .psw_out(psw_out),
        .psw_ld(psw_ld)
    );

    // Program Counter
    pc_reg pc_inst (
        .clk(clk),
        .rst_n(rst_n),
        .ld(pc_ld),
        .inc(pc_inc),
        .in(mem_addr),
        .out(pc_out)
    );

    // Memory Address Register
    mar_reg mar_inst (
        .clk(clk),
        .rst_n(rst_n),
        .ld(mar_ld),
        .in(mem_out[7:0]),
        .out(mar_out)
    );

    // Instruction Register
    ir_reg ir_inst (
        .clk(clk),
        .rst_n(rst_n),
        .ld(ir_ld),
        .in(mem_out),
        .out(ir_out)
    );


    // Accumulator
    acc_reg acc_inst (
        .clk(clk),
        .rst_n(rst_n),
        .ld(acc_ld),
        .in(alu_f),
        .out(acc_out)
    );

    // Status Register
    psw_reg psw_inst (
        .clk(clk),
        .rst_n(rst_n),
        .ld(psw_ld),
        .in(alu_flags),
        .out(psw_out)
    );

    // Memory
    memory #(
        .ADDR_WIDTH(8),
        .DATA_WIDTH(16)
    ) mem_inst (
        .clk(clk),
        .we(mem_we),
        .addr(mem_addr),
        .data(mem_data),
        .out(mem_out)
    );

    // ALU
    alu #(
        .DATA_WIDTH(8)
    ) alu_inst (
        .oc(alu_oc),
        .a(alu_a),
        .b(alu_b),
        .f(alu_f),
        .flags(alu_flags)
    );

    // Address MUX
    mux4 #(
        .DATA_WIDTH(8)
    ) addr_mux_inst (
        .sel(addr_mx_select),
        .in0(pc_out),
        .in1(ir_operand),
        .in2(mar_out),
        .in3(8'b0),
        .out(mem_addr)
    );

    // Operand MUX
    mux2 #(
        .DATA_WIDTH(8)
    ) op_mux_inst (
        .sel(op_mx_select),
        .in0(ir_operand),
        .in1(mem_out[7:0]),
        .out(alu_b)
    );

endmodule