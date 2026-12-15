`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/29/2026 10:14:25 PM
// Design Name: 
// Module Name: spi_cs_ctrl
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


module spi_cs_ctrl(
    input sys_clk,
    input sys_rst_n,
    input assert_cs,
    input deassert_cs,
    
    output reg cs_n
    );
    
    always @(posedge sys_clk) begin
        if(!sys_rst_n) begin
            cs_n <= 1'b1;
        end
        else begin
            if(deassert_cs) begin
                cs_n <= 1'b1;
            end
            else if(assert_cs) begin
                cs_n <= 1'b0;
            end
            else begin
                cs_n <= cs_n;
            end
        end
    end
endmodule
