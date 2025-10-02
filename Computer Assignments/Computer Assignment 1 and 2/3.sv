`timescale 1ns/1ns
module OC3input_g (input a, b, c, output [1:0] y);
	wire d, e, f, g, h, i, j;
	nand #(10, 8) N6(h, a, b), N7(i, b, c), N8(j, a, c);
	nand #(15, 12) N1(d, ~a, b, ~c), N2(e, ~a, ~b, c), N3(f, a, ~b, ~c),
		       N4(g, a, b, c), N9(y[1], h, i, j);
	nand #(20, 16) N5(y[0], d, e, f, g);
endmodule