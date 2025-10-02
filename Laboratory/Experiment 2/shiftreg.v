module shiftreg2b (
    input serin, clk, rst, clkEn, sh_en, output reg [1:0] port_num
);
    always @(posedge clk, posedge rst) begin
        if (rst)
            port_num <= 2'b0;
        else if(clkEn & sh_en)
            port_num <= {port_num[0], serin};
    end
endmodule

module shiftreg4b (
    input serin, clk, rst, clkEn, sh_en, output reg [3:0] port_num
);
    always @(posedge clk, posedge rst) begin
        if (rst)
            port_num <= 4'b0;
        else if(clkEn & sh_en)
            port_num <= {port_num[2:0], serin};
    end
endmodule