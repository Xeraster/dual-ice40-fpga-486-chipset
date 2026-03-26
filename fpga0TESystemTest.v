`include "fpga0.v"

`default_nettype none

module tb();
reg A00, A01, BE[3:0], BS8, BS16;
wire TE0, TE1, TE2, TE3;

TEhackfuckbullshitcontroller teb(A00, A01, BS8, BS16, BE[0], BE[1], BE[2], BE[3], TE0, TE1, TE2, TE3);

initial begin
    $dumpfile("tb_.vcd");
    $dumpvars(0, tb); 
end

initial begin
    //every 32 bit combination
    #10
    A00=0;
    A01=0;
    BE[0]=0;
    BE[1]=0;
    BE[2]=0;
    BE[3]=0;
    BS8=1;
    BS16=1;

    //16 bit combinations
    #10
    A00=0;
    A01=0;
    BE[0]=0;
    BE[1]=0;
    BE[2]=1;
    BE[3]=1;
    BS8=1;
    BS16=0;
    #10
    A00=1;
    A01=0;
    BE[0]=1;
    BE[1]=0;
    BE[2]=0;
    BE[3]=1;
    BS8=1;
    BS16=0;
    #10
    A00=0;
    A01=1;
    BE[0]=1;
    BE[1]=1;
    BE[2]=0;
    BE[3]=0;
    BS8=1;
    BS16=0;

    //8 bit combinations
    #10
    A00=0;
    A01=0;
    BE[0]=0;
    BE[1]=1;
    BE[2]=1;
    BE[3]=1;
    BS8=0;
    BS16=1;
    #10
    A00=1;
    A01=0;
    BE[0]=1;
    BE[1]=0;
    BE[2]=1;
    BE[3]=1;
    BS8=0;
    BS16=1;
    #10
    A00=0;
    A01=1;
    BE[0]=1;
    BE[1]=1;
    BE[2]=0;
    BE[3]=1;
    BS8=0;
    BS16=1;
    #10
    A00=1;
    A01=1;
    BE[0]=1;
    BE[1]=1;
    BE[2]=1;
    BE[3]=0;
    BS8=0;
    BS16=1;
    #10
     A00=1;
    A01=1;
    BE[0]=1;
    BE[1]=1;
    BE[2]=1;
    BE[3]=0;
    BS8=0;
    BS16=1;

end

endmodule