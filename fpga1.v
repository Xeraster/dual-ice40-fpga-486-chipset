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

module busSteering(
    input[31:0] dataIn,       //the 32 bit data bus on the cpu side
    output[31:0] dataOut,     //input and output lines are seperate inside the fpga
    input[15:0] xbusIn,
    output[15:0] xbusOut,
    input WR,                   //signal from the 486 cpu that signals which direction the data on the bus is supposed to go
    input[1:0] address,          //the lower 2 bits on the address bus for calculating byte alignment
    input FPGA_CLOCK            //the system clock. 1x the cpu bus speed
);

//drivers for the outputs
reg[15:0] xbusOut_i;
reg[31:0] dataOut_i;
assign dataOut = dataOut_i;
assign xbusOut = xbusOut_i;
//assign xbusOut = 16'bZ;

//assign dataOut = ~WR ? dataOut_i : 32'bZ;
//assign xbusOut = WR ? xbusOut_i : 16'bZ;

always@(posedge FPGA_CLOCK)
begin
    if (address[1:0] == 2'b00) begin
        //a normal 4-byte aligned cycle. xbus = databus basically
        dataOut_i[15:0] <= xbusIn;
        //dataOut_i[31:16] <= 16'hFFFF;
        dataOut_i[31:16] <= 16'h0;//on the 16 bit video card, this has to be "set to zero when not in use or it causes problems"

        //you just have to do this to avoid issues. I know it "doesn't work that way" but it my experience yes it does.
        if (WR) begin
            xbusOut_i <= dataIn[15:0];
        end else begin
            xbusOut_i <= 16'h0;
        end
        //xbusOut_i <= dataIn[15:0];
    end else if (address[1:0] == 2'b01) begin
        dataOut_i[7:0] <= 8'h0;
        dataOut_i[23:8] <= xbusIn;
        dataOut_i[31:24] <= 8'h0;

        //you just have to do this to avoid issues. I know it "doesn't work that way" but it my experience yes it does.
        if (WR) begin
            xbusOut_i <= dataIn[23:8];
        end else begin
            xbusOut_i <= 16'h0;
        end
        //xbusOut_i <= dataIn[23:8];
    end else if (address[1:0] == 2'b10) begin
        dataOut_i[15:0] <= 16'h0;
        dataOut_i[31:16] <= xbusIn;

        //you just have to do this to avoid issues. I know it "doesn't work that way" but it my experience yes it does.
        if (WR) begin
            xbusOut_i <= dataIn[31:16];
        end else begin
            xbusOut_i <= 16'h0;
        end
        //xbusOut_i <= dataIn[31:16];
    end else begin
        dataOut_i[31:24] <= xbusIn[7:0];
        dataOut_i[23:0] <= 24'h0;

        //you just have to do this to avoid issues. I know it "doesn't work that way" but it my experience yes it does.
        if (WR) begin
            xbusOut_i[7:0] <= dataIn[31:24];
            xbusOut_i[15:8] <= 8'h0;
        end else begin
            xbusOut_i <= 16'h0;
        end
        //xbusOut_i[7:0] <= dataIn[31:24];
        //xbusOut_i[15:8] <= 8'h0;
    end
end

endmodule

//ok well I can't get a 10 kazillion pin logic analyzer but maybe I can get the chipset to be the logic analyzer
module logger(
    input[2:0] address,
    //input[31:0] data,
    input[31:0] data_RX,
    input[31:0] data_TX,
    input[15:0] xbrx,
    input[15:0] xbtx,
    input trigger,      //on the falling edge of this 
    output sck,
    output sdo,
    input clock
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
        thisOne[2:0] <= address;
        thisOne[34:3] <= data_TX;
        thisOne[50:35] <= xbrx;
        thisOne[66:51] <= xbtx;
        index_i <= index_i + 1;
    end else if (index_i == 1) begin
        thisTwo[2:0] <= address;
        thisTwo[34:3] <= data_TX;
        thisTwo[50:35] <= xbrx;
        thisTwo[66:51] <= xbtx;
        index_i <= index_i + 1;
    end else if (index_i == 2) begin
        this3[2:0] <= address;
        this3[34:3] <= data_TX;
        this3[50:35] <= xbrx;
        this3[66:51] <= xbtx;
        index_i <= index_i + 1;
    end else if (index_i == 3) begin
        this4[2:0] <= address;
        this4[34:3] <= data_TX;
        this4[50:35] <= xbrx;
        this4[66:51] <= xbtx;
        index_i <= index_i + 1;
    end else if (index_i == 4) begin
        this5[2:0] <= address;
        this5[34:3] <= data_TX;
        this5[50:35] <= xbrx;
        this5[66:51] <= xbtx;
        index_i <= index_i + 1;
    end else if (index_i == 5) begin
        this6[2:0] <= address;
        this6[34:3] <= data_TX;
        this6[50:35] <= xbrx;
        this6[66:51] <= xbtx;
        index_i <= index_i + 1;
    end else if (index_i == 6) begin
        this7[2:0] <= address;
        this7[34:3] <= data_TX;
        this7[50:35] <= xbrx;
        this7[66:51] <= xbtx;
        index_i <= index_i + 1;
    end else if (index_i == 7) begin
        this8[2:0] <= address;
        this8[34:3] <= data_TX;
        this8[50:35] <= xbrx;
        this8[66:51] <= xbtx;
        index_i <= index_i + 1;
    end else if (index_i == 8) begin
        this9[2:0] <= address;
        this9[34:3] <= data_TX;
        this9[50:35] <= xbrx;
        this9[66:51] <= xbtx;
        index_i <= index_i + 1;
    end else if (index_i == 9) begin
        this10[2:0] <= address;
        this10[34:3] <= data_TX;
        this10[50:35] <= xbrx;
        this10[66:51] <= xbtx;
        index_i <= index_i + 1;
    end else if (index_i == 10) begin
        this11[2:0] <= address;
        this11[34:3] <= data_TX;
        this11[50:35] <= xbrx;
        this11[66:51] <= xbtx;
        index_i <= index_i + 1;
    end else if (index_i == 11) begin
        this12[2:0] <= address;
        this12[34:3] <= data_TX;
        this12[50:35] <= xbrx;
        this12[66:51] <= xbtx;
        index_i <= index_i + 1;
    end else if (index_i == 12) begin
        this13[2:0] <= address;
        this13[34:3] <= data_TX;
        this13[50:35] <= xbrx;
        this13[66:51] <= xbtx;
        index_i <= index_i + 1;
    end else if (index_i == 13) begin
        this14[2:0] <= address;
        this14[34:3] <= data_TX;
        this14[50:35] <= xbrx;
        this14[66:51] <= xbtx;
        index_i <= index_i + 1;
    end else if (index_i == 14) begin
        this15[2:0] <= address;
        this15[34:3] <= data_TX;
        this15[50:35] <= xbrx;
        this15[66:51] <= xbtx;
        index_i <= index_i + 1;
    end else if (index_i == 15) begin
        this16[2:0] <= address;
        this16[34:3] <= data_TX;
        this16[50:35] <= xbrx;
        this16[66:51] <= xbtx;
        index_i <= index_i + 1;
        finished_i <= 1;
    end
end

reg outToDo = 1'b0;
reg noMoreClock = 1'b0;//turn off clock when done transmitting data to make it easier to look at on oscilloscope or logic analyzer
reg[6:0] index2 = 7'b0;//needs to be a second index to output all the recorded bits
assign sck = clock & finished & ~noMoreClock;//dont start clocking unless its finished collecting data
assign sdo = outToDo;

always@(posedge clock)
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
            outToDo <= this9_w[oindex];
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

/*
fpga 1 - 32 16 and 8 bit bus steering logic and isa bus steering
*/
module top(
    input ADS,              //486 general control signals
    input DC,               //486 general control signals
    input MIO,              //486 general control signals
    input WR,               //486 general control signals
    input FPGA_CLOCK,          //system clock. 1x multiplier, bus runs at same speed as cpu
    input SYSTEM_RESET,       //reset signal from other fpga. note that initialization is started by the lm809 signal on pin 66 and isn't available for use here

    
    input[2:0] address,     //there's only room for A00, A01 and A02 which is enough for up to 64 bit bus steering if needed

    output BS8,
    output BS16,            //the idea is anytime dram_en or isabus_en is low, fpga 0 sets its BS8, BS16 lines to high-z and then this fpga takes over the BS8 and BS16 lines

    inout[15:0] xb,         //the x-bus. where all the i/o devices, the rom and also the expansion bus is
    inout[31:0] data,       //32 bits of terror

    //ISA control signals and stuff
    input IOCS16,           //asserted for 16 bit ISA IO cycles
    input MEMCS16,          //asserted for 16 bit ISA memory cycles
    input NOWS,             //if this is asserted, it means do less than the normal amount of isa wait states
    input CH_RDY,           //basically the isa bus equivalent of RDY
    output ISA_dir,         //tells the 74alvc16245 chips which direction. forgot which is read or write, just rtfm


    //informational decode inputs from fpga0
    input dram0_en,
    input isabus_en,        //its up to fpga0 to determine which addresses get routed to the isa bus
    input PIC0_en,
    input PIC1_en,          //idfk how I managed to fit both of these in only 97 or whatever io pins
    //other stuff
    output ISA_WAIT,
    output ISA_High_en,
    output ISA_Low_en,
    output SDRAM_SDA,
    output SDRAM_SCL
);

assign BS8 = 1'bz;
assign BS16 = 1'bz;
wire[31:0] data_RX;
reg[31:0] data_TX;

//assign AV = ADS_OE ? 20'bZ : bufferRequestedAddress;
//assign AV_RX = AV;
//this works better than the above.


SB_IO #(
.PIN_TYPE(32'b 1010_01),    //TODO: double check if this is the right one
//.PIN_TYPE(32'b 0110_01),
) raspi_io [31:0] (
.PACKAGE_PIN(data),
.OUTPUT_ENABLE(~isabus_en & ~WR),         //isabus_en is active low, and when WR = 0 that means read aka send data bus to cpu
.D_OUT_0(data_TX),
.D_IN_0(data_RX)
);

wire[15:0] xb_RX;
reg[15:0] xb_TX;

/*SB_IO #(
.PIN_TYPE(16'b 1010_01),    //TODO: double check if this is the right one
//.PIN_TYPE(16'b 0110_01),
) raspi2_io [15:0] (
.PACKAGE_PIN(xb),
.OUTPUT_ENABLE(~isabus_en & WR),         //isabus_en is active low, and when WR = 1 that means write aka data goes from cpu to peripherals
.D_OUT_0(xb_TX),
.D_IN_0(xb_RX)
);*/

SB_IO #(
.PIN_TYPE(16'b 1010_01),
) xb_io [15:0] (
.PACKAGE_PIN(xb),
.OUTPUT_ENABLE(~isabus_en & WR),         //whatever the opposite of the other one is? idk, man
.D_OUT_0(xb_TX),
.D_IN_0(xb_RX)
);

//don't use this if attempting to do bidirectional
/*assign xb_RX = xb;
always@(posedge FPGA_CLOCK) begin
    xb_TX <= 16'b0;
end*/

busSteering bs(data_RX, data_TX, xb_RX, xb_TX, WR, address[1:0], FPGA_CLOCK);

wire divClk;
clockDivider cd(FPGA_CLOCK, divClk);

/*reg ADS_delayed_1;
reg ADS_delayed_2;
reg ADS_delayed_3;
reg ADS_delayed_4;
reg ADS_delayed_5;
always@(posedge FPGA_CLOCK)
begin
        ADS_delayed_5 <= ADS_delayed_4;
        ADS_delayed_4 <= ADS_delayed_3;
        ADS_delayed_3 <= ADS_delayed_2;
        ADS_delayed_2 <= ADS_delayed_1;
        ADS_delayed_1 <= ADS;
end*/
//logger lgr(address, data_RX, data_TX, xb_RX, xb_TX, ~ADS, SDRAM_SCL, SDRAM_SDA, divClk);
logger lgr(address, data_RX, data_TX, xb_RX, xb_TX, ADS, SDRAM_SCL, SDRAM_SDA, divClk);

//it says in the bible that you're supposed to connect the x86 W/R signal to the 74xxx245 dir pin. It's how God intended. Source: just trust me bro
assign ISA_dir = ~WR;//1 == A TO B. 0 == B TO A//was 1. change back. 03/06/2026. evidence suggests its not holding the cpu on reset for long enough for both fpgas to boot up
assign ISA_WAIT = 1;
assign ISA_High_en = isabus_en;
assign ISA_Low_en = isabus_en;

endmodule