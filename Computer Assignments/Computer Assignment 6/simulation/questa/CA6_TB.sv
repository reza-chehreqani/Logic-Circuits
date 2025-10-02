`timescale 1ns/1ns
module CA6_TB();
	logic clk = 0, rst = 0, start = 0;
	logic [15:0] x = 16'b0000000100001100; // p/3
	logic [8:0] y = 8'b00000010;
	wire ready;
	wire [15:0] result;

	CA6 cos(ready, clk, rst, start, x, y, result);

	always #500 clk = ~clk;

	initial begin
	#1000 rst = 1;
	#1000 rst = 0;
	#1000 start = 1;
	#1000 start = 0;
	#100000 x = 16'b0000001001011011; // 3p/4
			start = 1;
	#1000 start = 0;
	#100000 $stop;
	end
endmodule
