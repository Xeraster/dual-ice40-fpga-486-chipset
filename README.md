build with compileFpga0.sh or compileFpga1.sh

flash with:
sudo flashrom -p ft2232_spi:type=232h,divisor=6 -w fpga0.bin