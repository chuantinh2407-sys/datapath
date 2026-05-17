`timescale 1ns / 1ps

module dmem (
    input  logic        clk,
    input  logic        we,         
    input  logic [31:0] a,         
    input  logic [31:0] wd,         
    output logic [31:0] rd         
);

    logic [31:0] RAM[0:63];
    logic [5:0] ram_index;

    assign ram_index = a[7:2]; 
    assign rd = RAM[ram_index];

    always_ff @(posedge clk) begin
        if (we) begin
            RAM[ram_index] <= wd;
        end
    end

endmodule