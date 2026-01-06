cat << 'EOF' > README.md
# FPGA-Based Traffic Light Controller with Priority System 🚦

This project implements a traffic light controller using Verilog HDL on an FPGA.
It includes a priority override system for emergency vehicles.

## Features
- FSM-based traffic light control
- Emergency priority override
- Clock divider for timing
- FPGA deployable (Xilinx Spartan)

## Tools
- Verilog HDL
- Vivado / ModelSim

## Folder Structure
src/        → Verilog modules  
sim/        → Testbench  
constraints → FPGA pin mapping  
docs/       → Diagrams & documentation  

## License
MIT
EOF
