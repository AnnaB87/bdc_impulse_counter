`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/16/2026 05:19:54 PM
// Design Name: 
// Module Name: clkdiv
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


module clkdiv#(parameter div = 50_000_000)(input clk, rst, output en);
    
    reg[$clog2(div)-1:0] cnt;
    assign en = (cnt == div-1);
    
    always @(posedge clk, posedge rst)
        if(rst)
            cnt <= 'b0;
        else if(en) 
            cnt <= 'b0;
        else
            cnt <= cnt + 1'b1;
    
endmodule
