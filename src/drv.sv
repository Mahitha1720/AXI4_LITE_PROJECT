class drv extends uvm_driver #(trans);
  `uvm_component_utils(drv)

  axi_config cfg;
  virtual axi_if.DRV vif;
  trans drv2dut;

  function new(string name="drv", uvm_component parent=null);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if(!uvm_config_db#(axi_config)::get(this,"","cfg",cfg))
      `uvm_fatal("DRV","config not found")

    vif = cfg.vif;
  endfunction

  task run_phase(uvm_phase phase);

    vif.drv_cb.AWVALID <= 0;
    vif.drv_cb.WVALID  <= 0;
    vif.drv_cb.BREADY  <= 0;
    vif.drv_cb.ARVALID <= 0;
    vif.drv_cb.RREADY  <= 0;

    @(posedge vif.ACLK);
    wait(vif.ARESETN);

    forever begin
      seq_item_port.get_next_item(drv2dut);

      $display("[%0t] DRV: is_write=%0d AWADDR=%h WSTRB=%h aw_delay=%0d w_delay=%0d ar_delay=%0d",
               $time,  drv2dut.is_write, drv2dut.AWADDR,
               drv2dut.WSTRB, drv2dut.aw_delay,
               drv2dut.w_delay, drv2dut.ar_delay);

      if(drv2dut.is_write)
        drive_write(drv2dut);
      else
        drive_read(drv2dut);

      seq_item_port.item_done();
    end
  endtask

  task drive_write(trans tr);

    fork
      begin
        repeat(tr.aw_delay)
          @(vif.drv_cb);

        vif.drv_cb.AWADDR  <= tr.AWADDR;
        vif.drv_cb.AWPROT  <= tr.AWPROT;
        vif.drv_cb.AWVALID <= 1'b1;

        do
          @(vif.drv_cb);
        while(!vif.drv_cb.AWREADY);

        vif.drv_cb.AWVALID <= 1'b0;

        $display("[%0t] DRV: AW handshake AWADDR=%h",$time, tr.AWADDR);
      end

      begin
        repeat(tr.w_delay)
          @(vif.drv_cb);

        vif.drv_cb.WDATA  <= tr.WDATA;
        vif.drv_cb.WSTRB  <= tr.WSTRB;
        vif.drv_cb.WVALID <= 1'b1;

        do
          @(vif.drv_cb);
        while(!vif.drv_cb.WREADY);

        vif.drv_cb.WVALID <= 1'b0;

        $display("[%0t] DRV: W handshake WDATA=%h WSTRB=%h",$time, tr.WDATA, tr.WSTRB);
      end
    join

    vif.drv_cb.BREADY <= 1'b1;

    $display("[%0t] DRV: BREADY=1", $time);

    do
      @(vif.drv_cb);
    while(!vif.drv_cb.BVALID);

    $display("[%0t] DRV: B handshake BRESP=%b",$time, vif.drv_cb.BRESP);

    vif.drv_cb.BREADY <= 1'b0;

  endtask

  task drive_read(trans tr);

    repeat(tr.ar_delay)
      @(vif.drv_cb);

    vif.drv_cb.ARADDR  <= tr.ARADDR;
    vif.drv_cb.ARPROT  <= tr.ARPROT;
    vif.drv_cb.ARVALID <= 1'b1;

    $display("[%0t] DRV: ARVALID=1 ARADDR=%h",$time, tr.ARADDR);

    do
      @(vif.drv_cb);
    while(!vif.drv_cb.ARREADY);

    vif.drv_cb.ARVALID <= 1'b0;

    vif.drv_cb.RREADY <= 1'b1;

    $display("[%0t] DRV: RREADY=1", $time);

    do
      @(vif.drv_cb);
    while(!vif.drv_cb.RVALID);

    $display("[%0t] DRV: R handshake RDATA=%h RRESP=%b",
             $time, vif.drv_cb.RDATA, vif.drv_cb.RRESP);

    vif.drv_cb.RREADY <= 1'b0;

  endtask

endclass
