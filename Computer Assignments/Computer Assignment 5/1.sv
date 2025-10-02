module sequencer(input clk, rst, serIn, comp, output w);
	logic [2:0] ns, ps;
	parameter[2:0] A=0, B=1, C=2, D=3, E=4, F=5, G=6, H=7;

	always @(ps, comp, serIn) begin
		ns = A;
		case(ps)
			A: ns = serIn ? A : B;
			B: ns = serIn ? C : B;
			C: ns = serIn ? D : B;
			D: ns = serIn ? E : B;
			E: ns = serIn ? F : B;
			F: ns = serIn ? G : B;
			G: ns = serIn ? A : H;
			H: ns = comp ? A : H;
			default: ns = A;
		endcase
	end
	
	assign w = (ps == H) ? 1'b1 : 1'b0;

	always @(posedge clk, posedge rst)
		if(rst)
			ps <= A;
		else
			ps <= ns;
endmodule