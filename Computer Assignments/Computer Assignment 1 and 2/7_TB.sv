`timescale 1ns/1ns
module TB5 ();
	logic [0:14] II=15'b0;
	wire [3:0] yy;
	OC15input_s UUT(II, yy);
	initial begin
	#100 II=15'b000100001010101;
	#100 II=15'b011110111000101;
	#100 II=15'b111111111111111;
	#100 $stop;
	end
endmodule