class env extends uvm_env;
`uvm_component_utils(env)


in_agent in_agent_h;
out_agent out_agent_h;
scoreboard scb_h;
subscriber sub_h;
axi_config cfg;

  function new(string name="env", uvm_component parent=null);
super.new(name,parent);
endfunction

function void build_phase(uvm_phase phase);
super.build_phase(phase);

  if(!uvm_config_db #(axi_config)::get(this,"","axi_config", cfg))
`uvm_fatal("ENV", "Environment is failing")

in_agent_h= in_agent::type_id::create("in_agent_h", this);
out_agent_h=out_agent::type_id::create("out_agent",this);
scb_h= scoreboard::type_id::create("scb_h", this);
sub_h=subscriber::type_id::create("sub_h", this);

endfunction

function void connect_phase(uvm_phase phase);
super.connect_phase(phase);

in_agent_h.inmon_h.inmon_port.connect(scb_h.ip_mon.analysis_export);
out_agent_h.outmon_h.outmon_port.connect(scb_h.op_mon.analysis_export);
in_agent_h.inmon_h.inmon_port.connect(sub_h.analysis_export);

endfunction

endclass
