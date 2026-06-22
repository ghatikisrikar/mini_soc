#!/bin/bash
# calling Verilator
verilator --binary -j 0 -Wall counter.v alu.v mux.v mini_soc.v mini_soc_tb.v --top mini_soc_tb --timing --CFLAGS "-std=c++20" --trace
# obj dir
cd obj_dir || { echo "obj_dir not found"; exit 1; }
# Compile simulation
make -f Vmini_soc_tb.mk Vmini_soc_tb || { echo "Compilation failed"; exit 1; }
# run simulation
./Vmini_soc_tb || { echo "Simulation failed"; exit 1; }
# view the waveform
gtkwave dump.vcd

