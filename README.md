# ECE 520 SPI Master Pt. 1

# Overview
This design project is the basis of designing a SPI. From developing a sclk, a divider of the sclk, the different states of the spi and so on, this project provides the basis for implementing an SPI. All design and simulation sources were developed in Vivado. The modules were proven to work correctly from the testbench simulation sources. Screenshots of such waveforms is also provided in a separate folder for viewing. 

# Design Summary
The system is designed off 5 different design sources:
- Clock Divider (spi_clk_div.v)
    - Takes a given input to divide the source clock of the SPI system
    - SCLK Freq = sys_clk / (2 * (clk_div + 1))
- Shift Register (spi_shift_reg.v)
    - Handles all the serial data processing by shifting transmitting data out on MOSI. 
    - Transfer completes when data is latched onto rx_data
- Chip Select Controller (spi_cs_ctrl.v)
    - Manages the chip select output
    - LOW when transferring data then idles HIGH when finished
- FSM Controller (spi_fsm.v)
    - FSM has 3 stages: IDLE, TRANSFER, and DONE
    - Drives control signals to the three submodules while controlling the busy and done signals
- Top-level Integration (spi_master.v)
    - Simply instantiates all the submodules and their internal signals

All design sources were then properly tested through testbenching with waveform screenshots in the "Photos" folder.

# Known Issues
None were observed during testing. The SPI is functioning as it should. 

# References
- SPI Overview
- Design Project Pt. 1 PDF
- PMOD ALS Reference Manual