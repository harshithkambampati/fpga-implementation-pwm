`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.04.2025 05:44:53
// Design Name: 
// Module Name: debounce_button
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


module debounce_button(
    input clk,
    input inp_btn,
    output out_btn
    );
    wire out_1;
    
    dff dff0(clk,inp_btn,out_1);
    assign out_btn = ~inp_btn & out_1;
endmodule
