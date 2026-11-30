
class test extends uvm_test;
  `uvm_component_utils(test)

env env_h;
axi_config cfg;

  function new(string name = "test", uvm_component parent=null);
super.new(name, parent);
endfunction

function void build_phase(uvm_phase phase);
  super.build_phase(phase);

  if(!uvm_config_db#(axi_config)::get(this,"","cfg",cfg))
    `uvm_fatal("TEST","axi_config not found -- check testbench module's config_db::set")

  cfg.input_agent_is_active  = UVM_ACTIVE;
  cfg.output_agent_is_active = UVM_PASSIVE;

  uvm_config_db#(axi_config)::set(this,"*","axi_config",cfg);

  env_h = env::type_id::create("env_h", this);
endfunction

function void end_of_elaboration_phase(uvm_phase phase);
super.end_of_elaboration_phase(phase);
uvm_top.print_topology();
endfunction

endclass


class test_write extends test;
  `uvm_component_utils(test_write)

  seq_write s1;

  function new(string name="test_write", uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s1=seq_write::type_id::create("s1");
    s1.start(env_h.in_agent_h.seqr_h);
    phase.drop_objection(this);
  endtask
endclass


class test_write_addr extends test;
  `uvm_component_utils(test_write_addr)

  seq_write_addr s2;

  function new(string name="test_write_addr", uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s2=seq_write_addr::type_id::create("s2");
    s2.start(env_h.in_agent_h.seqr_h);
    phase.drop_objection(this);
  endtask
endclass


class test_write_data extends test;
  `uvm_component_utils(test_write_data)

  seq_write_data s3;

  function new(string name="test_write_data", uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s3=seq_write_data::type_id::create("s3");
    s3.start(env_h.in_agent_h.seqr_h);
    phase.drop_objection(this);
  endtask
endclass


class test_full_byte_write extends test;
  `uvm_component_utils(test_full_byte_write)

  seq_full_byte_write s4;

  function new(string name="test_full_byte_write", uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s4=seq_full_byte_write::type_id::create("s4");
    s4.start(env_h.in_agent_h.seqr_h);
    phase.drop_objection(this);
  endtask
endclass


class test_strb_write extends test;
  `uvm_component_utils(test_strb_write)

  seq_strb_write s5;

  function new(string name="test_strb_write", uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s5=seq_strb_write::type_id::create("s5");
    s5.start(env_h.in_agent_h.seqr_h);
    phase.drop_objection(this);
  endtask
endclass


class test_write_resp extends test;
  `uvm_component_utils(test_write_resp)

  seq_write_resp s6;

  function new(string name="test_write_resp", uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s6=seq_write_resp::type_id::create("s6");
    s6.start(env_h.in_agent_h.seqr_h);
    phase.drop_objection(this);
  endtask
endclass


class test_read_addr extends test;
  `uvm_component_utils(test_read_addr)

  seq_read_addr s7;

  function new(string name="test_read_addr", uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s7=seq_read_addr::type_id::create("s7");
    s7.start(env_h.in_agent_h.seqr_h);
    phase.drop_objection(this);
  endtask
endclass



class test_write_read extends test;
  `uvm_component_utils(test_write_read)

  seq_write_read s9;

  function new(string name="test_write_read", uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s9=seq_write_read::type_id::create("s9");
    s9.start(env_h.in_agent_h.seqr_h);
    phase.drop_objection(this);
  endtask
endclass


class test_slverr_write extends test;
  `uvm_component_utils(test_slverr_write)

  seq_slverr_write s10;

  function new(string name="test_slverr_write", uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s10=seq_slverr_write::type_id::create("s10");
    s10.start(env_h.in_agent_h.seqr_h);
    phase.drop_objection(this);
  endtask
endclass


class test_slverr_read extends test;
  `uvm_component_utils(test_slverr_read)

  seq_slverr_read s11;

  function new(string name="test_slverr_read", uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s11=seq_slverr_read::type_id::create("s11");
    s11.start(env_h.in_agent_h.seqr_h);
    phase.drop_objection(this);
  endtask
endclass


class test_decerr_write extends test;
  `uvm_component_utils(test_decerr_write)

  seq_decerr_write s12;

  function new(string name="test_decerr_write", uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s12=seq_decerr_write::type_id::create("s12");
    s12.start(env_h.in_agent_h.seqr_h);
    phase.drop_objection(this);
  endtask
endclass


class test_decerr_read extends test;
  `uvm_component_utils(test_decerr_read)

  seq_decerr_read s13;

  function new(string name="test_decerr_read", uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s13=seq_decerr_read::type_id::create("s13");
    s13.start(env_h.in_agent_h.seqr_h);
    phase.drop_objection(this);
  endtask
endclass


class test_simul extends test;
  `uvm_component_utils(test_simul)

  seq_simul s14;

  function new(string name="test_simul", uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s14=seq_simul::type_id::create("s14");
    s14.start(env_h.in_agent_h.seqr_h);
    phase.drop_objection(this);
  endtask
endclass


class test_unaligned_write extends test;
  `uvm_component_utils(test_unaligned_write)

  seq_unaligned_write s15;

  function new(string name="test_unaligned_write", uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s15=seq_unaligned_write::type_id::create("s15");
    s15.start(env_h.in_agent_h.seqr_h);
    phase.drop_objection(this);
  endtask
endclass


class test_unaligned_read extends test;
  `uvm_component_utils(test_unaligned_read)

  seq_unaligned_read s16;

  function new(string name="test_unaligned_read", uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s16=seq_unaligned_read::type_id::create("s16");
    s16.start(env_h.in_agent_h.seqr_h);
    phase.drop_objection(this);
  endtask
endclass


class test_boundary_write extends test;
  `uvm_component_utils(test_boundary_write)

  seq_boundary_write s17;

  function new(string name="test_boundary_write", uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s17=seq_boundary_write::type_id::create("s17");
    s17.start(env_h.in_agent_h.seqr_h);
    phase.drop_objection(this);
  endtask
endclass


class test_boundary_read extends test;
  `uvm_component_utils(test_boundary_read)

  seq_boundary_read s18;

  function new(string name="test_boundary_read", uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s18=seq_boundary_read::type_id::create("s18");
    s18.start(env_h.in_agent_h.seqr_h);
    phase.drop_objection(this);
  endtask
endclass


class test_idle extends test;
  `uvm_component_utils(test_idle)

  seq_idle s19;

  function new(string name="test_idle", uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s19=seq_idle::type_id::create("s19");
    s19.start(env_h.in_agent_h.seqr_h);
    phase.drop_objection(this);
  endtask
endclass


class test_read extends test;
  `uvm_component_utils(test_read)

  seq_read s20;

  function new(string name="test_read", uvm_component parent);
    super.new(name,parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s20=seq_read::type_id::create("s20");
    s20.start(env_h.in_agent_h.seqr_h);
    phase.drop_objection(this);
  endtask
endclass
