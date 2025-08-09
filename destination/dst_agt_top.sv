//dst_agt_top

class dst_agt_top extends uvm_env;

	`uvm_component_utils(dst_agt_top)

	dst_agent agnth;

	extern function new(string name="dst_agt_top",uvm_component parent);
	extern function void build_phase(uvm_phase phase);

endclass

function dst_agt_top::new(string name="dst_agt_top",uvm_component parent);
	super.new(name,parent);
endfunction

function void dst_agt_top::build_phase(uvm_phase phase);
	super.build_phase(phase);
	agnth=dst_agent::type_id::create("agnth",this);
	
endfunction
