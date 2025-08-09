class src_agent extends uvm_agent;

	`uvm_component_utils(src_agent)

	src_driver drvh;
	src_sequencer seqr;
	src_monitor monh;

	src_agt_config src_cfg;


	extern function new(string name="src_agent",uvm_component parent);
	extern function void build_phase(uvm_phase phase);

endclass

function src_agent::new(string name="src_agent",uvm_component parent);
	super.new(name,parent);
endfunction

function void src_agent::build_phase(uvm_phase phase);
	super.build_phase(phase);
	if(!uvm_config_db#(src_agt_config)::get(this,"","src_agt_config",src_cfg))
		`uvm_fatal("CONFIG","Failed to get config in src_agent")
	monh=src_monitor::type_id::create("monh",this);
	if(src_cfg.is_active==UVM_ACTIVE) begin
		drvh=src_driver::type_id::create("drvh",this);
		seqr=src_sequencer::type_id::create("seqr",this);
	end
endfunction
