`timescale 1ns/1ns
module sequencerTB();
	logic clk = 0, rst = 0, serIn = 0, comp = 0;
	wire w1, w2;

	sequencer UUT1(clk, rst, serIn, comp, w1);
	sequencerQ UUT2(clk, rst, serIn, comp, w2);

	always #100 clk=~clk;
	initial begin
			 rst = 1;
		#200 rst = 0;
			 serIn = 0;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 0;

		#200 serIn = 0;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 1;
		
		#200 comp = 1;

		#200 serIn = 0;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 0;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 $stop;
	end
endmodule
