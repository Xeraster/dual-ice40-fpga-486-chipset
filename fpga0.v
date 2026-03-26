/*
fpga 0 - address decoding, wait states, usb, and a fuck ton of other shit
*/

`include "utils.v"

// https://www.fpga4student.com/2017/08/verilog-code-for-clock-divider-on-fpga.html
// fpga4student.com: FPGA projects, VHDL projects, Verilog projects
// Verilog project: Verilog code for clock divider on FPGA
// Top level Verilog code for clock divider on FPGA
module clockDivider(clock_in,clock_out);
input clock_in; // input clock on FPGA
output reg clock_out; // output clock after dividing the input clock by divisor
reg[27:0] counter=28'd0;
parameter DIVISOR = 28'd32000;
// The frequency of the output clk_out
//  = The frequency of the input clk_in divided by DIVISOR
// For example: Fclk_in = 50Mhz, if you want to get 1Hz signal to blink LEDs
// You will modify the DIVISOR parameter value to 28'd50.000.000
// Then the frequency of the output clk_out = 50Mhz/50.000.000 = 1Hz
always @(posedge clock_in)
begin
 counter <= counter + 28'd1;
 if(counter>=(DIVISOR-1))
  counter <= 28'd0;

 clock_out <= (counter<DIVISOR/2)?1'b1:1'b0;

end
endmodule

// divide clock_in by 3 and output on clock_out
module clockDividerX3(clock_in,clock_out);
input clock_in; // input clock on FPGA
output reg clock_out; // output clock after dividing the input clock by divisor
reg[27:0] counter=28'd0;
parameter DIVISOR = 28'd3;  //divide by 3
// The frequency of the output clk_out
//  = The frequency of the input clk_in divided by DIVISOR
// For example: Fclk_in = 50Mhz, if you want to get 1Hz signal to blink LEDs
// You will modify the DIVISOR parameter value to 28'd50.000.000
// Then the frequency of the output clk_out = 50Mhz/50.000.000 = 1Hz
always @(posedge clock_in)
begin
 counter <= counter + 28'd1;
 if(counter>=(DIVISOR-1))
  counter <= 28'd0;

 clock_out <= (counter<DIVISOR/2)?1'b1:1'b0;

end
endmodule

//ok well I can't get a 10 kazillion pin logic analyzer but maybe I can get the chipset to be the logic analyzer
module logger(
    input[31:0] address,      //32 bit
    
    input BE0,
    input BE1,
    input BE2,
    input BE3,
    input TE0,
    input TE1,
    input TE2,
    input TE3,
    input WR,
    input MIO,
    input DC,
    //11 bits = 43 bits so far

    input ADS,
    input isabus_en,
    input rom_en,
    input sram_en,
    input lcd_en,
    input BS8,
    input BS16,
    input RDY,
    input BRDY,
    //9 bits = 52 bits so far
    
    input trigger,      //whatever condition you're using to trigger this
    output sck,
    output sdo,
    input serial_clock  //the clock used for driving the serial connection
);

//67 bits worth of go fuck yourself
reg[66:0] thisOne = 67'b0;
wire[66:0] thisOne_w;
assign thisOne_w = thisOne;

reg[66:0] thisTwo = 67'b0;
wire[66:0] thisTwo_w;
assign thisTwo_w = thisTwo;

reg[66:0] this3 = 67'b0;
wire[66:0] this3_w;
assign this3_w = this3;

reg[66:0] this4 = 67'b0;
wire[66:0] this4_w;
assign this4_w = this4;

reg[66:0] this5= 67'b0;
wire[66:0] this5_w;
assign this5_w = this5;

reg[66:0] this6 = 67'b0;
wire[66:0] this6_w;
assign this6_w = this6;

reg[66:0] this7 = 67'b0;
wire[66:0] this7_w;
assign this7_w = this7;

reg[66:0] this8 = 67'b0;
wire[66:0] this8_w;
assign this8_w = this8;

reg[66:0] this9 = 67'b0;
wire[66:0] this9_w;
assign this9_w = this9;

reg[66:0] this10 = 67'b0;
wire[66:0] this10_w;
assign this10_w = this10;

reg[66:0] this11 = 67'b0;
wire[66:0] this11_w;
assign this11_w = this11;

reg[66:0] this12 = 67'b0;
wire[66:0] this12_w;
assign this12_w = this12;

reg[66:0] this13 = 67'b0;
wire[66:0] this13_w;
assign this13_w = this13;

reg[66:0] this14 = 67'b0;
wire[66:0] this14_w;
assign this14_w = this14;

reg[66:0] this15 = 67'b0;
wire[66:0] this15_w;
assign this15_w = this15;

reg[66:0] this16 = 67'b0;
wire[66:0] this16_w;
assign this16_w = this16;

//wire[5:0] index = 5'b0;//this never works but it would be REALLY GREAT if it actually did
reg[5:0] index_i = 6'b0;
wire index;
assign index = index_i;
reg[10:0] oindex = 11'b0;
reg finished_i = 0;
wire finished;
assign finished = finished_i;

//this is REALLY STUPID but it's also so simple that it'll probably take writing fewer tests to debug and fix all the not working stuff
always@(posedge trigger) 
begin
    if (index_i == 0) begin
        thisOne[31:0] <= address;
        thisOne[32] <= BE0;
        thisOne[33] <= BE1;
        thisOne[34] <= BE2;
        thisOne[35] <= BE3;
        thisOne[36] <= TE0;
        thisOne[37] <= TE1;
        thisOne[38] <= TE2;
        thisOne[39] <= TE3;
        thisOne[40] <= WR;
        thisOne[41] <= MIO;
        thisOne[42] <= DC;
        thisOne[43] <= ADS;
        thisOne[44] <= isabus_en;
        thisOne[45] <= rom_en;
        thisOne[46] <= sram_en;
        thisOne[47] <= lcd_en;
        thisOne[48] <= BS8;
        thisOne[49] <= BS16;
        thisOne[50] <= RDY;
        thisOne[51] <= BRDY;
        thisOne[66:52] <= 14'b0;
        index_i <= index_i + 1;
    end else if (index_i == 1) begin
        thisTwo[31:0] <= address;
        thisTwo[32] <= BE0;
        thisTwo[33] <= BE1;
        thisTwo[34] <= BE2;
        thisTwo[35] <= BE3;
        thisTwo[36] <= TE0;
        thisTwo[37] <= TE1;
        thisTwo[38] <= TE2;
        thisTwo[39] <= TE3;
        thisTwo[40] <= WR;
        thisTwo[41] <= MIO;
        thisTwo[42] <= DC;
        thisTwo[43] <= ADS;
        thisTwo[44] <= isabus_en;
        thisTwo[45] <= rom_en;
        thisTwo[46] <= sram_en;
        thisTwo[47] <= lcd_en;
        thisTwo[48] <= BS8;
        thisTwo[49] <= BS16;
        thisTwo[50] <= RDY;
        thisTwo[51] <= BRDY;
        thisTwo[66:52] <= 14'b0;
        index_i <= index_i + 1;
    end else if (index_i == 2) begin
        this3[31:0] <= address;
        this3[32] <= BE0;
        this3[33] <= BE1;
        this3[34] <= BE2;
        this3[35] <= BE3;
        this3[36] <= TE0;
        this3[37] <= TE1;
        this3[38] <= TE2;
        this3[39] <= TE3;
        this3[40] <= WR;
        this3[41] <= MIO;
        this3[42] <= DC;
        this3[43] <= ADS;
        this3[44] <= isabus_en;
        this3[45] <= rom_en;
        this3[46] <= sram_en;
        this3[47] <= lcd_en;
        this3[48] <= BS8;
        this3[49] <= BS16;
        this3[50] <= RDY;
        this3[51] <= BRDY;
        this3[66:52] <= 14'b0;
        index_i <= index_i + 1;
    end else if (index_i == 3) begin
        this4[31:0] <= address;
        this4[32] <= BE0;
        this4[33] <= BE1;
        this4[34] <= BE2;
        this4[35] <= BE3;
        this4[36] <= TE0;
        this4[37] <= TE1;
        this4[38] <= TE2;
        this4[39] <= TE3;
        this4[40] <= WR;
        this4[41] <= MIO;
        this4[42] <= DC;
        this4[43] <= ADS;
        this4[44] <= isabus_en;
        this4[45] <= rom_en;
        this4[46] <= sram_en;
        this4[47] <= lcd_en;
        this4[48] <= BS8;
        this4[49] <= BS16;
        this4[50] <= RDY;
        this4[51] <= BRDY;
        this4[66:52] <= 14'b0;
        index_i <= index_i + 1;
    end else if (index_i == 4) begin
        this5[31:0] <= address;
        this5[32] <= BE0;
        this5[33] <= BE1;
        this5[34] <= BE2;
        this5[35] <= BE3;
        this5[36] <= TE0;
        this5[37] <= TE1;
        this5[38] <= TE2;
        this5[39] <= TE3;
        this5[40] <= WR;
        this5[41] <= MIO;
        this5[42] <= DC;
        this5[43] <= ADS;
        this5[44] <= isabus_en;
        this5[45] <= rom_en;
        this5[46] <= sram_en;
        this5[47] <= lcd_en;
        this5[48] <= BS8;
        this5[49] <= BS16;
        this5[50] <= RDY;
        this5[51] <= BRDY;
        this5[66:52] <= 14'b0;
        index_i <= index_i + 1;
    end else if (index_i == 5) begin
        this6[31:0] <= address;
        this6[32] <= BE0;
        this6[33] <= BE1;
        this6[34] <= BE2;
        this6[35] <= BE3;
        this6[36] <= TE0;
        this6[37] <= TE1;
        this6[38] <= TE2;
        this6[39] <= TE3;
        this6[40] <= WR;
        this6[41] <= MIO;
        this6[42] <= DC;
        this6[43] <= ADS;
        this6[44] <= isabus_en;
        this6[45] <= rom_en;
        this6[46] <= sram_en;
        this6[47] <= lcd_en;
        this6[48] <= BS8;
        this6[49] <= BS16;
        this6[50] <= RDY;
        this6[51] <= BRDY;
        this6[66:52] <= 14'b0;
        index_i <= index_i + 1;
    end else if (index_i == 6) begin
        this7[31:0] <= address;
        this7[32] <= BE0;
        this7[33] <= BE1;
        this7[34] <= BE2;
        this7[35] <= BE3;
        this7[36] <= TE0;
        this7[37] <= TE1;
        this7[38] <= TE2;
        this7[39] <= TE3;
        this7[40] <= WR;
        this7[41] <= MIO;
        this7[42] <= DC;
        this7[43] <= ADS;
        this7[44] <= isabus_en;
        this7[45] <= rom_en;
        this7[46] <= sram_en;
        this7[47] <= lcd_en;
        this7[48] <= BS8;
        this7[49] <= BS16;
        this7[50] <= RDY;
        this7[51] <= BRDY;
        this7[66:52] <= 14'b0;
        index_i <= index_i + 1;
    end else if (index_i == 7) begin
        this8[31:0] <= address;
        this8[32] <= BE0;
        this8[33] <= BE1;
        this8[34] <= BE2;
        this8[35] <= BE3;
        this8[36] <= TE0;
        this8[37] <= TE1;
        this8[38] <= TE2;
        this8[39] <= TE3;
        this8[40] <= WR;
        this8[41] <= MIO;
        this8[42] <= DC;
        this8[43] <= ADS;
        this8[44] <= isabus_en;
        this8[45] <= rom_en;
        this8[46] <= sram_en;
        this8[47] <= lcd_en;
        this8[48] <= BS8;
        this8[49] <= BS16;
        this8[50] <= RDY;
        this8[51] <= BRDY;
        this8[66:52] <= 14'b0;
        index_i <= index_i + 1;
    end else if (index_i == 8) begin
        this9[31:0] <= address;
        this9[32] <= BE0;
        this9[33] <= BE1;
        this9[34] <= BE2;
        this9[35] <= BE3;
        this9[36] <= TE0;
        this9[37] <= TE1;
        this9[38] <= TE2;
        this9[39] <= TE3;
        this9[40] <= WR;
        this9[41] <= MIO;
        this9[42] <= DC;
        this9[43] <= ADS;
        this9[44] <= isabus_en;
        this9[45] <= rom_en;
        this9[46] <= sram_en;
        this9[47] <= lcd_en;
        this9[48] <= BS8;
        this9[49] <= BS16;
        this9[50] <= RDY;
        this9[51] <= BRDY;
        this9[66:52] <= 14'b0;
        index_i <= index_i + 1;
    end else if (index_i == 9) begin
        this10[31:0] <= address;
        this10[32] <= BE0;
        this10[33] <= BE1;
        this10[34] <= BE2;
        this10[35] <= BE3;
        this10[36] <= TE0;
        this10[37] <= TE1;
        this10[38] <= TE2;
        this10[39] <= TE3;
        this10[40] <= WR;
        this10[41] <= MIO;
        this10[42] <= DC;
        this10[43] <= ADS;
        this10[44] <= isabus_en;
        this10[45] <= rom_en;
        this10[46] <= sram_en;
        this10[47] <= lcd_en;
        this10[48] <= BS8;
        this10[49] <= BS16;
        this10[50] <= RDY;
        this10[51] <= BRDY;
        this10[66:52] <= 14'b0;
        index_i <= index_i + 1;
    end else if (index_i == 10) begin
        this11[31:0] <= address;
        this11[32] <= BE0;
        this11[33] <= BE1;
        this11[34] <= BE2;
        this11[35] <= BE3;
        this11[36] <= TE0;
        this11[37] <= TE1;
        this11[38] <= TE2;
        this11[39] <= TE3;
        this11[40] <= WR;
        this11[41] <= MIO;
        this11[42] <= DC;
        this11[43] <= ADS;
        this11[44] <= isabus_en;
        this11[45] <= rom_en;
        this11[46] <= sram_en;
        this11[47] <= lcd_en;
        this11[48] <= BS8;
        this11[49] <= BS16;
        this11[50] <= RDY;
        this11[51] <= BRDY;
        this11[66:52] <= 14'b0;
        index_i <= index_i + 1;
    end else if (index_i == 11) begin
        this12[31:0] <= address;
        this12[32] <= BE0;
        this12[33] <= BE1;
        this12[34] <= BE2;
        this12[35] <= BE3;
        this12[36] <= TE0;
        this12[37] <= TE1;
        this12[38] <= TE2;
        this12[39] <= TE3;
        this12[40] <= WR;
        this12[41] <= MIO;
        this12[42] <= DC;
        this12[43] <= ADS;
        this12[44] <= isabus_en;
        this12[45] <= rom_en;
        this12[46] <= sram_en;
        this12[47] <= lcd_en;
        this12[48] <= BS8;
        this12[49] <= BS16;
        this12[50] <= RDY;
        this12[51] <= BRDY;
        this12[66:52] <= 14'b0;
        index_i <= index_i + 1;
    end else if (index_i == 12) begin
        this13[31:0] <= address;
        this13[32] <= BE0;
        this13[33] <= BE1;
        this13[34] <= BE2;
        this13[35] <= BE3;
        this13[36] <= TE0;
        this13[37] <= TE1;
        this13[38] <= TE2;
        this13[39] <= TE3;
        this13[40] <= WR;
        this13[41] <= MIO;
        this13[42] <= DC;
        this13[43] <= ADS;
        this13[44] <= isabus_en;
        this13[45] <= rom_en;
        this13[46] <= sram_en;
        this13[47] <= lcd_en;
        this13[48] <= BS8;
        this13[49] <= BS16;
        this13[50] <= RDY;
        this13[51] <= BRDY;
        this13[66:52] <= 14'b0;
        index_i <= index_i + 1;
    end else if (index_i == 13) begin
        this14[31:0] <= address;
        this14[32] <= BE0;
        this14[33] <= BE1;
        this14[34] <= BE2;
        this14[35] <= BE3;
        this14[36] <= TE0;
        this14[37] <= TE1;
        this14[38] <= TE2;
        this14[39] <= TE3;
        this14[40] <= WR;
        this14[41] <= MIO;
        this14[42] <= DC;
        this14[43] <= ADS;
        this14[44] <= isabus_en;
        this14[45] <= rom_en;
        this14[46] <= sram_en;
        this14[47] <= lcd_en;
        this14[48] <= BS8;
        this14[49] <= BS16;
        this14[50] <= RDY;
        this14[51] <= BRDY;
        this14[66:52] <= 14'b0;
        index_i <= index_i + 1;
    end else if (index_i == 14) begin
        this15[31:0] <= address;
        this15[32] <= BE0;
        this15[33] <= BE1;
        this15[34] <= BE2;
        this15[35] <= BE3;
        this15[36] <= TE0;
        this15[37] <= TE1;
        this15[38] <= TE2;
        this15[39] <= TE3;
        this15[40] <= WR;
        this15[41] <= MIO;
        this15[42] <= DC;
        this15[43] <= ADS;
        this15[44] <= isabus_en;
        this15[45] <= rom_en;
        this15[46] <= sram_en;
        this15[47] <= lcd_en;
        this15[48] <= BS8;
        this15[49] <= BS16;
        this15[50] <= RDY;
        this15[51] <= BRDY;
        this15[66:52] <= 14'b0;
        index_i <= index_i + 1;
    end else if (index_i == 15) begin
        this16[31:0] <= address;
        this16[32] <= BE0;
        this16[33] <= BE1;
        this16[34] <= BE2;
        this16[35] <= BE3;
        this16[36] <= TE0;
        this16[37] <= TE1;
        this16[38] <= TE2;
        this16[39] <= TE3;
        this16[40] <= WR;
        this16[41] <= MIO;
        this16[42] <= DC;
        this16[43] <= ADS;
        this16[44] <= isabus_en;
        this16[45] <= rom_en;
        this16[46] <= sram_en;
        this16[47] <= lcd_en;
        this16[48] <= BS8;
        this16[49] <= BS16;
        this16[50] <= RDY;
        this16[51] <= BRDY;
        this16[66:52] <= 14'b0;
        index_i <= index_i + 1;
        finished_i <= 1;
    end
end

reg outToDo = 1'b0;
reg noMoreClock = 1'b0;//turn off clock when done transmitting data to make it easier to look at on oscilloscope or logic analyzer
reg[6:0] index2 = 7'b0;//needs to be a second index to output all the recorded bits
assign sck = serial_clock & finished & ~noMoreClock;//dont start clocking unless its finished collecting data
assign sdo = outToDo;

always@(posedge serial_clock)
begin
    if (finished) begin
        /*if (oindex < 67 & ind) begin
            outToDo <= thisOne_w[oindex];
            oindex <= oindex + 1;
        end else begin
            outToDo <= 0;
            noMoreClock <= 1;//turn off clock when done transmitting data to make it easier to look at on oscilloscope or logic analyzer
        end*/
        if (oindex < 67 & index2 == 0) begin
            outToDo <= thisOne_w[oindex];
            oindex <= oindex + 1;
        end else if (index2 == 0) begin
            index2 <= index2 + 1;
            oindex <= 11'b0;
        end

        if (oindex < 67 & index2 == 1) begin
            outToDo <= thisTwo_w[oindex];
            oindex <= oindex + 1;
        end else if (index2 == 1) begin
            index2 <= index2 + 1;
            oindex <= 11'b0;
        end

        if (oindex < 67 & index2 == 2) begin
            outToDo <= this3_w[oindex];
            oindex <= oindex + 1;
        end else if (index2 == 2) begin
            index2 <= index2 + 1;
            oindex <= 11'b0;
        end

        if (oindex < 67 & index2 == 3) begin
            outToDo <= this4_w[oindex];
            oindex <= oindex + 1;
        end else if (index2 == 3) begin
            index2 <= index2 + 1;
            oindex <= 11'b0;
        end

        if (oindex < 67 & index2 == 4) begin
            outToDo <= this5_w[oindex];
            oindex <= oindex + 1;
        end else if (index2 == 4) begin
            index2 <= index2 + 1;
            oindex <= 11'b0;
        end

        if (oindex < 67 & index2 == 5) begin
            outToDo <= this6_w[oindex];
            oindex <= oindex + 1;
        end else if (index2 == 5) begin
            index2 <= index2 + 1;
            oindex <= 11'b0;
        end

        if (oindex < 67 & index2 == 6) begin
            outToDo <= this7_w[oindex];
            oindex <= oindex + 1;
        end else if (index2 == 6) begin
            index2 <= index2 + 1;
            oindex <= 11'b0;
        end

        if (oindex < 67 & index2 == 7) begin
            outToDo <= this8_w[oindex];
            oindex <= oindex + 1;
        end else if (index2 == 7) begin
            index2 <= index2 + 1;
            oindex <= 11'b0;
        end

        if (oindex < 67 & index2 == 8) begin
            outToDo <= this13_w[oindex];
            oindex <= oindex + 1;
        end else if (index2 == 8) begin
            index2 <= index2 + 1;
            oindex <= 11'b0;
        end

        if (oindex < 67 & index2 == 9) begin
            outToDo <= this10_w[oindex];
            oindex <= oindex + 1;
        end else if (index2 == 9) begin
            index2 <= index2 + 1;
            oindex <= 11'b0;
        end

        if (oindex < 67 & index2 == 10) begin
            outToDo <= this11_w[oindex];
            oindex <= oindex + 1;
        end else if (index2 == 10) begin
            index2 <= index2 + 1;
            oindex <= 11'b0;
        end

        if (oindex < 67 & index2 == 11) begin
            outToDo <= this12_w[oindex];
            oindex <= oindex + 1;
        end else if (index2 == 11) begin
            index2 <= index2 + 1;
            oindex <= 11'b0;
        end

        if (oindex < 67 & index2 == 12) begin
            outToDo <= this13_w[oindex];
            oindex <= oindex + 1;
        end else if (index2 == 12) begin
            index2 <= index2 + 1;
            oindex <= 11'b0;
        end

        if (oindex < 67 & index2 == 13) begin
            outToDo <= this14_w[oindex];
            oindex <= oindex + 1;
        end else if (index2 == 13) begin
            index2 <= index2 + 1;
            oindex <= 11'b0;
        end

        if (oindex < 67 & index2 == 14) begin
            outToDo <= this15_w[oindex];
            oindex <= oindex + 1;
        end else if (index2 == 14) begin
            index2 <= index2 + 1;
            oindex <= 11'b0;
        end

        if (oindex < 67 & index2 == 15) begin
            outToDo <= this16_w[oindex];
            oindex <= oindex + 1;
        end else if (index2 == 15) begin
            index2 <= index2 + 1;
            oindex <= 11'b0;
        end

        if (index2 == 16) begin
            outToDo <= 0;
            noMoreClock <= 1;//turn off clock when done transmitting data to make it easier to look at on oscilloscope or logic analyzer
        end



    end
end
endmodule
//`include "bram.v"

