`timescale 1ns/1ns
module sequencerTB();
	logic clk = 0, rst = 1, serIn = 0, cout1 = 0, cout2 = 0;
	wire cnt1_en1, cnt1_en2, cnt2_en1, cnt2_en2, i01, i02, load1, load2, serOutValid1, serOutValid2;

	sequencer UUT1(clk, rst, serIn, cout1, cout2, cnt1_en1, cnt2_en1, i01, load1, serOutValid1);
	sequencerQ UUT2(clk, rst, serIn, cout1, cout2, cnt1_en2, cnt2_en2, i02, load2, serOutValid2);

	always #100 clk=~clk;
	initial begin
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
		
		#200 cout1 = 1;

		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 0;
		#200 serIn = 1;

		#200 cout2 = 1;

		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 $stop;
	end
endmodule
