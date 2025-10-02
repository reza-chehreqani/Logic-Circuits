module register(input clk, rst, init, load, input [15:0] par_in, output [15:0] par_out);
	logic [15:0] register_in;
	
	always @(posedge clk, posedge rst)
		if(rst)
			register_in <= 16'b0;
		else if(init)
			register_in <= 16'b0000000100000000;
		else if(load)
			register_in <= par_in;
			
	assign par_out = register_in;
endmodule