`include "defines.svh"
interface axi_if(input bit ACLK,input bit ARESETN);


  // WRITE ADDRESS CHANNEL
  logic [`ADDR_WIDTH-1:0] AWADDR;
  logic [2:0] AWPROT;
  logic AWVALID;
  logic AWREADY;

  // WRITE DATA CHANNEL
  logic [`DATA_WIDTH-1:0]WDATA;
  logic [(`DATA_WIDTH/8)-1:0] WSTRB;
  logic WVALID;
  logic WREADY;

  // WRITE RESPONSE CHANNEL
  logic [1:0] BRESP;
  logic BVALID;
  logic BREADY;

  // READ ADDRESS CHANNEL
  logic [`ADDR_WIDTH-1:0] ARADDR;
  logic [2:0] ARPROT;
  logic ARVALID;
  logic ARREADY;

  // READ DATA CHANNEL
  logic [`DATA_WIDTH-1:0] RDATA;
  logic [1:0] RRESP;
  logic RVALID;
  logic RREADY;


  clocking drv_cb @(posedge ACLK);
    default input #1step output #0;
    output AWADDR, AWPROT, AWVALID;
    input  AWREADY;
    output WDATA, WSTRB, WVALID;
    input  WREADY;
    input  BRESP, BVALID;
    output BREADY;
    output ARADDR, ARPROT, ARVALID;
    input  ARREADY;
    input  RDATA, RRESP, RVALID;
    output RREADY;
  endclocking


clocking in_mon_cb @(posedge ACLK);
    default input #1step output #0;
    input AWADDR, AWPROT, AWVALID, AWREADY;
    input WDATA, WSTRB, WVALID, WREADY;
    input BVALID, BREADY;
    input ARADDR, ARPROT, ARVALID, ARREADY;
    input RVALID, RREADY;
endclocking

clocking out_mon_cb @(posedge ACLK);
    default input #1step output #0;

    input AWVALID, AWREADY;
    input WVALID, WREADY;

    input BRESP, BVALID, BREADY;
    input RDATA, RRESP, RVALID, RREADY;
endclocking

  modport DRV(input ACLK, ARESETN, clocking drv_cb);
  modport IN_MON(input ACLK, ARESETN, clocking in_mon_cb);
  modport OUT_MON(input ACLK, ARESETN, clocking out_mon_cb);


 property p_awvalid_hold;
   @(posedge ACLK) disable iff(!ARESETN)
  AWVALID && !AWREADY |=> AWVALID;
endproperty

a_awvalid_hold: assert property(p_awvalid_hold)
  $display("[ASSERT PASS] AWVALID: Held until AWREADY");
else
  $display("[ASSERT FAIL] AWVALID: Dropped before AWREADY");


property p_awaddr_stable;
  @(posedge ACLK) disable iff(!ARESETN)
  AWVALID && !AWREADY |=> $stable(AWADDR);
endproperty

a_awaddr_stable: assert property(p_awaddr_stable)
  $display("[ASSERT PASS] AWADDR: Stable until AWREADY");
else
  $display("[ASSERT FAIL] AWADDR: Changed before AWREADY");


property p_wvalid_hold;
  @(posedge ACLK) disable iff(!ARESETN)
  WVALID && !WREADY |=> WVALID;
endproperty

a_wvalid_hold: assert property(p_wvalid_hold)
  $display("[ASSERT PASS] WVALID: Held until WREADY");
else
  $display("[ASSERT FAIL] WVALID: Dropped before WREADY");


property p_wdata_stable;
  @(posedge ACLK) disable iff(!ARESETN)
  WVALID && !WREADY |=> $stable(WDATA);
endproperty

a_wdata_stable: assert property(p_wdata_stable)
  $display("[ASSERT PASS] WDATA: Stable until WREADY");
else
  $display("[ASSERT FAIL] WDATA: Changed before WREADY");


property p_arvalid_hold;
  @(posedge ACLK) disable iff(!ARESETN)
  ARVALID && !ARREADY |=> ARVALID;
endproperty

a_arvalid_hold: assert property(p_arvalid_hold)
  $display("[ASSERT PASS] ARVALID: Held until ARREADY");
else
  $display("[ASSERT FAIL] ARVALID: Dropped before ARREADY");


property p_araddr_stable;
  @(posedge ACLK) disable iff(!ARESETN)
  ARVALID && !ARREADY |=> $stable(ARADDR);
endproperty

a_araddr_stable: assert property(p_araddr_stable)
  $display("[ASSERT PASS] ARADDR: Stable until ARREADY");
else
  $display("[ASSERT FAIL] ARADDR: Changed before ARREADY");


property p_bvalid_hold;
  @(posedge ACLK) disable iff(!ARESETN)
  BVALID && !BREADY |=> BVALID;
endproperty

a_bvalid_hold: assert property(p_bvalid_hold)
  $display("[ASSERT PASS] BVALID: Held until BREADY");
else
  $display("[ASSERT FAIL] BVALID: Dropped before BREADY");


property p_bresp_stable;
  @(posedge ACLK) disable iff(!ARESETN)
  BVALID && !BREADY |=> $stable(BRESP);
endproperty

a_bresp_stable: assert property(p_bresp_stable)
  $display("[ASSERT PASS] BRESP: Stable until BREADY");
else
  $display("[ASSERT FAIL] BRESP: Changed before BREADY");


property p_rvalid_hold;
  @(posedge ACLK) disable iff(!ARESETN)
  RVALID && !RREADY |=> RVALID;
endproperty

a_rvalid_hold: assert property(p_rvalid_hold)
  $display("[ASSERT PASS] RVALID: Held until RREADY");
else
  $display("[ASSERT FAIL] RVALID: Dropped before RREADY");


property p_rdata_stable;
  @(posedge ACLK) disable iff(!ARESETN)
  RVALID && !RREADY |=> $stable(RDATA);
endproperty

a_rdata_stable: assert property(p_rdata_stable)
  $display("[ASSERT PASS] RDATA: Stable until RREADY");
else
  $display("[ASSERT FAIL] RDATA: Changed before RREADY");


property p_rresp_stable;
  @(posedge ACLK) disable iff(!ARESETN)
  RVALID && !RREADY |=> $stable(RRESP);
endproperty

a_rresp_stable: assert property(p_rresp_stable)
  $display("[ASSERT PASS] RRESP: Stable until RREADY");
else
  $display("[ASSERT FAIL] RRESP: Changed before RREADY");


property p_awaddr_aligned;
@(posedge ACLK) disable iff(!ARESETN)
AWVALID |-> AWADDR[1:0] == 2'b00;
endproperty

a_awaddr_aligned: assert property(p_awaddr_aligned)
$display("[ASSERT PASS] AWADDR: Address is aligned");
else
$display("[ASSERT FAIL] AWADDR: Address is not aligned");

property p_araddr_aligned;
@(posedge ACLK) disable iff(!ARESETN)
ARVALID |-> ARADDR[1:0] == 2'b00;
endproperty

a_araddr_aligned: assert property(p_araddr_aligned)
$display("[ASSERT PASS] ARADDR: Address is aligned");
else
$display("[ASSERT FAIL] ARADDR: Address is not aligned");


endinterface
