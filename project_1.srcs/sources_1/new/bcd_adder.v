`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.10.2026 17:27:55
// Design Name: 
// Module Name: bcd_adder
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


module bcd_adder(
input [3:0] a_bcd,input [3:0] b_bcd,input cin_bcd,
output [3:0] sum_bcd, output cout_bcd
    );
    wire [3:0] sum_temp;
    wire w1,w2,cout_temp,w3;
    wire [3:0] b_rca_2;
    
    rca_using_fa rca1(a_bcd,b_bcd,cin_bcd,sum_temp,cout_temp);
      
      and a1(w1,sum_temp[3],sum_temp[2]);
      and a2(w2,sum_temp[3],sum_temp[1]);
      or o1(w3,w1,w2,cout_temp);
      
    assign   b_rca_2[0]=0;
        assign   b_rca_2[1]=w3;
    assign   b_rca_2[2]=w3;
    assign   b_rca_2[3]=0;

      rca_using_fa rca2(sum_temp,b_rca_2,0,sum_bcd,0);
    assign cout_bcd=w3;
    
    
endmodule
