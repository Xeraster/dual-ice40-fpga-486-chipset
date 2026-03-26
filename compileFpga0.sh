#!bin/bash

yosys -p 'synth_ice40 -top top -json fpga0.json' fpga0.v
nextpnr-ice40 --hx4k --json fpga0.json --pcf fpga0.pcf --asc fpga0.asc --pcf-allow-unconstrained --package tq144
icepack fpga0.asc fpga0.bin
fallocate -l 2097152 fpga0.bin
