module onepulser (
    input clk, clkPB, rst, output clkEn
);

    reg [1:0] ns, ps;

    always @(clkPB, ps) begin
        ns = 2'b00;
        case(ps)
            2'b00: ns = clkPB ? 2'b01 : 2'b00;
            2'b01: ns = 2'b10;
            2'b10: ns = clkPB ? 2'b10 : 2'b00;
        endcase
    end    

    assign clkEn = (ps == 2'b01) ? 1'b1 : 1'b0;

    always @(posedge clk, posedge rst) begin
        if (rst)
            ps <= 2'b00;
        else
            ps <= ns; 
    end
endmodule