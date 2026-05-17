`timescale 1ns / 1ps

module pc_system (
    input  logic        clk,    
    input  logic        reset,  
    output logic [31:0] instr,  
    output logic [31:0] current_pc
);

    logic [31:0] next_pc;       

    pc_instr pc_instructions (
        .clk(clk),
        .reset(reset),
        .pc_next(next_pc),       
        .pc_out(current_pc)      
    );

    pc_adder pc_adderfour (
        .a(current_pc),          
        .b(32'd4),               
        .y(next_pc)              
    );

    instr_mem instructions_mem (
        .a(current_pc),          
        .rd(instr)               
    );

endmodule