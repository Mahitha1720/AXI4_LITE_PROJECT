class in_agent extends uvm_agent;
`uvm_component_utils(in_agent)

inmon inmon_h;
drv drv_h;
seqr seqr_h;
axi_config cfg;

  function new(string name="in_agent", uvm_component parent=null);
super.new(name,parent);
endfunction

function void build_phase(uvm_phase phase);
super.build_phase(phase);

  if(!uvm_config_db #(axi_config)::get(this," ","axi_config", cfg))
`uvm_fatal("IN_AGENT", "Input Agent is failing")

inmon_h= inmon::type_id::create("inmon_h", this);

  if(cfg.input_agent_is_active==UVM_ACTIVE)
drv_h= drv::type_id::create("drv_h", this);
seqr_h= seqr::type_id::create("seqr_h", this);
endfunction

function void connect_phase(uvm_phase phase);
super.connect_phase(phase);
drv_h.seq_item_port.connect(seqr_h.seq_item_export);
endfunction

endclass
