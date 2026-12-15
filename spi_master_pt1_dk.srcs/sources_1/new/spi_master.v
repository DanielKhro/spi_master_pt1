`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/30/2026 11:31:49 AM
// Design Name: 
// Module Name: spi_master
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


module spi_master(
    input sys_clk,
    input sys_rst_n,
    input spi_en,
    input [7:0] clk_div,
    input start,
    input [15:0] tx_data,
    input miso,
    
    output cs_n,
    output sclk,
    output mosi,
    output [15:0] rx_data,
    output busy,
    output done
    );
    
    wire fall_en;
    wire rise_en;
    wire clk_div_en;
    wire load;
    wire latch_rx;
    wire assert_cs;
    wire deassert_cs;
    /*
    module spi_clk_div(
    input sys_clk, // 50MHz
    input sys_rst_n, // active low
    input [7:0] clk_div, // divider val
    input en, // clock divider en
    
    output reg fall_en, 
    output reg rise_en
    );
    */
    spi_clk_div u_spi_clk_div (
        .sys_clk(sys_clk),
        .sys_rst_n(sys_rst_n),
        .clk_div(clk_div),
        .en(clk_div_en),
        .fall_en(fall_en),
        .rise_en(rise_en)
        );
        
    /*
    module spi_cs_ctrl(
    input sys_clk,
    input sys_rst_n,
    input assert_cs,
    input deassert_cs,
    
    output reg cs_n
    );
    */
    spi_cs_ctrl u_spi_cs_ctrl (
        .sys_clk(sys_clk),
        .sys_rst_n(sys_rst_n),
        .assert_cs(assert_cs),
        .deassert_cs(deassert_cs),
        .cs_n(cs_n)
    );
    
    /*
    module spi_fsm(
    input sys_clk,
    input sys_rst_n,
    input spi_en,
    input start,
    input fall_en,
    input rise_en,
    
    output reg sclk,
    output reg clk_div_en,
    output reg load,
    output reg latch_rx,
    output reg assert_cs,
    output reg deassert_cs,
    output reg busy,
    output reg done
    );
    */
    
    spi_fsm u_spi_fsm (
        .sys_clk(sys_clk),
        .sys_rst_n(sys_rst_n),
        .spi_en(spi_en),
        .start(start),
        .fall_en(fall_en),
        .rise_en(rise_en),
        .sclk(sclk),
        .clk_div_en(clk_div_en),
        .load(load),
        .latch_rx(latch_rx),
        .assert_cs(assert_cs),
        .deassert_cs(deassert_cs),
        .busy(busy),
        .done(done)
        );
        
     /*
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
     */
     
     spi_shift_reg u_spi_shift_reg(
        .sys_clk(sys_clk),
        .sys_rst_n(sys_rst_n),
        .fall_en(fall_en),
        .rise_en(rise_en),
        .load(load),
        .tx_data(tx_data),
        .miso(miso),
        .latch_rx(latch_rx),
        .mosi(mosi),
        .rx_data(rx_data)
     );
endmodule
