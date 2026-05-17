`timescale 1ns / 1ps

module alu (
    input  logic [31:0] srca,       
    input  logic [31:0] srcb,       
    input  logic [2:0]  alucontrol, 
    output logic [31:0] aluresult,  
    output logic        zero        
);

    always_comb begin
        case (alucontrol)
            3'b000:  aluresult = srca & srcb;             
            3'b001:  aluresult = srca | srcb;             
            3'b010:  aluresult = srca + srcb;            
            3'b110:  aluresult = srca - srcb;             
            3'b111:  aluresult = (srca < srcb) ? 32'b1 : 32'b0; 
            default: aluresult = 32'b0;                 
        endcase
    end

    assign zero = (aluresult == 32'b0) ? 1'b1 : 1'b0;

endmodule