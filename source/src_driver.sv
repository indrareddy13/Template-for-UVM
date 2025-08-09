class src_driver extends uvm_driver#(src_xtn);

	`uvm_component_utils(src_driver)

	extern function new(string name="src_driver",uvm_component parent);
endclass

function src_driver::new(string name="src_driver",uvm_component parent);
	super.new(name,parent);
endfunction
