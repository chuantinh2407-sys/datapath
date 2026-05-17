`timescale 1ns / 1ps

module signext (
    input  logic [15:0] a,  
    output logic [31:0] y  
);

    // Cú pháp ghép bit (Concatenation) và lặp bit (Replication) của SystemVerilog:
    // {16{a[15]}} nghĩa là bốc bit thứ 15 (bit dấu) và nhân bản nó lên 16 lần liên tiếp.
    // Sau đó ghép với 16 bit gốc 'a' ở phía sau để đủ 32 bit.
    assign y = { {16{a[15]}}, a };

endmodule