// SOurce agent top

class src_agt_top extends uvm_env;

	`uvm_component_utils(src_agt_top)

	src_agent agnth;

	extern function new(string name="src_agt_top",uvm_component parent);
	extern function void build_phase(uvm_phase phase);

endclass

function src_agt_top::new(string name="src_agt_top",uvm_component parent);
	super.new(name,parent);
endfunction

function void src_agt_top::build_phase(uvm_phase phase);
	super.build_phase(phase);
	agnth=src_agent::type_id::create("agnth",this);
	
endfunction
