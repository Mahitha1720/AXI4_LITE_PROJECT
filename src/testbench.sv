
`include "uvm_macros.svh"
import uvm_pkg::*;

`include "axi_if.sv"
`include "test_pkg.sv"
import test_pkg::*;

module testbench;

bit ACLK;
bit ARESETN;

always #5 ACLK = ~ACLK;

initial begin
  ACLK = 0;
  ARESETN = 0;
  repeat(5) @(posedge ACLK);
  ARESETN = 1;
  repeat(10) @(posedge ACLK);
  ARESETN=0;
  repeat(2) @(posedge ACLK);
  ARESETN=1;
end

axi_if vif(.ACLK(ACLK), .ARESETN(ARESETN));

axi4_lite_slave #(
  .MEM_DEPTH(16),
  .DATA_WIDTH(32)
) dut (
  .ACLK(ACLK),
  .ARESETn(ARESETN),

  .AWADDR(vif.AWADDR),
  .AWPROT(vif.AWPROT),
  .AWVALID(vif.AWVALID),
  .AWREADY(vif.AWREADY),

  .WDATA(vif.WDATA),
  .WSTRB(vif.WSTRB),
  .WVALID(vif.WVALID),
  .WREADY(vif.WREADY),

  .BRESP(vif.BRESP),
  .BVALID(vif.BVALID),
  .BREADY(vif.BREADY),

  .ARADDR(vif.ARADDR),
  .ARPROT(vif.ARPROT),
  .ARVALID(vif.ARVALID),
  .ARREADY(vif.ARREADY),

  .RDATA(vif.RDATA),
  .RRESP(vif.RRESP),
  .RVALID(vif.RVALID),
  .RREADY(vif.RREADY)
);

initial begin
  axi_config cfg;
  cfg = axi_config::type_id::create("cfg");
  cfg.vif = vif;

  uvm_config_db#(axi_config)::set(null, "*", "cfg", cfg);

  run_test();
end

  initial begin
  #100000;
  `uvm_fatal("TIMEOUT", "Timed out: AWVALID and WVALID high at the same time")
end


endmodule

