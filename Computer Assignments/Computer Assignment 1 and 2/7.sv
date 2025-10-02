`timescale 1ns/1ns
module OC15input_s (input [0:14] I, output [3:0] y);
	wire [2:0] w, x;
	wire carry1, carry2;
	OC7input_s OC1({I[0], I[1], I[2], I[3], I[4], I[5], I[6]}, w);
	OC7input_s OC2({I[7], I[8], I[9], I[10], I[11], I[12], I[13]}, x);
	OC3input_s OC3(w[0], x[0], I[14], {carry1, y[0]});
	OC3input_s OC4(w[1], x[1], carry1, {carry2, y[1]});
	OC3input_s OC5(w[2], x[2], carry2, {y[3], y[2]});
endmodule