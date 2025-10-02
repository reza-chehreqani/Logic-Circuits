`timescale 1ns/1ns
module serial_transmitterTB();
	logic serIn=0, clk=0, rst=1;
	wire serOut, serOutValid;

	serial_transmitter UUT5(serOutValid, clk, rst, serIn, serOut);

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

		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 0;
		#200 serIn = 0;
		#200 serIn = 0;
		#200 serIn = 0;
		#200 serIn = 0;
		#200 serIn = 0;

		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 1;
		#200 serIn = 0;
		#200 serIn = 0;
		#200 serIn = 0;
		#200 serIn = 0;

		#200 $stop;
	end
endmodule