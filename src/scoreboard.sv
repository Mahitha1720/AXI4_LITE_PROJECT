class scoreboard extends uvm_scoreboard;
  `uvm_component_utils(scoreboard)

  uvm_tlm_analysis_fifo #(trans) ip_mon;
  uvm_tlm_analysis_fifo #(trans) op_mon;

  bit [31:0] mem[0:15];

  int resp_pass, resp_fail;
  int data_pass, data_fail;

  int write_count;
  int read_count;
  int trans_count;

  function new(string name="scoreboard", uvm_component parent=null);
    super.new(name,parent);
    ip_mon = new("ip_mon", this);
    op_mon = new("op_mon", this);
  endfunction

  task run_phase(uvm_phase phase);
    trans ip_seq, op_seq;

    forever begin
      ip_mon.get(ip_seq);
      op_mon.get(op_seq);

      trans_count++;

      if(ip_seq.is_write) begin
        write_count++;
        write_check(ip_seq, op_seq);
      end
      else begin
        read_count++;
        read_check(ip_seq, op_seq);
      end
    end
  endtask


  task write_check(trans ip_seq, trans op_seq);

    bit [1:0] exp_resp;
    bit [3:0] word_addr;
    bit       unaligned;
    bit       ro_region;
    bit       oob;
    string    reason;

    word_addr = ip_seq.AWADDR[5:2];
    unaligned = |ip_seq.AWADDR[1:0];
    ro_region = (word_addr >= 10) && (word_addr <= 12);
    oob       = (word_addr >= 16);

    // this decode block was missing -- exp_resp was silently defaulting to 0
    if(oob) begin
      exp_resp = 2'b11;
      reason = "OUT_OF_RANGE";
    end
    else if(ro_region) begin
      exp_resp = 2'b10;
      reason = "WRITE_BLOCKED_REGION";
    end
    else if(unaligned) begin
      exp_resp = 2'b10;
      reason = "UNALIGNED_ADDRESS";
    end
    else begin
      exp_resp = 2'b00;
      reason = "VALID_WRITE";
    end

    if(exp_resp == 2'b00) begin

      if(ip_seq.WSTRB[0])
        mem[word_addr][7:0] = ip_seq.WDATA[7:0];

      if(ip_seq.WSTRB[1])
        mem[word_addr][15:8] = ip_seq.WDATA[15:8];

      if(ip_seq.WSTRB[2])
        mem[word_addr][23:16] = ip_seq.WDATA[23:16];

      if(ip_seq.WSTRB[3])
        mem[word_addr][31:24] = ip_seq.WDATA[31:24];

    end

    if(exp_resp == op_seq.BRESP) begin
      resp_pass++;
      `uvm_info("SCB_WRITE_PASS",
        $sformatf("WRITE RESPONSE PASS | Addr=0x%02h Word=%0d | WDATA=0x%08h WSTRB=0x%h | BRESP=%b",
        ip_seq.AWADDR, word_addr, ip_seq.WDATA, ip_seq.WSTRB, op_seq.BRESP),
        UVM_LOW)
    end
    else begin
      resp_fail++;
      `uvm_error("SCB_WRITE_RESP_FAIL",
        $sformatf("WRITE RESPONSE FAIL | Addr=0x%02h Word=%0d | WDATA=0x%08h WSTRB=0x%h | EXPECTED BRESP=%b ACTUAL BRESP=%b",
        ip_seq.AWADDR, word_addr, ip_seq.WDATA, ip_seq.WSTRB, exp_resp, op_seq.BRESP))
    end

endtask


  task read_check(trans ip_seq, trans op_seq);

    bit [1:0]  exp_resp;
    bit [31:0] exp_rdata;
    bit [3:0]  word_addr;
    bit        unaligned;
    bit        wo_region;
    bit        oob;
    string     reason;

    word_addr = ip_seq.ARADDR[5:2];
    unaligned = |ip_seq.ARADDR[1:0];
    wo_region = (word_addr >= 13) && (word_addr <= 14);
    oob       = (word_addr >= 16);

    if(oob) begin
      exp_resp = 2'b11;
      reason = "OUT_OF_RANGE";
    end
    else if(wo_region) begin
      exp_resp = 2'b10;
      reason = "WRITE_ONLY_REGION";
    end
    else if(unaligned) begin
      exp_resp = 2'b10;
      reason = "UNALIGNED_ADDRESS";
    end
    else begin
      exp_resp = 2'b00;
      reason = "VALID_READ";
    end


    if(exp_resp == 2'b00)
      exp_rdata = mem[word_addr];
    else
      exp_rdata = 32'h00000000;


    if(exp_rdata == op_seq.RDATA) begin

      data_pass++;

      `uvm_info("SCB_READ_DATA_PASS",
        $sformatf(
        "READ DATA PASS | Addr=0x%02h Word=%0d | EXPECTED RDATA=0x%08h ACTUAL RDATA=0x%08h",
        ip_seq.ARADDR,
        word_addr,
        exp_rdata,
        op_seq.RDATA
        ),
        UVM_LOW)

    end
    else begin

      data_fail++;

      `uvm_error("SCB_READ_DATA_FAIL",
        $sformatf(
        "READ DATA FAIL | Addr=0x%02h Word=%0d | EXPECTED RDATA=0x%08h ACTUAL RDATA=0x%08h | Expected RESP=%b Actual RESP=%b",
        ip_seq.ARADDR,
        word_addr,
        exp_rdata,
        op_seq.RDATA,
        exp_resp,
        op_seq.RRESP
        ))

    end


    if(exp_resp == op_seq.RRESP) begin

      resp_pass++;

      `uvm_info("SCB_READ_RESP_PASS",
        $sformatf(
        "READ RESPONSE PASS | Addr=0x%02h Word=%0d | EXPECTED RRESP=%b ACTUAL RRESP=%b",
        ip_seq.ARADDR,
        word_addr,
        exp_resp,
        op_seq.RRESP
        ),
        UVM_LOW)

    end
    else begin

      resp_fail++;

      `uvm_error("SCB_READ_RESP_FAIL",
        $sformatf(
        "READ RESPONSE FAIL | Addr=0x%02h Word=%0d | EXPECTED RRESP=%b ACTUAL RRESP=%b ",
        ip_seq.ARADDR,
        word_addr,
        exp_resp,
        op_seq.RRESP
        ))

    end

  endtask


  function void report_phase(uvm_phase phase);

    super.report_phase(phase);


    `uvm_info("SCB_SUMMARY",
      $sformatf("TRANSACTIONS : TOTAL=%0d WRITE=%0d READ=%0d",
      trans_count, write_count, read_count),
      UVM_NONE)

    `uvm_info("SCB_SUMMARY",
      $sformatf("RESPONSE     : PASS=%0d FAIL=%0d",
      resp_pass, resp_fail),
      UVM_NONE)

    `uvm_info("SCB_SUMMARY",
      $sformatf("READ DATA    : PASS=%0d FAIL=%0d",
      data_pass, data_fail),
      UVM_NONE)

    `uvm_info("SCB_SUMMARY",
      $sformatf("TOTAL CHECKS : PASS=%0d FAIL=%0d",
      resp_pass + data_pass,
      resp_fail + data_fail),
      UVM_NONE)

    if((resp_fail + data_fail) == 0) begin
      `uvm_info("SCB_SUMMARY",
        "RESULT       : ALL SCOREBOARD CHECKS PASSED",
        UVM_NONE)
    end
    else begin
      `uvm_error("SCB_SUMMARY",
        $sformatf(
        "RESULT       : SCOREBOARD FAILURES DETECTED | Total FAIL=%0d",
        resp_fail + data_fail))
    end


  endfunction

endclass
