`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2026 03:06:13 PM
// Design Name: 
// Module Name: tb_spi_master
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


module tb_spi_master();

    reg sys_clk;
    reg sys_rst_n;
    reg spi_en;
    reg [7:0] clk_div;
    reg start;
    reg [15:0] tx_data;
    reg miso;
    
    reg [15:0] miso_frame;
    integer i;
    
    wire cs_n;
    wire sclk;
    wire mosi;
    wire [15:0] rx_data;
    wire busy;
    wire done;
    
    spi_master uut_spi_master(
        .sys_clk(sys_clk),
        .sys_rst_n(sys_rst_n),
        .spi_en(spi_en),
        .clk_div(clk_div),
        .start(start),
        .tx_data(tx_data),
        .miso(miso),
        .cs_n(cs_n),
        .sclk(sclk),
        .mosi(mosi),
        .rx_data(rx_data),
        .busy(busy),
        .done(done)
        );
        
always #10 sys_clk = ~sys_clk;

    initial begin
        sys_rst_n   = 1'b0;
        spi_en      = 1'b0;
        clk_div     = 8'b0;
        sys_clk     = 1'b0;
        start       = 1'b0;
        tx_data     = 16'b0;
        miso_frame  = 16'h1940;
        miso        = 1'b0;
        
        // T1
        repeat (5) @(posedge sys_clk);
        sys_rst_n   <= 1'b1;
        @(posedge sys_clk);
        
        // T2
        clk_div <= 8'd2;
        spi_en  <= 1'b1;
        tx_data <= 16'hA5C3;
        start   <= 1'b1;
        @(posedge sys_clk);
        start   <= 1'b0;
        
        // T3
        for(i = 15; i >= 0; i = i - 1)begin
            @(negedge sclk);
            miso <= miso_frame[i];
            if(i == 14) begin
                start <= 1'b1;
                @(posedge sys_clk);
                start <= 1'b0;
            end
        end
        
        @(posedge done);
        @(posedge sys_clk);
        
        // T5
        repeat (5) @(posedge sys_clk);
        start <= 1'b1;
        @(posedge sys_clk);
        start <= 1'b0;
        
        for(i = 15; i >= 0; i = i - 1) begin
            @(negedge sclk);
            miso <= miso_frame[i];
        end
        
        @(posedge done);
        @(posedge sys_clk);
        
        spi_en <= 1'b0;
        start  <= 1'b1;
        @(posedge sys_clk);
        start  <= 1'b0;
        repeat (5) @(posedge sys_clk);
        
        $finish;
        
    end
endmodule
