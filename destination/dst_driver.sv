//dst driver
class dst_driver extends uvm_driver#(dst_xtn);

	`uvm_component_utils(dst_driver)

	extern function new(string name="dst_driver",uvm_component parent);
endclass

function dst_driver::new(string name="dst_driver",uvm_component parent);
	super.new(name,parent);
endfunction
