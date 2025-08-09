class env extends uvm_env;
	`uvm_component_utils(env)

	src_agt_top src_top;
	dst_agt_top dst_top;

	sb sb_h;

	//v_sequencer v_seqr;
	
	env_config env_cfg;
	
	extern function new(string name="env",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
endclass

function env::new(string name="env",uvm_component parent);
	super.new(name,parent);
endfunction

function void env::build_phase(uvm_phase phase);
	super.build_phase(phase);
	if(!uvm_config_db#(env_config)::get(this,"","env_config",env_cfg))
		`uvm_fatal("CONFIG","Failed to get config in env")
	
	if(env_cfg.has_src_agent)begin
		uvm_config_db#(src_agt_config)::set(this,"*","src_agt_config",env_cfg.src_cfg);
		src_top=src_agt_top::type_id::create("src_top",this);
	end

	if(env_cfg.has_dst_agent)begin
		uvm_config_db#(dst_agt_config)::set(this,"*","dst_agt_config",env_cfg.dst_cfg);
		dst_top=dst_agt_top::type_id::create("dst_top",this);
	end

	if(env_cfg.has_scoreboard)
		sb_h=sb::type_id::create("sb_h",this);

	//if(env_cfg.has_v_sequencer)
		//v_seqr=v_sequencer::type_id::create("v_seqr",this);
	
endfunction
