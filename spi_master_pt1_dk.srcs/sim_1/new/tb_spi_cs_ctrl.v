`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/30/2026 03:19:14 PM
// Design Name: 
// Module Name: tb_spi_cs_ctrl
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

module tb_spi_cs_ctrl();

    reg sys_clk;
    reg sys_rst_n;
    reg assert_cs;
    reg deassert_cs;
    
    wire cs_n;

spi_cs_ctrl uut_spi_cs_ctrl (
    .sys_clk(sys_clk),
    .sys_rst_n(sys_rst_n),
    .assert_cs(assert_cs),
    .deassert_cs(deassert_cs),
    .cs_n(cs_n)
    );

always #10 sys_clk = ~sys_clk;

initial begin
    sys_clk     <= 1'b0;
    assert_cs   <= 1'b0;
    deassert_cs <= 1'b0;
    // T1
    sys_rst_n   <= 1'b0;
    repeat (5) @(posedge sys_clk);
    sys_rst_n   <= 1'b1;
    
    // T2
    assert_cs   <= 1'b1;
    @(posedge sys_clk);
    assert_cs   <= 1'b0;
    repeat (5) @(posedge sys_clk);
    
    // T3
    deassert_cs <= 1'b1;
    @(posedge sys_clk);
    deassert_cs <= 1'b0;
    repeat (5) @(posedge sys_clk);
    
    end
endmodule
