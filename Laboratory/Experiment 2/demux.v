module demux (
    input serout, input [1:0] port_num, output reg p0, p1, p2, p3
);
    always @(port_num, serout) begin
        {p0, p1, p2, p3} = 4'bz;
        case(port_num)
            2'b00: p0 = serout;
            2'b01: p1 = serout;
            2'b10: p2 = serout;
            2'b11: p3 = serout;
        endcase
    end
endmodule