//tested working 02/24/24
/*module BE_to_A00A01 (b0, b1, b2, b3, a0, a1, ADS, CPU_CLK);
    input b0, b1, b2, b3;
    input ADS, CPU_CLK;
    output reg a0, a1;

    always@(b0, b1, b2, b3)
	begin
    	//following diagram on page 7-6 of Intel hardware reference manual
    	a1 = (b0 & b1);
    	a0 = ~(~(b0 & b2) & ~(~b1 & b0));
	end

    wire b0l, b1l, b2l, b3l;
    always @(posedge CPU_CLK)
    begin
        b0l <= b0;
        b1l <= b1;
        b2l <= b2;
        b3l <= b3;
    end

    always @(posedge ADS)
    begin
        a0 <= (b0l & b1l);
        a1 <= ~(~(b0l & b2l) & ~(~b1l & b0l));
    end

endmodule*/

module BE_to_A00A01 (b0, b1, b2, b3, a0, a1, ADS, CPU_CLK);
    input b0, b1, b2, b3;
    input ADS, CPU_CLK;
    output reg a0, a1;

    /*always@(b0, b1, b2, b3)
	begin
    	//following diagram on page 7-6 of Intel hardware reference manual
    	a1 = (b0 & b1);
    	a0 = ~(~(b0 & b2) & ~(~b1 & b0));
	end*/

    //reg b0l, b1l, b2l, b3l;
    //
    //always @(posedge CPU_CLK)
    always @(*)
    begin
        /*b0l <= b0;
        b1l <= b1;
        b2l <= b2;
        b3l <= b3;*/
        //it's actually better not to latch A0 and A1 using ADS because BE0-BE3 change during burst cycles - even while ADS is asserted. See
        a0 <= (b0 & b1);
        a1 <= ~(~(b0 & b2) & ~(~b1 & b0));
    end



    /*always @(posedge ADS)
    begin
        b0l <= b0;
        b1l <= b1;
        b2l <= b2;
        b3l <= b3;
        a0 <= (b0l & b1l);
        a1 <= ~(~(b0l & b2l) & ~(~b1l & b0l));
    end*/
    /*wire dummy0, dummy1;
    d_latch dl0(a0, dummy0, ADS, (b0l & b1l));
    d_latch dl1(a1, dummy1, ADS, ~(~(b0l & b2l) & ~(~b1l & b0l)));*/

    //it's actually better not to latch this stuff because BE0-BE3 change during burst cycles
    /*wire dummy0, dummy1;
    d_latch dl0(a0, dummy0, ADS, (b0 & b1));
    d_latch dl1(a1, dummy1, ADS, ~(~(b0 & b2) & ~(~b1 & b0)));*/

