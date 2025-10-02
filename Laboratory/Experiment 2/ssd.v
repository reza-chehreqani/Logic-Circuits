module ssd (
    input [3:0] count, output reg [6:0] ssdout
);
    always @(count) begin
        case(count)
            4'h0: ssdout = 7'h40;
            4'h1: ssdout = 7'h79;
            4'h2: ssdout = 7'h24;
            4'h3: ssdout = 7'h30;
            4'h4: ssdout = 7'h19;
            4'h5: ssdout = 7'h12;
            4'h6: ssdout = 7'h02;
            4'h7: ssdout = 7'h78;
            4'h8: ssdout = 7'h00;
            4'h9: ssdout = 7'h10;
            4'ha: ssdout = 7'h08;
            4'hb: ssdout = 7'h03;
            4'hc: ssdout = 7'h46;
            4'hd: ssdout = 7'h21;
            4'he: ssdout = 7'h06;
            4'hf: ssdout = 7'h0e;
        endcase
    end
endmodule