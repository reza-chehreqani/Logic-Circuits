`timescale 1ns/1ns
module transmitterTB();
	logic clk = 0, rst = 0, serIn = 0, load = 1, cnt_en = 0, serInValid = 1;
	logic [7:0] parIn = 8'b00000110; 
	wire cout, serOut, serOutValid;
	wire [7:0] cnt;

	transmitter UUT4(cout, load, clk, cnt_en, rst, parIn, serOutValid, serInValid, serOut, serIn, cnt);
	
	always #100 clk=~clk;
	initial begin
		#200 load = 0;
			 cnt_en = 1;
			 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 0;
		#200 serIn = 0;
		#200 serIn = 1;
		#200 serIn = 0;
		#200 serIn = 1;

		#200 serIn = 1;
		#200 serIn = 0;
		#200 $stop;
	end
endmodule