endmodule

//tested working
module manageReset(input FPGA_RESET_BUTTON, output SYSTEM_RESET, input CPU_CLK);//SYSTEM_RESET is declared here as wire. 

    assign SYSTEM_RESET = SYSTEM_RESET_i;
    reg SYSTEM_RESET_i;
	reg [24:0] count = 0;           //use reset state to set it to zero
	always@(posedge CPU_CLK)
	begin
        /*if (~FPGA_RESET_BUTTON) begin
            SYSTEM_RESET_i <= 0;
            count <= 0;
        end else */if (count > 20000000) begin           //wait a nice long ass time for things to stablize
			SYSTEM_RESET_i <= 1;
        end else begin
            count <= count + 1;
			SYSTEM_RESET_i <= 0;
	    end
    end
endmodule

//outputs the memory cycle from control signals. tested working
module memCycles(
    input DC,
    input WR,
    input MIO,
    input ADS,
    output reg MEMR,
    output reg MEMW,
    output reg IOR,
    output reg IOW,
    output reg INTA,
    output reg HALT,
    input BCLK              //delay the MEMW line by just 1 clock and see if that stops the bug
);

    //outputs have to be modified after being processed in the decoder so... try to make intermediate variables?
    wire inta_i, halt_placeholder, ior_i, iow_i, memr_i1, reserved, memr_i2, memw_i;

    wire MIO_L, DC_L, WR_L;
    d3_latch d3lctrl(WR, DC, MIO, WR_L, DC_L, MIO_L, ADS);  //latch control signals on each cycle.
    decoder_3to8 m1(MIO, DC, WR, inta_i, halt_placeholder, ior_i, iow_i, memr_i1, reserved, memr_i2, memw_i);

    reg [2:0] counter;    //delay the MEMW line by just 1 clock (or more depending on how fucked up everything is)
    //fuck! out of memory. its a 1 bit counter then

    //trying to delay MEMR and or MEMW has made no difference whatsoever
    always@(posedge BCLK)
    begin
        //basically do the same shit that gets done in wait state control
        if (~ADS)
            begin
                counter <= 0;
            end
        else
        begin
            if (ADS & counter < 3)
                counter <= counter + 1;
        end
    end

    always @(*)
    begin

        //all this stuff is active low. high while not asserted. low when asserted.
        IOR = ~(ior_i&ADS);
        IOW = ~(iow_i&ADS);
        MEMR = ~((memr_i1|memr_i2)&ADS/*&counter>1*/);	//code reads and memory reads are both memory read cycles
        MEMW = ~(memw_i&ADS/*&counter>1*/);     //delaying MEMR and or MEMW signals doesn't stop the bug from happening
        INTA = (inta_i&ADS);
        HALT = (halt_placeholder&ADS);

    end

