`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/29/2026 09:10:09 PM
// Design Name: 
// Module Name: spi_shift_reg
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


module spi_shift_reg(
    input sys_clk,
    input sys_rst_n,
    input fall_en,
    input rise_en,
    input load,
    input [15:0] tx_data,
    input miso,
    input latch_rx,
    
    output reg mosi,
    output reg [15:0] rx_data
    );
    
    reg [15:0] tx_shift_register;
    reg [15:0] rx_shift_register;
    
    always @(posedge sys_clk) begin
        if (!sys_rst_n) begin
            tx_shift_register <= 16'b0;
            rx_shift_register <= 16'b0;
            rx_data           <= 16'b0;
            mosi              <= 1'b0;
        end
        else begin
            if(load) begin
                tx_shift_register <= tx_data;
            end
            else if (fall_en) begin
                mosi              <= tx_shift_register[15];
                tx_shift_register <= {tx_shift_register [14:0], 1'b0}; 
            end
            if (rise_en) begin
                rx_shift_register <= {rx_shift_register [14:0], miso};
            end
            if (latch_rx) begin
                rx_data <= rx_shift_register;
            end
        end
    end
endmodule
