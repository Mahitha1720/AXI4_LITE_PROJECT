class inmon extends uvm_monitor;
  `uvm_component_utils(inmon)

  virtual axi_if.IN_MON vif;
  axi_config cfg;
  uvm_analysis_port #(trans) inmon_port;

  function new(string name="inmon", uvm_component parent);
    super.new(name,parent);
    inmon_port = new("inmon_port", this);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(axi_config)::get(this,"","cfg",cfg))
      `uvm_fatal("IN_MON","config not found")
    vif = cfg.vif;
  endfunction


task run_phase(uvm_phase phase);
  trans aw_tr, ar_tr;
  bit aw_pending = 0;
  bit w_pending = 0;

  logic [31:0] w_data;
  logic [3:0]  w_strb;

  forever begin
    @(vif.in_mon_cb);

    if(vif.in_mon_cb.AWVALID && vif.in_mon_cb.AWREADY) begin
      aw_tr = trans::type_id::create("aw_tr");
      aw_tr.AWADDR = vif.in_mon_cb.AWADDR;
      aw_tr.AWPROT = vif.in_mon_cb.AWPROT;
      aw_pending = 1;
    end

    if(vif.in_mon_cb.WVALID && vif.in_mon_cb.WREADY) begin
      w_data = vif.in_mon_cb.WDATA;
      w_strb = vif.in_mon_cb.WSTRB;
      w_pending = 1;
    end

    if(aw_pending && w_pending) begin
      aw_tr.WDATA = w_data;
      aw_tr.WSTRB = w_strb;
      aw_tr.is_write = 1;

      inmon_port.write(aw_tr);

      aw_pending = 0;
      w_pending = 0;
    end

    if(vif.in_mon_cb.ARVALID && vif.in_mon_cb.ARREADY) begin
      ar_tr = trans::type_id::create("ar_tr");
      ar_tr.ARADDR = vif.in_mon_cb.ARADDR;
      ar_tr.ARPROT = vif.in_mon_cb.ARPROT;
      ar_tr.is_write = 0;
      inmon_port.write(ar_tr);
    end
  end
endtask

endclass
