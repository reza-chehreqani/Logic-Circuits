module complementer(input [7:0] parIn, output [7:0] parOut);
	assign parOut = ~parIn + 8'b00000010;
endmodule