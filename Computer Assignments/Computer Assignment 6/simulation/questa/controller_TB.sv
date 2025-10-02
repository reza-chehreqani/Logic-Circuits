`timescale 1ns/1ns
module controller_TB();
	logic clk = 0, rst = 1, start = 0, C0 = 0;
	logic [7:0] y = 8'b00000100;
	logic [15:0] term = 16'b0000000000111111;
	wire ready, enc, zc, ldx, initt, ldt,
		 initr, ldr, get_x, get_data, add, sub;

	controller cu(clk, rst, start, C0, y, term,
				  ready, enc, zc, ldx, initt, ldt,
				  initr, ldr, get_x, get_data, add, sub);

	always #500 clk = ~clk;

	initial begin
		#1000 rst = 0;
		#1000 start = 1;
		#1000 start = 0;
		#6000 term = 16'b0000000000000101; C0 = 1;
		#4000 term = 16'b0000000000000010; C0 = 0;
		#10000 $stop;
	end
endmodule