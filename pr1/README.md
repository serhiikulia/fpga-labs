# Tang Nano 9K FPGA Project

## Hardware

- Board: Sipeed Tang Nano 9K
- FPGA: Gowin GW1NR-LV9QN88PC6/I5
- Clock: 27 MHz

## Toolchain

- Yosys
- nextpnr-himbaechel
- Project Apicula
- openFPGALoader
- Icarus Verilog
- Verilator
- Verible
- GTKWave
- FPGA Tools for Eclipse

## Commands

| Command    | Description          |
|------------|----------------------|
| make       | Build bitstream      |
| make load  | Load into SRAM       |
| make flash | Program flash        |
| make lint  | Check HDL code       |
| make sim   | Run simulation       |
| make wave  | Open GTKWave         |
| make clean | Remove build files   |
| make detect| Detect FPGA          |
