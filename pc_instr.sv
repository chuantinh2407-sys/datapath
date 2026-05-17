`timescale 1ns / 1ps

module pc_instr (
    input  logic        clk,        
    input  logic        reset,      
    input  logic [31:0] pc_next,    
    output logic [31:0] pc_out      
);

    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            pc_out <= 32'h00000000; 
        end else begin
            pc_out <= pc_next;     
        end
    end

endmodule