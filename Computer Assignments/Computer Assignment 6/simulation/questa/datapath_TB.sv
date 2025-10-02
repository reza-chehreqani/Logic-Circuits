`timescale 1ns/1ns
module datapath_TB();
	wire 	C0;
	logic 	zc = 1;
	logic 	clk = 0;
	logic 	enc = 0;
	logic 	rst = 1;
	wire 	[15:0] result;
	logic 	initr = 1;
	logic 	ldr = 0;
	logic 	add = 0;
	logic 	initt = 1;
	logic 	ldt = 0;
	logic 	get_data = 0;
	logic 	ldx = 1;
	logic 	[15:0] x = 16'b0000000100001100; // p/3
	wire 	[15:0] term;

	datapath dp(
	C0,
	zc,
	clk,
	enc,
	rst,
	result,
	initr,
	ldr,
	add,
	initt,
	ldt,
	get_data,
	ldx,
	x,
	term);

	always #500 clk = ~clk;


	initial begin
		#1000 rst = 0;
		#1000 initt = 0; initr = 0; zc = 0; ldx = 0;
		#1000 ldt = 1;
		#1000 
		#1000 get_data = 1;
		#1000 ldt = 0; ldr = 1; enc = 1; add = 0;
		#1000 ldr = 0; enc = 0;
			  get_data = 0; ldt = 1;
		#1000 
		#1000 get_data = 1;
		#1000 ldt = 0; ldr = 1; enc = 1; add = 1;
		#1000 ldr = 0; enc = 0;
		#1000 $stop;
	end
endmodule
