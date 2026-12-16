`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/16/2026 05:19:54 PM
// Design Name: 
// Module Name: counter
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

module counter#(parameter n=2)(input clk, rst, en, output logic [n*4-1:0] leds);


    genvar i;
    logic [n-1:0] ovls;
    logic [n:0] pulses;
    assign pulses[0] = en;
    assign ovl = ovls[n-1];
    
    generate for(i=0; i < n; i = i + 1)
        begin : bcd
            assign pulses[i+1] = ovls[i] & pulses[i];
            cnt1dek one_dcade (.clk(clk), .rst(rst), .en(pulses[i]), .ovl(ovls[i]) , .out(leds[i*4+3:i*4]));
        end
    endgenerate
//        else if (en)
//            if(leds == 8'b10011001)
//                leds <='b0;
//            else if (leds[3:0]== 'd9)    
//            begin
//                leds[7:4] <= leds[7:4] + 1'b1;
//                leds[3:0] <= 'b0;
//            end
//            else
//                leds[3:0] <= leds[3:0] + 1'b1;
        
endmodule
