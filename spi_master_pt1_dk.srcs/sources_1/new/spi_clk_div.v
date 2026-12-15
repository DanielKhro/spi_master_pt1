`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/29/2026 12:36:16 PM
// Design Name: 
// Module Name: spi_clk_div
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

module spi_clk_div(
    input sys_clk, // 50MHz
    input sys_rst_n, // active low
    input [7:0] clk_div, // divider val
    input en, // clock divider en
    
    output reg fall_en, 
    output reg rise_en
    );
    
    integer counter;
    reg     phase;
    
    always @(posedge sys_clk) begin
        if (!sys_rst_n) begin
            fall_en <= 1'b0;
            rise_en <= 1'b0;
            counter <= 0;
            phase   <= 1'b0;
        end
        else if (!en) begin
            phase <= 1'b0;
            counter <= 0;
            fall_en <= 1'b0;
            rise_en <= 1'b0;
        end
        else begin
            fall_en <= 1'b0;
            rise_en <= 1'b0;
            
            if(counter >= clk_div)begin
                counter <= 0; // <= next cycle
                if (phase == 1'b0)
                    fall_en <= 1'b1;
                else
                    rise_en <= 1'b1;
                    
                phase <= ~phase;
            end
            else begin
                counter <= counter + 1;
            end
        end
    end
    
endmodule

