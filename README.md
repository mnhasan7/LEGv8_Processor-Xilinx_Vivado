# 32-bit single-cycle LEGv8 processor

Our team built a 32-bit processor in VHDL for ECGR 3183 at UNC Charlotte. The goal was to understand how a processor executes an instruction in one clock cycle, from reading the registers to writing back the result.

We used **Xilinx Vivado 2024.1** to simulate the design. The datapath testbench feeds in a short sequence of LEGv8 instructions so you can follow how the control unit selects an operation and how the ALU responds.

## Run the simulation

1. Open [32_Bit_Processor.xpr](32_Bit_Processor/32_Bit_Processor.xpr) in Vivado.
2. Under **Simulation Sources**, check that `tb_Datapath` is set as the simulation top.
3. Select **Run Simulation → Run Behavioral Simulation**. Watch `instruction` and `zero` as you step through the waveform.

The [project report](Project%20Report.pdf) includes the datapath diagram, instruction formats, and simulation results.
