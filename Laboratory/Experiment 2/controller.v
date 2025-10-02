module controller (
    input serin,co1,co2,coD,clk,rst,clkEn,output reg cnt1,sh_en,sh_enD,cnt2,ldcntD,cntD,done,SerOutValid
);
    reg[2:0] ns,ps;
    always @(serin,co1,co2,coD,ps) begin
        ns = 3'b0;
        case(ps)
            3'b000: ns = serin ? 3'b000 : 3'b001;
            3'b001: ns = co1 ? 3'b010 : 3'b001;
            3'b010: ns = co2 ? 3'b011 : 3'b010;
            3'b011: ns = 3'b100;
            3'b100: ns = coD ? 3'b101 : 3'b100;
            3'b101: ns = 3'b000;
				default: ns = 3'b000;
        endcase
        
    end
    always @(serin,co1,co2,coD,ps) begin
        {cnt1,sh_en,sh_enD,cnt2,ldcntD,cntD,done,SerOutValid} = 8'b0;
        case(ps)
            3'b001:{cnt1 , sh_en} = 2'b11; 
            3'b010: {cnt2 , sh_enD} = 2'b11;
            3'b011: {SerOutValid,ldcntD} = 2'b11;
            3'b100: {SerOutValid,cntD} = 2'b11;
            3'b101: done = 1'b1;
				default:;
        endcase
        
    end
    always @(posedge clk, posedge rst) begin
        if (rst)
            ps <= 3'b000;
        else if (clkEn)
            ps <= ns;
    end
endmodule