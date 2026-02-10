`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.04.2025 12:57:33
// Design Name: 
// Module Name: clock_divider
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


module clock_divider( input clock,input reset,output reg divided_clock);
    
    reg [4:0] delay_counter = 0;
    always @(posedge clock or posedge reset) begin
        if (reset) begin
            delay_counter <= 5'd0;
            divided_clock <= 1'b0;
        end else if (delay_counter == 5'd24) begin
            delay_counter <= 5'd0;
            divided_clock <= ~divided_clock;
        end else begin
            delay_counter <= delay_counter + 1;
        end
    end

endmodule
