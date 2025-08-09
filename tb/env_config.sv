class env_config extends uvm_object;
	`uvm_object_utils(env_config)

	bit has_src_agent=1;
	bit has_dst_agent=1;
	bit has_scoreboard=1;
	//bit has_v_sequencer=1;

	src_agt_config src_cfg;
	dst_agt_config dst_cfg;
	
	extern function new(string name="env_config");
endclass

function env_config::new(string name="env_config");
	super.new(name);
endfunction
