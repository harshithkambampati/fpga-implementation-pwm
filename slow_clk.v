`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.04.2025 20:15:07
// Design Name: 
// Module Name: slow_clk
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


module slow_clk(
    input clk,
    output slow_clk_en
    );
    reg [26:0]counter = 26'd0;
    always @(posedge clk)begin
    counter <= (counter == 249999)? 0: counter +1'b1;
    
    end
    
    assign slow_clk_en = (counter == 249999)?1'b1:1'b0;
endmodule
