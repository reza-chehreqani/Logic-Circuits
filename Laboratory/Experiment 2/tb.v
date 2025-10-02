`timescale 1ns/1ns
module tb (
);
    reg serin = 1,clkPB = 0,rst = 0,clk=1;
    wire p0,p1,p2,p3,done,SerOutValid;
    wire [6:0] ssdout;
    mssd CUT(serin, clkPB, clk, rst,p0, p1, p2, p3, done, SerOutValid,ssdout);
    always #5 clk =~clk;
    initial begin
        #3 rst = 1;
        #10 rst = 0;
        #10 serin = 0; // start
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 1; // portnum1
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 1; // portnum2
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 0; // datanum1
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 0; // datanum2
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 1; // datanum3
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 1; // datanum4
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 0; // data1
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 1; // data2
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 0; // data3
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 1; // stop
        #10 clkPB = 1;
        #10 clkPB = 0;
        #20 clkPB = 1;
        #10 clkPB = 0;

        #10 serin = 0; // start
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 0; // portnum1
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 0; // portnum2
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 0; // datanum1
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 1; // datanum2
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 0; // datanum3
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 0; // datanum4
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 0; // data1
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 1; // data2
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 1; // data3
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 1; // data4
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 1; // stop
        #10 clkPB = 1;
        #10 clkPB = 0;

        #10 serin = 1;
        #10 clkPB = 1;
        #10 clkPB = 0;
        #10 serin = 1;
        #10 clkPB = 1;
        #10 clkPB = 0;

        #20 clkPB = 1;
        #10 clkPB = 0;
        #30 $stop;

    end
endmodule