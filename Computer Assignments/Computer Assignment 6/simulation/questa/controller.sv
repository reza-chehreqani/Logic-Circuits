module controller(input clk, rst, start, C0,
				  input [7:0] y, input [15:0] term,
				  output logic ready, enc, zc, ldx, initt, ldt,
						initr, ldr, get_x, get_data, add, sub);
	logic [2:0] ps, ns;
	parameter [2:0] Idle = 0, Init = 1, Load = 2, Mult1 = 3,
					Mult2 = 4, Mult3 = 5, Add_or_Sub = 6;
	wire tly;

	always @(ps, C0, start, tly) begin
		ns = Idle;
		case(ps)
			Idle: ns = start ? Init : Idle;
			Init: ns = start ? Init : Load;
			Load: ns = Mult1;
			Mult1: ns = Mult2;
			Mult2: ns = Mult3;
			Mult3: ns = Add_or_Sub;
			Add_or_Sub: ns = tly ? Idle : Mult1;
		endcase
	end

	always @(ps, C0, start, tly) begin
		ready = 1'b0; initt = 1'b0; initr = 1'b0; zc = 1'b0;
		ldx = 1'b0; get_x = 1'b0; ldt = 1'b0; get_data = 1'b0;
		ldr = 1'b0; enc = 1'b0; add = 1'b0; sub = 1'b0;
		
		case(ps)
			Idle: ready = 1'b1;
			Init: begin initt = 1'b1;
						initr = 1'b1;
						zc = 1'b1; end
			Load: ldx = 1'b1;
			Mult1: begin get_x = 1'b1;
						 ldt = 1'b1; end
			Mult2: begin get_x = 1'b1;
						 ldt = 1'b1; end
			Mult3: begin get_data = 1'b1;
						 ldt = 1'b1; end
			Add_or_Sub: begin ldr = 1'b1;
							  enc = 1'b1;
							  add = C0;
							  sub = ~C0; end
		endcase
	end

	always @(posedge clk, posedge rst)
		if(rst)
			ps <= Idle;
		else
			ps <= ns;

	assign tly = term < {8'b0, y};
endmodule
	