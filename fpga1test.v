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

always@(posedge FPGA_CLOCK)
begin
    if (address[1:0] == 2'b00) begin
        //a normal 4-byte aligned cycle. xbus = databus basically
        dataOut_i[15:0] <= xbusIn;
        dataOut_i[31:16] <= 16'hFFFF;

        xbusOut_i <= dataIn[15:0];
    end else if (address[1:0] == 2'b01) begin
        dataOut_i[7:0] <= 8'hFF;
        dataOut_i[23:8] <= xbusIn;
        dataOut_i[31:24] <= 8'hFF;

        xbusOut_i <= dataIn[23:8];
    end else if (address[1:0] == 2'b10) begin
        dataOut_i[15:0] <= 16'hFFFF;
        dataOut_i[31:16] <= xbusIn;

        xbusOut_i <= dataIn[31:16];
    end else begin
        dataOut_i[31:24] <= xbusIn[7:0];
        dataOut_i[23:0] <= 24'hFFFFFF;

        xbusOut_i[7:0] <= dataIn[31:24];
        xbusOut_i[15:8] <= 8'hFF;
    end
end

endmodule

`default_nettype none

module tb();

reg DC, WR, MIO, ADS;
wire MEMR, MEMW, IOR, IOW, INTA, HALT;
//reg BE0, BE1, BE2, BE3;
wire ISA_dir, ISA_WAIT;

//thesse are enables driven by fpga 0
reg dram_en;
reg isabus_en;
reg[1:0] address;

reg BUSCLK;
reg RESET;//i forgor if its active high or active low

reg[15:0] xb_RX;
wire[15:0] xb_TX;
reg[31:0] data_RX;
wire[31:0] data_TX;

busSteering bs(data_RX, data_TX, xb_RX, xb_TX, WR, address[1:0], BUSCLK);

//it says in the bible that you're supposed to connect the x86 W/R signal to the 74xxx245 dir pin. It's how God intended. Source: just trust me bro
assign ISA_dir = WR;
assign ISA_WAIT = 1;

initial begin
    $dumpfile("tb_.vcd");
    $dumpvars(0, tb); 
end

initial begin
    ADS=1;
    RESET=1;
    BUSCLK=1;
    address=0;
    xb_RX = 32'hAABBCCDD;
    data_RX = 32'h00112233;
    /*BE0=0;
    BE1=1;
    BE2=1;
    BE3=1;*/
    DC=1;
    MIO=1;
    WR=0;
    #10
    BUSCLK=0;
    RESET=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    RESET=1;
    #10
    BUSCLK=0;
    ADS=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    ADS=1;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    address=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    address=2;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    address=3;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
    #10
    BUSCLK=1;
    #10
    BUSCLK=0;
end

endmodule