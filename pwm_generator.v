`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.03.2025 04:00:47
// Design Name: 
// Module Name: pwm_generator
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


module pwm_generator(
    input rst,
    input clk, // clock 100Mhz
    input [6:0] duty_cycle,
    output reg signal_out // signal generated with duty cycle and 1Mhz
    );
reg [6:0]on_counter =8'b0;
reg [6:0]off_counter=8'b0;
parameter on_state =1'b1;parameter off_state =1'b0;
reg state =0;
always@(posedge clk)
begin 
if(rst)
begin signal_out =1'b0; end
if(duty_cycle <= 7'd95)begin
if(state ==on_state)
begin
    if(on_counter != duty_cycle)
        begin
            on_counter <= on_counter +1;
            signal_out <=1'b1;
        end
    else
        begin
            state <= off_state;
            on_counter <=7'b0;
    end

end
else 
begin
    if(off_counter != 100-duty_cycle)
        begin
            off_counter <= off_counter + 1;
            signal_out <=1'b0;
            end
    else 
        begin 
            state <= on_state ; 
            off_counter <=8'b0;
            signal_out <= 1'b1;
        end
end
end
else begin signal_out <=1;end
end
endmodule