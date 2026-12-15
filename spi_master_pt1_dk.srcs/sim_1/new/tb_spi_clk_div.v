`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/30/2026 12:57:32 PM
// Design Name: 
// Module Name: tb_spi_clk_div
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


module tb_spi_clk_div();

    reg sys_clk; // 50MHz
    reg sys_rst_n; // active low
    reg [7:0] clk_div; // divider val
    reg en; // clock divider en
    
    wire fall_en; 
    wire rise_en;
    
    spi_clk_div uut_spi_clk_div(
        .sys_clk(sys_clk),
        .sys_rst_n(sys_rst_n),
        .clk_div(clk_div),
        .en(en),
        .fall_en(fall_en),
        .rise_en(rise_en)
        );
    
    always #10 sys_clk = ~sys_clk;
    
    initial begin
        sys_clk     = 1'b0;
        sys_rst_n   = 1'b0;
        clk_div     = 8'd0;
        en          = 1'b0;
        
        // T1
        repeat (5) @(posedge sys_clk);
        @(negedge sys_clk);
        sys_rst_n <= 1'b1;
        @(posedge sys_clk);
        
        // T2
        @(negedge sys_clk);
        clk_div <= 8'd2;
        en <= 1'b1;
        repeat (10) @(posedge sys_clk);
        
        // T3
        @(negedge sys_clk);
        en <= 1'b0;
        repeat (3) @(posedge sys_clk);
        
        // T4
        @(negedge sys_clk);
        clk_div <= 8'd0;
        en <= 1'b1;
        repeat (10) @(posedge sys_clk);
        
        @(negedge sys_clk);
        
    end
endmodule
