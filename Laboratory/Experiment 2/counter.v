module count1b (
    input cnt, clk, rst, clkEn, output reg co
);
    always @(posedge clk, posedge rst) begin
        if(rst)
            co <= 1'b0;
        else if(clkEn & cnt)
            co <= co + 1'b1;
    end 
endmodule

module count2b (
    input cnt, clk, rst, clkEn, output co
);
    reg [1:0] count;
    always @(posedge clk, posedge rst) begin
        if(rst)
            count <= 2'b0;
        else if(clkEn & cnt)
            count <= count + 2'b01;
    end 

    assign co = &count;
endmodule

module downcount4b (
    input cnt, clk, rst, clkEn, ldcnt, input [3:0] NumData, output reg [3:0] count, output co
);
    always @(posedge clk, posedge rst) begin
        if(rst)
            count <= 4'b0;
        else if (clkEn & ldcnt)
            count <= NumData;
        else if(clkEn & cnt)
            count <= count - 4'b0001;
    end 

    assign co = (count == 4'b0001) ? 1'b1 : 1'b0;
endmodule