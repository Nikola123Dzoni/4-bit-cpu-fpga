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
    output reg [2:0] alu_oc,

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
        alu_oc = 3'b000;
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
                // Decode instruction
                case (mode)
                    2'b00: begin // Immediate
                        state_next = EXECUTE;
                    end
                    2'b01: begin // Direct
                        state_next = EXECUTE;
                    end
                    2'b10: begin // Indirect
                        state_next = INDIRECT;
                    end
                    2'b11: begin // Implicit
                        state_next = EXECUTE;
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
                // Execute instruction
                case (mode)
                    2'b00: begin // Immediate
                        //izregistra odmah u alu
                        op_mx_select = OP_IR;
                    end
                    2'b01: begin // Direct
                        //u registru
                        addr_mx_select = ADDR_IR;
                        op_mx_select = OP_MEM;
                    end
                    2'b10: begin // Indirect
                        //u maru
                        addr_mx_select = ADDR_MAR;
                        op_mx_select = OP_MEM;
                    end
                    2'b11: begin // Implicit
                        
                    end
                endcase
                //jos posle case za opcode


                
            end

            HALT: begin
                // Execute instruction
            end

            default: state_next = FETCH;
        endcase
    end



    
    
endmodule