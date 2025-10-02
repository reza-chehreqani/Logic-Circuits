`timescale 1ns/1ns
module TB2 ();
	logic aa=0, bb=0, cc=0;
	wire [1:0] yy, ww;
	OC3input_s UUT1(aa, bb, cc, yy);
	OC3input_g UUT2(aa, bb, cc, ww);
	initial begin
	#50 bb=1;
	#50 aa=1;
	#50 bb=0;
	#50 cc=1;
	#50 bb=1;
	#50 aa=0;
	#50 bb=0;
	#50 cc=0;
	#50 $stop;
	end
endmodule