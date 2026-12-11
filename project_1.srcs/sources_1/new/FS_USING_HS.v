`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.10.2026 16:45:34
// Design Name: 
// Module Name: FS_USING_HS
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module FS_USING_HS(
input a_fs,b_fs,bin_fs,output diff_fs,borrow_fs
    );
    wire w1,w2,w3;
    half_subtractor hs1(.A(a_fs),.B(b_fs),.D(w1),.Bout(w2));
      half_subtractor hs2(.A(w1),.B(bin_fs),.D(diff_fs),.Bout(w3));
    or o1(borrow_fs,w2,w3);
    
    
endmodule
