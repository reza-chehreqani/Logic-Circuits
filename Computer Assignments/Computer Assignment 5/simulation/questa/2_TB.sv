`timescale 1ns/1ns
module nt_collectorTB();
	logic clk = 0, rst = 0, serIn = 0, i0 = 1, cnt_en = 0;
	wire Cout;
	wire [2:0] cnt;
	wire[7:0] parOut;

	nt_collector UUT3(Cout, i0, clk, cnt_en, rst, cnt, parOut, serIn);

	always #100 clk=~clk;
	initial begin
		#200 i0 = 0;
			 cnt_en = 1;
			 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 0;
		#200 serIn = 0;
		#200 serIn = 0;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 $stop;
	end
endmodule