endmodule

//8 bit data bus transciever control. tested working
module trancieverControl(
    input A00, 
    input A01, 
    input en, 
    output reg TE0, 
    output reg TE1, 
    output reg TE2, 
    output reg TE3);

    //if ADS == 1 and A0-A1 run through a d2_4e is that respective tranceiver, output low
    wire AE0, AE1, AE2, AE3;
    decoder_2to4_w_enable d1(A00, A01, AE0, AE1, AE2, AE3, en);

    always @(*)
    begin
        TE0 = ~AE0;
        TE1 = ~AE1;
        TE2 = ~AE2;
        TE3 = ~AE3;
    end

endmodule

//data bus tranciever control for 32 bit, 16 bit and 8 bit data busses all-in-one. TESTED, I'm pretty sure it's good.
module TEhackfuckbullshitcontroller(
    input A00,
    input A01,
    input BS8, 
    input BS16, 

    //BE0-BE3 are ACTUALLY useless and unneccesary. The logic required to deal with it is greater than if it was A00, A01 AND
    //they don't even bit widths so a bunch of extra bullshit has to be done anyway.
    input BE0,
    input BE1,
    input BE2,
    input BE3, 
    output reg TE0, 
    output reg TE1, 
    output reg TE2, 
    output reg TE3,
    input ADS);

    //TODO: make it the same as table 7-2 in the i486 hardware reference manual. dont make it better just make it the same
    //it's page 101 table 7.4 in the 486 DX Microprocessor Data Book (October 1992)

    //if ADS == 1 and A0-A1 run through a d2_4e is that respective tranceiver, output low
    /*wire AE0, AE1, AE2, AE3;
    decoder_2to4_w_enable d1(A00, A01, AE0, AE1, AE2, AE3, en);

    always @(*)
    begin
        TE0 = ~AE0;
        TE1 = ~AE1;
        TE2 = ~AE2;
        TE3 = ~AE3;
    end*/

    //wire[7:0] AEX;
    wire AE0, AE1, AE2, AE3;
    decoder_2to4_w_enable d1(A00, A01, AE0, AE1, AE2, AE3, 1'b1);
    wire TE0_w, TE1_w, TE2_w, TE3_w;
    //decoder_2to4_w_enable d1(A00, A01, AEX[0], AEX[1], AEX[2], AEX[3], en);
    


    //fuck it, just do special cases for BS8, BS16 and no BS
    //i forgot what the documentation about precedence of BS8/BS16 but I'm PRETTY SURE BS8 is a higher priority than BS16 
    always @(*)
    begin
        if (~ADS) begin
            //make sure this stuff stays deactivated when ADS is low to prevent memory corruption
            TE0 = 1;
            TE1 = 1;
            TE2 = 1;
            TE3 = 1;
        end else if (~BS8) begin
            TE0 = ~AE0;
            TE1 = ~AE1;
            TE2 = ~AE2;
            TE3 = ~AE3;
        end else if (~BS16) begin
            //i only have to do the stupid shit for this one scenario
            if (~A00 && ~A01) begin
                TE0 = 0;
                TE1 = 0;
                TE2 = 1;
                TE3 = 1;
            end else if (A00 && ~A01) begin
                TE0 = 1;
                TE1 = 0;
                TE2 = 0;
                TE3 = 1;
            end else if (~A00 && A01) begin
                TE0 = 1;
                TE1 = 1;
                TE2 = 0;
                TE3 = 0;
            end else begin
                //this better not ever happen
                TE0 = 1;
                TE1 = 1;
                TE2 = 1;
                TE3 = 1;
            end
        end else begin
            TE0 = BE0;
            TE1 = BE1;
            TE2 = BE2;
            TE3 = BE3;
        end
    end

endmodule

//the better version of the addressDecode module
module addressDecode (
    input[31:0] addressBus,
    input MIO,                  //need to be able to distinguish IO and memory cycles from each other
    input WR,                   //need to be able to distinguish read and write cycles from each other
    input DC,                   //DC probably doesn't matter for this. You *could* use DC to chip select ram vs rom if you wanted but meh

    output rom_en,              //FFFE000h
    output sram_en,
    output lcd_active,              //A000h-A003h
    output PIT_en,              //0040h-0043h
    output rtc_en,              //0070h-007Fh
    output PIC1_en,             //00A0h-00A1h
    output PIC0_en,             //0020h-0023h
    output kbd_en,              //0060h, 0064h
    output cpld1_reg0_en,       //0061h (not used)
    output vgamap_en,           //A0000h-C7FFFh
    output cpld1_reg1_en,       //0084h (not used)

    output SMEMR,               //active any time a memory read happens below the 20 bit address boundary
    output SMEMW,               //active any time a memory write happens below the 20 bit address boundary
    input ADS,                       //there needs to be an ads signal because chip select lines should only be active while valid data is on the bus
    input clock,                     //clock cycles have to be counted to get lcd enable timing just right
    output interrupt_vector,          //debugging output for if the cpu is accessing an interrupt vector in ram
    input valid_bus,            //prevent it from selecting devices during invalid bus states to avoid having to make per-device verilog bus changes
    output isabus_en,             //to simplify the design a bit, basically everything that isn't ram is on the isa bus
    output dram0_en,            //memory addresses lowe than rom and higher than sram get processed as dram enables
    output tgss_active
);
    assign rom_en = ~(addressBus >= 32'hFFF00000 & MIO & ADS);
    assign sram_en = ~(addressBus < 32'hFFF00000 & MIO & ADS) | ~valid_bus;
    assign dram0_en = 1;   //disable for now
    assign lcd_active = (addressBus >= 32'hA000 & addressBus <= 32'hA003 & ~MIO & ADS);
    assign PIT_en = ~(addressBus >= 32'h40 & addressBus <= 32'h43 & ~MIO & ADS);
    assign PIC0_en = ~(addressBus >= 32'h20 & addressBus <= 32'h23 & ~MIO & ADS);
    assign PIC1_en = ~(addressBus >= 32'hA0 & addressBus <= 32'hA3 & ~MIO & ADS);
    assign rtc_en = ~(addressBus >= 32'h70 & addressBus <= 32'h7F & ~MIO & ADS);
    assign SMEMR = ~((addressBus < 32'h100000) & MIO & ~WR & ADS);
    assign SMEMW = ~((addressBus < 32'h100000) & MIO & WR & ADS);
    assign kbd_en = ~(addressBus >= 32'h60 & addressBus <= 32'h67 & ADS & (valid_bus | ~WR));
    assign interrupt_vector = (addressBus > 32'h1000) & MIO & ADS;
    assign tgss_active = ~(addressBus >= 32'h420 & addressBus <= 32'h430 & ADS);

    //enable the isabus if sram isn't being selected AND either it's an io cycle OR it's a rom enable cycle
    //assign isabus_en = ~sram_en;
    assign isabus_en = ~(sram_en & (~rom_en | ~MIO));
    /*always@(*) begin
      if (~sram_en) begin
        //if sram_en is asserted, don't turn on the isa bus under any circumstances
        isabus_en <= 1;
      end else if (~rom_en) begin
        //if this is a rom_en cycle, turn on the isa bus no matter what else
        isabus_en <= 0;
      end else if (MIO) begin
        //if this is a memory cycle that isn't a rom_en cycle, the isa bus must remain turned off
        isabus_en <= 1;
      end
    end*/

endmodule

module waitStateControl_improved(
    input lcd_active, 
    input rom_en, 
    input kbd_en,
    input clock,
    input ADS,
    input sram_active,
    output lcd_en,
    output RDY,
    output sram_en,
    output valid_bus,            //1 if there is valid data to or from the host on the bus, 0 if GTFO. mainly for debugging purposes
    output[8:0] tstates,
    input WR,                    //needed for lcd timing
    input tgss_active
    );

    reg [4:0] lcdcounter;       //actually needs a lot of wait states
    reg [4:0] romcounter;       //actually needs a lot of wait states
    reg [4:0] kbdcounter;       //actually needs a lot of wait states
    reg [4:0] sramcounter;      //basically needs no wait states
    reg [4:0] cfcardcounter;    //actually needs a lot of wait states

    //reg [4:0] waitCtr;          //what if I just use a single counter instead of a bunch

    assign sram_en = sram_active;
    //assign lcd_en = lcd_active;
    reg lcd_en_i;
    assign lcd_en = lcd_en_i;
    reg iRDY;
    assign RDY = iRDY;

    reg ivalid_bus;
    assign valid_bus = ivalid_bus;

    assign tstates = tcycles; 
    reg[8:0] tcycles; //you just have to count bus clocks to figure out when the end of the cycle is supposed to be. There is no single pin on the 486 that indicates this.
    //also use this for wait states

    always@(posedge clock/* or negedge ADS*/) begin
        if (~ADS) begin
            lcdcounter <= 0;
            kbdcounter <= 0;
            romcounter <= 0;
            sramcounter <= 0;
            cfcardcounter <= 0;
            tcycles <= 0;
            //iRDY <= 1;//not doing this causes unpredictable behavior
            //waitCtr <= 0;
            ivalid_bus <= 1;
        end else if (~RDY) begin
            ivalid_bus <= 0;
        end else begin
            //waitCtr <= waitCtr + 1;

            if (tcycles < 240) begin
                tcycles <= tcycles + 1;
            end

        end

        //its VERY IMPORTANT (to the FPGA, not the 486) that RDY ONLY GOES LOW WHEN ACTUALLY READY TO END THE BUS CYCLE
        //this is because THE ONLY WAY to avoid bus timing errors is to know EXACTLY when the bus cycle is ending. 
        //inserting additional wait states to circumvent the issues caused by not doing this on a per-device basis is bullshit and stupid
        /*if (~RDY) begin
            ivalid_bus <= 0
        end else begin
            ival
        end*/
    end

    always@(posedge clock) begin
        if (lcd_active & tcycles > 2 & tcycles < 13 & WR) begin
            lcd_en_i <= 1;
        end else if (lcd_active & tcycles > 2 & tcycles < 15 & ~WR) begin
            //x86 needs slightly different 20x2 lcd enable signal timing on reads vs writes
            lcd_en_i <= 1;
        end else begin
            lcd_en_i <= 0;
        end
    end

    //ugh, what a mess this is. at least there's no SLPC or v9958 shit anymore
    always@(negedge clock or negedge ADS) begin
        if (~ADS) begin
            iRDY <= 1;
        end else if (tcycles < 7 & ~rom_en) begin   //7 wait states is enough for the rom at 25mhz
            iRDY <= 1;
        end else if (tcycles < 15 & lcd_active) begin
            iRDY <= 1;
        end else if (tcycles < 7 & ~kbd_en) begin
            iRDY <= 1;
        end else if (tcycles < 3 & ~sram_active) begin
            iRDY <= 1;
        end else if (tcycles < 4 & ~tgss_active) begin
            iRDY <= 1;
        end else if (tcycles > 0) begin
            iRDY <= 0;
        end
    end

endmodule

module top(
    input ADS,              //486 general control signals
    input DC,               //486 general control signals
    input MIO,              //486 general control signals
    input WR,               //486 general control signals
    input BE0,              //byte enable signal
    input BE1,              //byte enable signal
    input BE2,              //byte enable signal
    input BE3,              //byte enable signal
    input FPGA_CLOCK,          //system clock. 1x multiplier, bus runs at same speed as cpu
    input FPGA_RESET_BUTTON,       //user reset input
    output SYSTEM_RESET,    //the fpga tells the system when to reset
    output IOR,		        //active low IO read
	output IOW,		        //active low IO write
	output MEMR,	        //memory read to any address
	output MEMW,	        //memory write to any address
	output SMEMR,	        //memory read to any address less than 0x000FFFFF
	output SMEMW,	        //memory read to any address less than 0x000FFFFF
	output INTA,            //interrupt ack bus cycle
    input [31:2]address,    //address bits 2-31
    
    output A00,             //A00 and A01 are derived from BE0-BE3
    output A01,

    //tranciever enables
    output TE0,
    output TE1,
    output TE2,
    output TE3,

    //timing and wait
    output RDY,                     //cpu RDY signal. BRDY is disabled so there are no burst cycles
    output BRDY,                    //burst cycles are being used this time around
    output BS8,                     //if 0 then its a 8 bit bus cycle
    output BS16,                    //if 0 then its a 16 bit bus cycle
                                    //if both BS16 and BS8 are 1, then its a 32 bit bus cycle

    //chip enables
    output rom_en,
    output sram_en,
    output dram0_en,
    output lcd_en,
    output PIT_en,
    output rtc_en,
    output PIC1_en,
    output PIC0_en,
    output kbd_en,
    output cpld1_reg0_en,
    output vgamap_en,
    output cpld1_reg1_en,
    inout [7:0]xb,

    //new signals or whatever for 32 bit compatible version of the chipset
    output USBDP,                    //USBD+ line. tristate. this shit is going to get complicated
    output USBDM,                     //USBD- line. tristate
    //isa bus related
    output isabus_en,
    input ISA_WAIT,                 //what the bus steering and ISA controller fpga uses to tell the address decode and bus control fpga to wait - and do the right thing on the RDY and BRDY lines
    output ADT_EN,                   //high = disable address trancievers. low = enable address trancievers. there's almost no reason to ever turn this off.
    output UNUSED0,
    output SCL,
    output SDA,
    output ISA_CLK                  //the isa output. it needs to be FPGA_CLOCK/3 for 25mhz, FPGA_CLOCK/4 for 33mhz, FPGA_CLOCK/5 for 40mhz.
                                    //note that the only way to change the isa multiplier is to change the verilog code, there is no pin jumper for it
    );

    //isa clock divider. divide a 25mhz = 8.33mhz isa, 33mhz = 11mhz isa, 40mhz = 15.555 mhz isa
    //clockDividerX3 cd3(FPGA_CLOCK, ISA_CLK);
    assign ISA_CLK = FPGA_CLOCK;

    //works
    manageReset mr(FPGA_RESET_BUTTON, SYSTEM_RESET, FPGA_CLOCK);

    //should work
    memCycles mc(DC, WR, MIO, ADS, MEMR, MEMW, IOR, IOW, INTA, HALT, FPGA_CLOCK);

    BE_to_A00A01 bta(BE0, BE1, BE2, BE3, A01_before, A00, ADS, FPGA_CLOCK);

    reg [31:0]aa;
    //assign [31:0]aa = [31:2]address;
    always@(*) begin
        aa = {address[31:2], A01_before, A00};
    end

    wire sram_active;    //using sram_active for the enable signel since delaying the enable by 1 or 2 clocks might make it more reliable
    wire lcd_active;
    reg kbd_active;
    wire valid_bus;     //has to do with wait state logic
    wire tgss_active;

    wire A01_before;    //restore 1mb ram access and enable 32 bit bus size memory cycles on the FSB
    always@(*) begin
        if (~sram_en & fullAddress <= 32'h100000) begin
            A01 = 0;
        end else if (~sram_en & fullAddress > 32'h100000) begin
            A01 = 1;
        end else begin
            A01 = A01_before;//use the A01 pin before applying anti-human error correction for the external state of A01
        end
    end

    wire[31:0] fullAddress;
    assign fullAddress[31:2] = address;
    assign fullAddress[1] = A01_before;
    assign fullAddress[0] = A00; 
    reg isBS8, isBS16;
    wire interruptVector_en;    //low when an interrupt vector memory address is being accessed, high if not. will be useful for interrupts but isnt useful right now
    //reg isabus_en_i;
    ///assign isabus_en = isabus_en_i;

    addressDecode adc(
        fullAddress,
		MIO,
		WR,
		DC,
		rom_en,         //rom enable for parallel roms. serial roms bios requires an internal enable signal instead of rom_en
		sram_active,
		lcd_active,
		PIT_en,
		rtc_en,
		PIC1_en,
		PIC0_en,
		kbd_en,
		cpld1_reg0,
		vgamap_en,
		cpld1_reg1,
		SMEMR,
		SMEMW,
        ADS,
        FPGA_CLOCK,
        interruptVector_en,
        valid_bus,
        isabus_en,
        dram0_en,
        tgss_active
	);

    //not really used anymore
    //trancieverControl tc(A00, A01, ADS, TE0, TE1, TE2, TE3);
    
    //TE0-3 are ONLY used for sram chip selection on the 32 bit version of the motherboard
    TEhackfuckbullshitcontroller teb(A00, A01_before, BS8, BS16, BE0, BE1, BE2, BE3, TE0, TE1, TE2, TE3, ADS);
    /*assign TE0 = BE0;
    assign TE1 = BE1;
    assign TE2 = BE2;
    assign TE3 = BE3;*/
    
    //don't do burst cycles for now
    assign BRDY = 1;
    assign UNUSED0 = lcd_active;
    //assign RDY = 1;

    assign ADT_EN = 0;//address trancievers active at all times

    wire[8:0] tstates;
    waitStateControl_improved wsc(lcd_active, rom_en, kbd_en, FPGA_CLOCK, ADS, sram_active, lcd_en, RDY, sram_en, valid_bus, tstates, WR, tgss_active);

    //assign BS8 = ~(~rom_en | lcd_active | ~kbd_en);
    //assign BS8 = 0;
    //assign BS16 = 1;
    //assign BS8 = ~tgss_active;
    //assign BS16 = tgss_active;

    //assert BS8 if it's NOT a sram cycle and also NOT a tgss cycle
    assign BS8 = ~(sram_en & tgss_active);
    //assert BS16 if it's a tgss cycle and also not an sram cycle)
    assign BS16 = (tgss_active | ~sram_en);
    //assign BS8 = isBS8;
    //assign BS16 = isBS16;
    /*always@(posedge FPGA_CLOCK)
    begin
        if (~rom_en | lcd_active | ~kbd_en) begin
            isBS8 <= 0;
            isBS16 <= 1;
        end else begin
            isBS8 <= 1;
            isBS16 <= 1;
        end
    end*/


    //this is useless because it somehow can't get the right value from pins even though the logic can correctly respond to whats happening on the pins
    wire divClk;
    clockDivider cd(FPGA_CLOCK, divClk);
    logger lgr(
        fullAddress,
        BE0,
        BE1,
        BE2,
        BE3,
        TE0,
        TE1,
        TE2,
        TE3,
        WR,
        MIO,
        DC,
        ADS,
        isabus_en,
        rom_en,
        sram_en,
        lcd_en,
        BS8,
        BS16,
        RDY,
        BRDY,    
        ADS,      //whatever condition you're using to trigger this
        SCL,
        SDA,
        divClk  //the clock used for driving the serial connection
);


    //wire WAIT_READY;
    //waitStateControl wsc(lcd_active, kbd_active, rom_en, kbd_en, CPU_CLK, ADS, SLOT_RDY, v9958_en, sram_active, lcd_en, WAIT_READY, sram_en, MEMR, MEMW, IOR, IOW);
    //always@(*) begin
        //RDY <= ~(~WAIT_READY & ADS);
        //interrupt_vector <= v9958_en;       //for debugging reasons
        //this chipset does nosupport SLPC bus and that shit is no longer needed. this is all that is left that is needed of the wait state logic
    //end

    //not used anymore
    //assign ts_ctrl = 1;     //keep this disabled

    //doesn't work. Will probably never figure out why
    //assign ts_ctrl = sram_active;   //use bram as system ram
    //wire bramW, bramR;
    //assign bramW = (~MEMW & ~sram_active);
    //assign bramR = (~MEMR & ~sram_active);  //assuming active high
    //implicit_bram fuckingRam(CPU_CLK, bramR, bramW, aa[8:0], aa[8:0], xd[7:0], xd[7:0]);

    

endmodule