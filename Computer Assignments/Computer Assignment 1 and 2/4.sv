`timescale 1ns/1ns
module OC3input_a (input a, b, c, output [1:0] y);
	assign #(32, 31) y[0] = (a&~b&~c)|(~a&b&~c)|(~a&~b&c)|(a&b&c);
	assign #(23, 22) y[1] = (a&b)|(b&c)|(a&c);
endmodule
