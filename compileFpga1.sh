#!bin/bash

yosys -p 'synth_ice40 -top top -json fpga1.json' fpga1.v
nextpnr-ice40 --hx4k --json fpga1.json --pcf fpga1.pcf --asc fpga1.asc --pcf-allow-unconstrained --package tq144
icepack fpga1.asc fpga1.bin
fallocate -l 2097152 fpga1.bin
