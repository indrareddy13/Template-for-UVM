class src_monitor extends uvm_monitor;

	`uvm_component_utils(src_monitor)

	extern function new(string name="src_monitor",uvm_component parent);
endclass

function src_monitor::new(string name="src_monitor",uvm_component parent);
	super.new(name,parent);
endfunction
