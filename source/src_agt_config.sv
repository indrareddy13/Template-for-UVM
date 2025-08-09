class src_agt_config extends uvm_object;

	`uvm_object_utils(src_agt_config)

	virtual apb_if vif;

	uvm_active_passive_enum is_active=UVM_ACTIVE;

	extern function new(string name="src_agt_config");
endclass

function src_agt_config::new(string name="src_agt_config");
	super.new(name);
endfunction
