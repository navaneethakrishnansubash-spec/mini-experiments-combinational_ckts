`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.10.2026 12:48:15
// Design Name: 
// Module Name: concatenation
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


module concatenation(

    );
    reg [3:0] a=4'b1010;
    reg [3:0] b=4'b1101;
    reg [7:0] y;
    
    initial
    begin
           y={a,b};
           $display("the value of y is %b",y); 
    end
endmodule
