`timescale 1ns/1ns
module OC3input_s (input a, b, c, output [1:0] y);
	supply1 Vdd;
	supply0 Gnd;
	wire d, e, f, g, h, i, j, k, l;
	pmos #(5, 6, 7) P1(j, Vdd, ~a), P2(l, j, ~b), P3(y[0], l, ~c),
			P4(k, j, b), P5(y[0], k, c), P6(d, Vdd, a),
			P7(e, d, ~b), P8(y[0], e, c), P9(f, d, b), 
			P10(y[0], f, ~c);
	nmos #(3, 4, 5) N1(y[0], h, ~a), N2(y[0], g, ~b), N3(y[0], g, ~c),
			N4(g, h, b), N5(g, h, c), N6(h, Gnd, a),
			N7(h, i, ~b), N8(h, i, c), N9(i, Gnd, b),
			N10(i, Gnd, ~c);

	wire m, n, o, p;
	pmos #(5, 6, 7) P11(m, Vdd, ~a), P12(y[1], m, ~c), P13(y[1], m, ~b),
			P14(n, Vdd, ~b), P15(y[1], n, ~c);
	nmos #(3, 4, 5) N11(y[1], p, ~a), N12(o, p, ~c), N13(y[1], o, ~b),
			N14(p, Gnd, ~b), N15(p, Gnd, ~c);
endmodule