module DE0_CV_TOP (
    input CLOCK2_50,
    input CLOCK3_50,
    inout CLOCK4_50,
    input CLOCK_50,
    output [12:0] DRAM_ADDR,
    output [1:0] DRAM_BA,
    output DRAM_CAS_N,
    output DRAM_CKE,
    output DRAM_CLK,
    output DRAM_CS_N,
    inout [15:0] DRAM_DQ,
    output DRAM_LDQM,
    output DRAM_RAS_N,
    output DRAM_UDQM,
    output DRAM_WE_N,
    inout [35:0] GPIO_0,
    inout [35:0] GPIO_1,
    output [6:0] HEX0,
    output [6:0] HEX1,
    output [6:0] HEX2,
    output [6:0] HEX3,
    output [6:0] HEX4,
    output [6:0] HEX5,
    input [3:0] KEY,
    output [9:0] LEDR,
    inout PS2_CLK,
    inout PS2_CLK2,
    inout PS2_DAT,
    inout PS2_DAT2,
    input RESET_N,
    output SD_CLK,
    inout SD_CMD,
    inout [3:0] SD_DATA,
    input [9:0] SW,
    output [3:0] VGA_B,
    output [3:0] VGA_G,
    output VGA_HS,
    output [3:0] VGA_R,
    output VGA_VS
);

    // ========================================
    // REG/WIRE declarations
    // ========================================


    // ========================================
    // Structural coding
    // ========================================

    //m41 m41_inst (SW[0], SW[1], SW[2], SW[3], ~KEY[1:0], LEDR[0]);

    wire SW8_deb;
    wire SW8_red;

    
    deb deb_inst (CLOCK_50, SW[9], SW[8], SW8_deb);
    red red_inst (CLOCK_50, SW[9], SW8_deb, SW8_red);

    reg8 reg8_inst (
        CLOCK_50, SW[9], ~KEY[0], SW[8], SW[7:0], LEDR[7:0]
    );
    
endmodule