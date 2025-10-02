module sequencerQ(input clk, rst, serIn, cout1, cout2, output logic cnt1_en, cnt2_en, i0, load, serOutValid);
	logic [3:0] ns, ps;
	parameter[3:0] idle=0, A=1, B=2, C=3, D=4, E=5, init=6, get_num=7, loading=8, transmit=9;

	always @(ps, serIn, cout1, cout2) begin
		ns = idle;
		i0 = 1'b0; load = 1'b0;
		cnt1_en = 1'b0; cnt2_en = 1'b0;
		serOutValid = 1'b0;
		case(ps)
			idle: ns = serIn ? idle : A;
			A: ns = serIn ? B : A;
			B: ns = serIn ? C : A;
			C: ns = serIn ? D : A;
			D: ns = serIn ? E : A;
			E: ns = serIn ? init : A;
			init: begin i0 = 1'b1; ns = serIn ? idle : get_num; end
			get_num: begin cnt1_en = 1'b1; ns = cout1 ? loading : get_num; end
			loading: begin serOutValid = 1'b1; load = 1'b1; ns = transmit; end
			transmit: begin serOutValid = 1'b1; cnt2_en = 1'b1; ns = cout2 ? idle : transmit; end
			default: ns = idle;
		endcase
	end

	always @(posedge clk, posedge rst)
		if(rst)
			ps <= A;
		else
			ps <= ns;
endmodule