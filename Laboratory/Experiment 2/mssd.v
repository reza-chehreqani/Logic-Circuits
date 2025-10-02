module mssd (
    input serin, clkPB, clk, rst, output p0, p1, p2, p3, done, SerOutValid, output [6:0] ssdout
);
    wire [1:0] port_num;
    wire [3:0] Num_Data, count;
    wire clkEn;
    wire co1,co2,coD;
    wire cnt1,cnt2,cntD,ldcntD,serout;
    wire sh_en,sh_enD;
    onepulser One_Pluser(clk,clkPB,rst,clkEn);
    shiftreg2b PortNum_Shr(serin, clk, rst, clkEn, sh_en,port_num);
    shiftreg4b DataNum_Shr(serin, clk, rst, clkEn, sh_enD,Num_Data);
    count1b Port_cnt(cnt1, clk, rst, clkEn, co1);
    count2b Data_Num_Cnt(cnt2, clk, rst, clkEn,co2);
    downcount4b DataTrans_Cnt(cntD, clk, rst, clkEn, ldcntD,Num_Data - 4'b0001 ,count,coD);
    ssd SSD(count,ssdout);
    demux Demux(serout,port_num,p0, p1, p2, p3);

    assign serout = serin;

    controller FSM(serin,co1,co2,coD,clk,rst,clkEn,cnt1,sh_en,sh_enD,cnt2,ldcntD,cntD,done,SerOutValid);

endmodule