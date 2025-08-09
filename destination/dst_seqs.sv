//dst seqs

class dst_seqs extends uvm_sequence#(dst_xtn);

	`uvm_object_utils(dst_seqs)

	extern function new(string name="dst_seqs");
endclass

function dst_seqs::new(string name="dst_seqs");
	super.new(name);
endfunction
