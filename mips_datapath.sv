`timescale 1ns / 1ps

module mips_datapath (
    input  logic        clk,
    input  logic        reset,
    input  logic        regwrite,   
    input  logic [2:0]  alucontrol, 
    input  logic        memwrite,   
    output logic [31:0] current_pc,
    output logic [31:0] instr_out,       
    output logic [31:0] rf_rd1_out,      
    output logic [31:0] rf_rd2_out,      
    output logic [31:0] sign_imm_out,    
    output logic [31:0] alu_result_out,  
    output logic        alu_zero_out,    
    output logic [31:0] mem_read_data    
);

    logic [31:0] instr;
    logic [31:0] srca;
    logic [31:0] writedata;
    logic [31:0] signimm;
    logic [31:0] aluresult;
    logic [31:0] readdata;
    logic        alu_zero;

    pc_system inst_fetch (
        .clk(clk),
        .reset(reset),
        .instr(instr),
        .current_pc(current_pc)
    );

    regfile register_file (
        .clk(clk),
        .we3(regwrite),         
        .a1(instr[25:21]),      
        .a2(instr[20:16]),      
        .a3(instr[20:16]),      
        .wd3(readdata),         
        .rd1(srca),             
        .rd2(writedata)         
    );

    signext sign_extension (
        .a(instr[15:0]),
        .y(signimm)             
    );

    alu arithmetic_logic_unit (
        .srca(srca),
        .srcb(signimm),         
        .alucontrol(alucontrol),
        .aluresult(aluresult),  
        .zero(alu_zero)
    );

    dmem data_memory (
        .clk(clk),
        .we(memwrite),          
        .a(aluresult),          
        .wd(writedata),         
        .rd(readdata)           
    );

    assign instr_out       = instr;
    assign rf_rd1_out      = srca;
    assign rf_rd2_out      = writedata;
    assign sign_imm_out    = signimm;
    assign alu_result_out  = aluresult;
    assign alu_zero_out    = alu_zero;
    assign mem_read_data   = readdata;

endmodule