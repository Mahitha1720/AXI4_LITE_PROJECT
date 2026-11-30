class subscriber extends uvm_subscriber #(trans);
  `uvm_component_utils(subscriber)

  trans t;

  covergroup in_cg;

    cp_awaddr: coverpoint t.AWADDR iff (t.is_write) {
      bins valid   = {[32'h0000_0000:32'h0000_003F]};
      bins invalid = {[32'h0000_0040:32'h0000_007C]};
    }

    cp_awprot: coverpoint t.AWPROT iff (t.is_write) {
      bins b1 = {3'b000};
    }

    cp_wdata: coverpoint t.WDATA iff (t.is_write) {
      illegal_bins zero= {0};
      bins other[1] = default;
    }

    cp_wstrb: coverpoint t.WSTRB iff (t.is_write) {
      bins strb_bins = {[1:15]};
    }

    cp_araddr: coverpoint t.ARADDR iff (!t.is_write) {
      bins valid   = {[32'h0000_0000:32'h0000_003F]};
      bins invalid = {[32'h0000_0040:32'h0000_007C]};
    }

    cp_arprot: coverpoint t.ARPROT iff (!t.is_write) {
      bins b4 = {3'b000};
    }

    cp_rdata: coverpoint t.RDATA iff (!t.is_write) {
      bins zero = {32'h00000000};
      bins non_zero = default;
    }


    cp_is_write: coverpoint t.is_write {
      bins read  = {1'b0};
      bins write = {1'b1};
    }

    cp_awaddr_awprot: cross cp_awaddr, cp_awprot;
    cp_araddr_arprot: cross cp_araddr, cp_arprot;

  endgroup

  function new(string name="subscriber", uvm_component parent=null);
    super.new(name,parent);
    in_cg = new();
  endfunction

  function void write(trans t);

    this.t = t;

    $display("SUBSCRIBER: is_write=%0d AWADDR=%0h AWPROT=%0h WDATA=%0h WSTRB=%0h BRESP=%0h ARADDR=%0h ARPROT=%0h RDATA=%0h RRESP=%0h",
             t.is_write,
             t.AWADDR,
             t.AWPROT,
             t.WDATA,
             t.WSTRB,
             t.BRESP,
             t.ARADDR,
             t.ARPROT,
             t.RDATA,
             t.RRESP);

    in_cg.sample();

    $display("COVERAGE:%0.2f", in_cg.get_coverage());

  endfunction

endclass
