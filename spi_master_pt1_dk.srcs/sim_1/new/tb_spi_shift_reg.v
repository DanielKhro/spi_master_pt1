`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/30/2026 01:38:22 PM
// Design Name: 
// Module Name: tb_spi_shift_reg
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


module tb_spi_shift_reg();

    reg sys_clk;
    reg sys_rst_n;
    reg fall_en;
    reg rise_en;
    reg load;
    reg [15:0] tx_data;
    reg miso;
    reg latch_rx;
    
    wire mosi;
    wire [15:0] rx_data;
    
    integer i;
    
    spi_shift_reg uut_spi_shift_reg (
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
    
    always #10 sys_clk = ~sys_clk;
    
    initial begin
        sys_clk     = 1'b0;
        fall_en     = 1'b0;
        rise_en     = 1'b0;
        load        = 1'b0;
        tx_data     = 16'b0;
        miso        = 1'b0;
        latch_rx    = 1'b0;
        
        // T1
        sys_rst_n <= 1'b0;
        repeat (5) @(posedge sys_clk);
        @(negedge sys_clk);
        sys_rst_n <= 1'b1;
        
        // T2
        load    <= 1'b1;
        tx_data <= 16'hA5C3;
        @(posedge sys_clk);
        load    <= 1'b0;
        
        for(i = 0; i < 16; i = i + 1) begin
            @(negedge sys_clk);
                fall_en = 1'b1;
                rise_en = 1'b0;
            
            if (i < 8)
                miso = 1'b1;
            else
                miso = 1'b0;
            
            @(negedge sys_clk);
                fall_en = 1'b0;
                rise_en = 1'b1;
            
            @(posedge sys_clk);
            end
            
            @(negedge sys_clk);
            rise_en  = 1'b0;
            latch_rx = 1'b1;
            
        end
endmodule
