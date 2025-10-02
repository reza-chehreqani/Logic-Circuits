`timescale 1ns/1ns
module OC7input_a (input [0:6] I, output [2:0] y);
	wire [1:0] w, x;
	wire carry;
	OC3input_a OC1(I[0], I[1], I[2], w);
	OC3input_a OC2(I[3], I[4], I[5], x);
	OC3input_a OC3(w[0], x[0], I[6], {carry, y[0]});
	OC3input_a OC4(w[1], x[1], carry, {y[2], y[1]});
endmodule
