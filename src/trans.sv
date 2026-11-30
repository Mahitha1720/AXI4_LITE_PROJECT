`include "defines.svh"

class trans extends uvm_sequence_item;
  `uvm_object_utils(trans)

  rand bit is_write;

  rand bit [5:0] AWADDR;
  rand bit [2:0] AWPROT;
  rand bit [`DATA_WIDTH-1:0] WDATA;
  rand bit [3:0] WSTRB;
  bit [1:0] BRESP;

  rand bit [5:0] ARADDR;
  rand bit [2:0] ARPROT;
  bit [`DATA_WIDTH-1:0] RDATA;
  bit [1:0] RRESP;

  rand int unsigned aw_delay;
  rand int unsigned w_delay;
  rand int unsigned ar_delay;

  constraint c_addr {
  AWADDR inside {[6'h00:6'h3C]};
  ARADDR inside {[6'h00:6'h3C]};
  AWADDR[1:0] == 2'b00;
  ARADDR[1:0] == 2'b00;
}

  constraint c_delay{
    aw_delay inside {[0:5]};
    w_delay inside {[0:5]};
    ar_delay inside {[0:5]};
    w_delay != aw_delay;
}

  function new(string name="trans");
    super.new(name);
  endfunction
endclass
