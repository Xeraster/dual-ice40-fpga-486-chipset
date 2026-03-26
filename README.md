here are the files for the 32 bit dual fpga chipset. I'll try to keep it up to date but understand that I maintain this on a local offline git server and work with it using multiple different computers. Pushing it to github.com is a monumentally difficult task because of the endless errors that have to be overcome because of this. I really don't have time to spend an hour fighting with git every time I want to push changes so only important milestone changes will make it onto here. I was only able to get this code on here at all by manually uploading them via the webgui for example.

build with compileFpga0.sh or compileFpga1.sh

flash with:
sudo flashrom -p ft2232_spi:type=232h,divisor=6 -w fpga0.bin
