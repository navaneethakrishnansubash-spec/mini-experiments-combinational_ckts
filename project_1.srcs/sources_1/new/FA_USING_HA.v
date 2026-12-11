`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.10.2026 16:31:29
// Design Name: 
// Module Name: FA_USING_HA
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


module FA_USING_HA(
input a_fa,b_fa,cin_fa,output sum,carry
    );
    wire w1,w2,w3;
     half_adder ha1(.A(a_fa),.B(b_fa),.S(w1),.C(w2));    
      half_adder ha2(.A(w1),.B(cin_fa),.S(sum),.C(w3));
      or o1(carry,w2,w3);
          
          endmodule
