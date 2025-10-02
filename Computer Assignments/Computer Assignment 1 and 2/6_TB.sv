`timescale 1ns/1ns
module TB4 ();
	logic [0:6] II=7'b0;
	wire [2:0] yy, ww;
	OC7input_s UUT1(II, yy);
	OC7input_a UUT2(II, ww);
	initial begin
	#150 II=7'b1000100;
	#150 II=7'b0111101;
	#150 II=7'b1111111;
	#150 $stop;
	end
endmodule
