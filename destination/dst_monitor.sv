class dst_monitor extends uvm_monitor;

	`uvm_component_utils(dst_monitor)

	extern function new(string name="dst_monitor",uvm_component parent);
endclass

function dst_monitor::new(string name="dst_monitor",uvm_component parent);
	super.new(name,parent);
endfunction
