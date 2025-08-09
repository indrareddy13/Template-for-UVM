class src_seqs extends uvm_sequence#(src_xtn);

	`uvm_object_utils(src_seqs)

	extern function new(string name="src_seqs");
endclass

function src_seqs::new(string name="src_seqs");
	super.new(name);
endfunction
