`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/13/2026 11:11:29 PM
// Design Name: 
// Module Name: tb_spi_fsm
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


module tb_spi_fsm();
    
    reg sys_clk;
    reg sys_rst_n;
    reg spi_en;
    reg start;
    reg fall_en;
    reg rise_en;
    
    wire sclk;
    wire clk_div_en;
    wire load;
    wire latch_rx;
    wire assert_cs;
    wire deassert_cs;
    wire busy;
    wire done;
    
    integer i;
    
spi_fsm uut_spi_fsm(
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
    
always #10 sys_clk = ~sys_clk;

initial begin
    sys_clk     = 1'b0;
    sys_rst_n   = 1'b0;
    spi_en      = 1'b0;
    start       = 1'b0;
    fall_en     = 1'b0;
    rise_en     = 1'b0;
    
    sys_rst_n <= 1'b0;
    repeat (5) @(posedge sys_clk);
    sys_rst_n <= 1'b1;
    @(posedge sys_clk);
    
    // T2
    spi_en <= 1'b1;
    start  <= 1'b1;
    @(posedge sys_clk);
    start  <= 1'b0;
    @(posedge sys_clk);
    
    for(i = 0; i < 16; i = i + 1) begin
        @(posedge sys_clk);
            fall_en <= 1'b1;
            rise_en <= 1'b0;
        if(i == 1) begin
            start <= 1'b1; // T4
        end
        else
            start <= 1'b0;
        @(posedge sys_clk);
            fall_en <= 1'b0;
            rise_en <= 1'b1;
            start   <= 1'b0;
    end
        @(posedge sys_clk);
            fall_en <= 1'b0;
            rise_en <= 1'b0;
            start   <= 1'b0;
            
        repeat (5) @(posedge sys_clk);
        $finish;
    
    end
endmodule
