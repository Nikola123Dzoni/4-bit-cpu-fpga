module control_unit (
    input clk,
    input rst_n,

    //ir
    input [3:0] opcode,
    input [1:0] mode,
    output reg ir_ld,

    //pc
    output reg pc_inc,
    output reg pc_ld,

    //mar
    output reg mar_ld,

    //addr mx
    output reg [1:0] addr_mx_select,

    //op mx
    output reg op_mx_select,

    //acc
    output reg acc_ld,

    //mem
    output reg mem_we,

    //alu
    output reg [3:0] alu_oc,

    //psw
    input [3:0] psw_out,
    output reg psw_ld
    
);

    localparam 
    FETCH    = 3'b000,
    DECODE   = 3'b001,
    INDIRECT = 3'b010,
    EXECUTE  = 3'b011,
    HALT     = 3'b100;

    localparam
    ADDR_PC  = 2'b00,
    ADDR_IR  = 2'b01,
    ADDR_MAR = 2'b10;

    localparam
    OP_IR  = 1'b0,
    OP_MEM = 1'b1;

    localparam
    IMMEDIATE = 2'b00,
    DIRECT    = 2'b01,
    INDIRECT_MODE = 2'b10,
    IMPLICIT  = 2'b11;

    localparam
    ADD   = 4'b0000,
    SUB   = 4'b0001,
    SHL   = 4'b0010,
    SHR   = 4'b0011,
    NOT   = 4'b0100,
    XOR   = 4'b0101,
    OR    = 4'b0110,
    AND   = 4'b0111,
    LOAD  = 4'b1000,
    STORE = 4'b1001,
    JMP   = 4'b1010,
    JZ    = 4'b1011,
    JNZ   = 4'b1100,
    JC    = 4'b1101,
    NOP   = 4'b1110,
    HLT   = 4'b1111;

    reg [2:0] state_reg, state_next;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            state_reg <= FETCH;
        else
            state_reg <= state_next;
    end

    always @(*) begin
        state_next = state_reg;

        // Default values
        ir_ld = 0;
        pc_inc = 0;
        pc_ld = 0;
        mar_ld = 0;
        addr_mx_select = 2'b00;
        op_mx_select = 0;
        acc_ld = 0;
        mem_we = 0;
        alu_oc = 4'b0000;
        psw_ld = 0;

        case (state_reg)
            FETCH: begin
                addr_mx_select = ADDR_PC;
                //propustamo iz PC
                ir_ld = 1;
                pc_inc = 1;
                state_next = DECODE;
            end

            DECODE: begin
                case (mode)
                    IMMEDIATE, DIRECT, IMPLICIT: begin
                        state_next = EXECUTE;
                    end

                    INDIRECT_MODE: begin
                        state_next = INDIRECT;
                    end

                    default: state_next = FETCH;
                endcase
            end

            INDIRECT: begin
                addr_mx_select = ADDR_IR; // Izaberi IR
                mar_ld = 1'b1;
                state_next = EXECUTE;
            end

            EXECUTE: begin
                state_next = FETCH;
                case (mode)
                    IMMEDIATE: begin
                        // Operand from IR
                        addr_mx_select = ADDR_IR;
                        op_mx_select = OP_IR;
                    end

                    DIRECT: begin
                        // Memory address from IR
                        addr_mx_select = ADDR_IR;
                        op_mx_select = OP_MEM;
                    end

                    INDIRECT_MODE: begin
                        // Memory address from MAR
                        addr_mx_select = ADDR_MAR;
                        op_mx_select = OP_MEM;
                    end

                    IMPLICIT: begin
                        // No explicit operand required
                    end
                endcase
                //jos posle case za opcode
                case (opcode)
                    ADD, SUB, SHL, SHR, NOT, XOR, OR, AND: begin
                        alu_oc = opcode;
                        acc_ld = 1'b1;
                        psw_ld = 1'b1;
                    end
                    LOAD: begin
                        alu_oc = opcode;
                        acc_ld = 1'b1;
                    end
                    STORE: begin
                        if (mode == DIRECT || mode == INDIRECT_MODE)
                            mem_we = 1;
                    end
                    JMP: begin
                        pc_ld = 1;
                    end
                    JZ: begin
                        if (psw_out[3])
                            pc_ld = 1'b1;
                    end

                    JNZ: begin
                        if (!psw_out[3])
                            pc_ld = 1'b1;
                    end

                    JC: begin
                        if (psw_out[1])
                            pc_ld = 1'b1;
                    end

                    NOP: begin
                    end

                    HLT: begin
                        state_next = HALT;
                    end

                    default: begin
                    end
                endcase
            end

            HALT: begin
                state_next = HALT;
            end

            default: state_next = FETCH;
        endcase
    end



    
    
endmodule