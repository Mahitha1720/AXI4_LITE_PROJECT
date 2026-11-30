class outmon extends uvm_monitor;
  `uvm_component_utils(outmon)

  virtual axi_if.OUT_MON vif;
  axi_config cfg;
  uvm_analysis_port #(trans) outmon_port;

  function new(string name="outmon", uvm_component parent);
    super.new(name,parent);
    outmon_port = new("outmon_port", this);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(axi_config)::get(this,"","cfg",cfg))
      `uvm_fatal("OUT_MON","config not found")
    vif = cfg.vif;
  endfunction

  task run_phase(uvm_phase phase);
    trans tr;
    forever begin
      @(vif.out_mon_cb);

      if(vif.out_mon_cb.BVALID && vif.out_mon_cb.BREADY) begin
        tr = trans::type_id::create("tr");
        tr.is_write = 1;
        tr.BRESP    = vif.out_mon_cb.BRESP;
        outmon_port.write(tr);
      end

      if(vif.out_mon_cb.RVALID && vif.out_mon_cb.RREADY) begin
        tr = trans::type_id::create("tr");
        tr.is_write = 0;
        tr.RDATA    = vif.out_mon_cb.RDATA;
        tr.RRESP    = vif.out_mon_cb.RRESP;
        outmon_port.write(tr);
      end
      $display("[%0t] AWV=%b AWR=%b WV=%b WR=%b BV=%b BR=%b",
         $time,
         vif.out_mon_cb.AWVALID, vif.out_mon_cb.AWREADY,
         vif.out_mon_cb.WVALID, vif.out_mon_cb.WREADY,
         vif.out_mon_cb.BVALID, vif.out_mon_cb.BREADY,);
    end
  endtask
endclass
