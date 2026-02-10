`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.04.2025 18:24:02
// Design Name: 
// Module Name: Top_Module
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


module Top_Module(
    input rst,
    input clk, // clock 100Mhz
    input up,
    input down,
    output signal_out
    );
    
    reg [6:0]pwm_percent = 7'd25;
    wire out_up,out_down; 
    wire div_clk;
    reg [6:0]pwm;
    //reg [26:0] delay_count =10'b0;
    clock_divider cd(clk,rst,div_clk);
    debounce_button db_up(div_clk,up,out_up);
    debounce_button db_rst(div_clk,rst,out_rst);
    debounce_button db_down(div_clk,down,out_down);
    pwm_generator pwm_gen(out_rst,clk,pwm,signal_out);
    
    
    always @(posedge div_clk)begin
    if(out_rst)begin pwm_percent <= 7'd0;end
    if(out_up)
    begin 
    pwm_percent <= (pwm_percent<=7'd100)?pwm_percent +7'd5:7'd100;
    end
    else if(out_down)
    begin 
    pwm_percent <= (pwm_percent>=7'd0)?pwm_percent -7'd5:7'd0;
    end  
    else begin pwm_percent <= pwm_percent;
    end
    end
endmodule
