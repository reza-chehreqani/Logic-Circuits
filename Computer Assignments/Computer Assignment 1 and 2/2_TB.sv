`timescale 1ns/1ns
module TB ();
	logic aa=0, bb=0, cc=0;
	wire [1:0] yy;
	OC3input_s UUT(aa, bb, cc, yy);
	initial begin
	#30 bb=1;
	#30 aa=1;
	#30 bb=0;
	#30 cc=1;
	#30 bb=1;
	#30 aa=0;
	#30 bb=0;
	#30 cc=0;
	#30 $stop;
	end
endmodule
