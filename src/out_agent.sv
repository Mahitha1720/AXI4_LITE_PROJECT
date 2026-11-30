class out_agent extends uvm_agent;
`uvm_component_utils(out_agent)


outmon outmon_h;
axi_config cfg;

  function new(string name="out_agent", uvm_component parent=null);
super.new(name,parent);
endfunction

function void build_phase(uvm_phase phase);
super.build_phase(phase);

  if(!uvm_config_db #(axi_config)::get(this," ","axi_config", cfg))
`uvm_fatal("OUT_AGENT", "Output Agent is failing")

    if(cfg.output_agent_is_active==UVM_PASSIVE)
outmon_h= outmon::type_id::create("outmon_h", this);
endfunction

endclass
