import uvm_pkg::*;

class axi_config extends uvm_object;
  `uvm_object_utils(axi_config)

virtual axi_if vif;

  function new(string name="axi_config");
super.new(name);
endfunction

uvm_active_passive_enum input_agent_is_active;
uvm_active_passive_enum output_agent_is_active;
endclass
