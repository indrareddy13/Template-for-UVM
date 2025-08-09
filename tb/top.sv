module top;

	import uvm_pkg::*;
	import apb_pkg::*;
	
	bit clk;
	always #5 clk=~clk;
	
	apb_if vif(clk);



	initial begin
		uvm_config_db#(virtual apb_if)::set(null,"*","apb_if",vif);
		run_test("test");
	end
endmodule
