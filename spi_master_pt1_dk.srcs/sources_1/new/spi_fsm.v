`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/29/2026 10:30:20 PM
// Design Name: 
// Module Name: spi_fsm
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
    
    localparam IDLE     = 2'd0;
    localparam TRANSFER = 2'd1;
    localparam DONE     = 2'd2;
    
    reg [4:0] count;
    reg [1:0] state;
    
    always @(posedge sys_clk) begin
        if(!sys_rst_n) begin
            state <= IDLE;
            count <= 5'd0;
            sclk <= 1'b1;
            busy <= 1'b0;
            done <= 1'b0;
            clk_div_en <= 1'b0;
            load <= 1'b0;
            latch_rx <= 1'b0;
            assert_cs <= 1'b0;
            deassert_cs <= 1'b0;
        end
        else begin
            load        <= 1'b0; // One cycle
            assert_cs   <= 1'b0; 
            latch_rx    <= 1'b0;
            deassert_cs <= 1'b0;
            done        <= 1'b0;
            
            case (state)
                IDLE: begin
                    sclk       <= 1'b1;
                    busy       <= 1'b0;
                    clk_div_en <= 1'b0;
                    count      <= 5'd0;
                if (start && spi_en) begin
                    state       <= TRANSFER;
                    load        <= 1'b1;
                    assert_cs   <= 1'b1;
                    busy        <= 1'b1;
                    clk_div_en  <= 1'b1;
                    end
                end
            
            TRANSFER: begin
                busy       <= 1'b1;
                clk_div_en <= 1'b1;
                
                if(fall_en) begin
                    sclk <= 1'b0;
                end
                
                else if(rise_en) begin
                    count <= count + 5'd1;
                    sclk <= 1'b1;
                    
                    if(count == 5'd15) begin
                        state       <= DONE;
                        latch_rx    <= 1'b1;
                        done        <= 1'b1;
                        deassert_cs <= 1'b1;
                        clk_div_en  <= 1'b0;
                    end
                end
            end     
            
            DONE: begin
                state       <= IDLE;
                count       <= 5'd0;
                sclk        <= 1'b1;
                clk_div_en  <= 1'b0;
                busy        <= 1'b0;
            end  
            
            endcase
        end
    end
    
endmodule
