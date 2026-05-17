`timescale 1ns / 1ps

module instr_mem (
    input  logic [31:0] a,   
    output logic [31:0] rd   
);
    logic [31:0] RAM[0:63];

    initial begin
        RAM[0] = 32'h8C430004; 
        
        RAM[1] = 32'hAC430008; 
        
        RAM[2] = 32'h00000000; 
        
    end
    assign rd = RAM[a[31:2]]; 

endmodule