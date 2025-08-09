//dst_xtn

class dst_xtn extends uvm_sequence_item;

	`uvm_object_utils(dst_xtn)

	extern function new(string name="dst_xtn");
endclass

function dst_xtn::new(string name="dst_xtn");
	super.new(name);
endfunction
