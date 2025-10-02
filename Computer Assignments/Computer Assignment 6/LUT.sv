module LUT(input [2:0] adr, output [15:0] data);
	logic [15:0] datat;
	
	always @(adr)
		case(adr)
			0: datat = 16'h0080; // 1/2
			1: datat = 16'h0015; // 1/(3*4)
			2: datat = 16'h0008; // 1/(5*6)
			3: datat = 16'h0004; // 1/(7*8)
			4: datat = 16'h0002; // 1/(9*10)
			5: datat = 16'h0001; // 1/(11*12)
		endcase
		
	assign data = datat;
endmodule