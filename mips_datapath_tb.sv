`timescale 1ns / 1ps

module mips_datapath_tb();

    logic        clk;
    logic        reset;
    logic        regwrite;
    logic [2:0]  alucontrol;
    logic        memwrite;

    logic [31:0] current_pc;
    logic [31:0] instr_out;
    logic [31:0] rf_rd1_out;
    logic [31:0] rf_rd2_out;
    logic [31:0] sign_imm_out;
    logic [31:0] alu_result_out;
    logic        alu_zero_out;
    logic [31:0] mem_read_data;

    mips_datapath dut (.*);

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        regwrite = 0;
        alucontrol = 3'b000;
        memwrite = 0;
        
        #15; 
        reset = 0; 

        @(posedge clk); 

        regwrite   = 1'b0;   
        alucontrol = 3'b010; 
        memwrite   = 1'b1;   
        
        @(posedge clk); 

        regwrite   = 1'b0;   
        alucontrol = 3'b010; 
        memwrite   = 1'b0;   
        
        @(posedge clk); 

        regwrite   = 1'b0;   
        alucontrol = 3'b000; 
        memwrite   = 1'b0;   

        @(posedge clk); 

        regwrite   = 1'b0;   
        alucontrol = 3'b000; 
        memwrite   = 1'b0;   
        
        #50;
        $stop;
    end

endmodule