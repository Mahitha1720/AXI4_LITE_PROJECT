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
    trans aw_tr, w_tr, ar_tr;
    bit   aw_pending = 0;

    forever begin
      @(vif.in_mon_cb);


      if(vif.in_mon_cb.AWVALID && vif.in_mon_cb.AWREADY) begin
        aw_tr = trans::type_id::create("aw_tr");
        aw_tr.AWADDR = vif.in_mon_cb.AWADDR;
        aw_tr.AWPROT = vif.in_mon_cb.AWPROT;
        aw_pending   = 1;
        $display("[%0t] AWV=%b AWR=%b WV=%b WR=%b BV=%b BR=%b",
         $time,
         vif.in_mon_cb.AWVALID, vif.in_mon_cb.AWREADY,
         vif.in_mon_cb.WVALID, vif.in_mon_cb.WREADY,
         vif.in_mon_cb.BVALID, vif.in_mon_cb.BREADY);
      end


      if(vif.in_mon_cb.WVALID && vif.in_mon_cb.WREADY && aw_pending) begin
        w_tr          = aw_tr;
        w_tr.WDATA    = vif.in_mon_cb.WDATA;
        w_tr.WSTRB    = vif.in_mon_cb.WSTRB;
        w_tr.is_write = 1;
        inmon_port.write(w_tr);
        aw_pending = 0;
      end


      if(vif.in_mon_cb.ARVALID && vif.in_mon_cb.ARREADY) begin
        ar_tr          = trans::type_id::create("ar_tr");
        ar_tr.ARADDR   = vif.in_mon_cb.ARADDR;
        ar_tr.ARPROT   = vif.in_mon_cb.ARPROT;
        ar_tr.is_write = 0;
        inmon_port.write(ar_tr);
      end
    end
  endtask
endclass
