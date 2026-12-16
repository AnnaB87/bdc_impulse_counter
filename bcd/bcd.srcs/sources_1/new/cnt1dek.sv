`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/16/2026 07:35:07 PM
// Design Name: 
// Module Name: cnt1dek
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


module cnt1dek(input clk, rst, en,
    output logic ovl, output [3:0] out);
    logic [3:0] cnt1;
    always @(posedge clk, posedge rst)
        if(rst)
            cnt1 <= 4'b0;
        else if(en)
            if(cnt1 == 4'd9)
                cnt1 <= 4'b0;
            else
                cnt1 <= cnt1 + 1'b1;
    assign out = cnt1;
    always @(posedge clk, posedge rst)
        if(rst)
            ovl <= 1'b0;
        else if(cnt1 == 4'd9)
            ovl <= 1'b1;
        else
            ovl <= 1'b0;
endmodule