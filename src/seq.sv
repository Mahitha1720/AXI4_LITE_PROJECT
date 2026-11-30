class seq extends uvm_sequence #(trans);
`uvm_object_utils(seq)

function new(string name="seq");
super.new(name);
endfunction

task body();
  repeat(30) begin
req= trans::type_id::create("req");
start_item(req);
assert(req.randomize());
finish_item(req);
end
endtask
endclass


// 1. WRITE

class seq_write extends uvm_sequence #(trans);
  `uvm_object_utils(seq_write)

  trans req;

  function new(string name="seq_write");
    super.new(name);
  endfunction

  task body();
    repeat(100) begin
      req = trans::type_id::create("req");
      start_item(req);

      assert(req.randomize() with {
        is_write == 1'b1;

        AWADDR inside {
          [32'h0000_0000:32'h0000_0024],
          [32'h0000_003C:32'h0000_003C]
        };

        WSTRB    == 4'b1111;
      });

      finish_item(req);
    end
  endtask

endclass



// 2. WRITE ADDRESS CHANNEL(ADDR FIRST THEN DATA)

class seq_write_addr extends uvm_sequence #(trans);
  `uvm_object_utils(seq_write_addr)

  trans req;

  function new(string name="seq_write_addr");
    super.new(name);
  endfunction

  task body();
    repeat(100) begin
      req = trans::type_id::create("req");
      start_item(req);

      assert(req.randomize() with {
        is_write == 1'b1;

        AWADDR inside {
          [32'h0000_0000:32'h0000_0024],
          [32'h0000_003C:32'h0000_003C]
        };

        WSTRB == 4'b1111;
        aw_delay==0;
        w_delay==2;
 });

      finish_item(req);
    end
  endtask

endclass



// 3. WRITE DATA CHANNEL(DATA FIRST THEN ADDR)

class seq_write_data extends uvm_sequence #(trans);
  `uvm_object_utils(seq_write_data)

  trans req;

  function new(string name="seq_write_data");
    super.new(name);
  endfunction

  task body();
    repeat(100) begin
      req = trans::type_id::create("req");
      start_item(req);

      assert(req.randomize() with {
        is_write == 1'b1;

        AWADDR inside {
          [32'h0000_0000:32'h0000_0024],
          [32'h0000_003C:32'h0000_003C]
        };

        WSTRB == 4'b1111;
        w_delay==0;
        aw_delay==2;
      });

      finish_item(req);
    end
  endtask

endclass



// 4. FULL BYTE WRITE

class seq_full_byte_write extends uvm_sequence #(trans);
  `uvm_object_utils(seq_full_byte_write)

  trans req;

  function new(string name="seq_full_byte_write");
    super.new(name);
  endfunction

  task body();
    repeat(100) begin
      req = trans::type_id::create("req");
      start_item(req);

      assert(req.randomize() with {
        is_write == 1'b1;

        AWADDR inside {
          [32'h0000_0000:32'h0000_0024],
          [32'h0000_003C:32'h0000_003C]
        };

        WSTRB == 4'b1111;
      });

      finish_item(req);
    end
  endtask

endclass



// 5. PARTIAL BYTE WRITE

class seq_strb_write extends uvm_sequence #(trans);
  `uvm_object_utils(seq_strb_write)

  trans req;

  function new(string name="seq_strb_write");
    super.new(name);
  endfunction

  task body();
    repeat(100) begin
      req = trans::type_id::create("req");
      start_item(req);

      assert(req.randomize() with {
        is_write == 1'b1;

        AWADDR inside {
          [32'h0000_0000:32'h0000_0024],
          [32'h0000_003C:32'h0000_003C]
        };

        WSTRB inside {[1:15]};

      });

      finish_item(req);
    end
  endtask

endclass



// 6. WRITE RESPONSE

class seq_write_resp extends uvm_sequence #(trans);
  `uvm_object_utils(seq_write_resp)

  trans req;

  function new(string name="seq_write_resp");
    super.new(name);
  endfunction

  task body();
    repeat(100) begin
      req = trans::type_id::create("req");
      start_item(req);

      assert(req.randomize() with {
        is_write == 1'b1;

        AWADDR inside {
          [32'h0000_0000:32'h0000_0024],
          [32'h0000_003C:32'h0000_003C]
        };

        WSTRB == 4'b1111;
      });

      finish_item(req);
    end
  endtask

endclass



// 7. READ ADDRESS CHANNEL

class seq_read_addr extends uvm_sequence #(trans);
  `uvm_object_utils(seq_read_addr)

  trans req;

  function new(string name="seq_read_addr");
    super.new(name);
  endfunction

  task body();
    repeat(100) begin
      req = trans::type_id::create("req");
      start_item(req);

      assert(req.randomize() with {
        is_write == 1'b0;

        ARADDR inside {
          [32'h0000_0000:32'h0000_003C]
        };

        ARADDR[1:0] == 2'b00;
      });

      finish_item(req);
    end
  endtask

endclass



// 8. READ

class seq_read extends uvm_sequence #(trans);
  `uvm_object_utils(seq_read)

  trans req;

  function new(string name="seq_read");
    super.new(name);
  endfunction

  task body();
    repeat(100) begin
      req = trans::type_id::create("req");
      start_item(req);

      assert(req.randomize() with {
        is_write == 1'b0;

        ARADDR inside {
          [32'h0000_0000:32'h0000_0024],
          [32'h0000_0028:32'h0000_0038],
          [32'h0000_003C:32'h0000_003C]
        };

        ARADDR[1:0] == 2'b00;
      });

      finish_item(req);
    end
  endtask

endclass



// 9. WRITE THEN READ

class seq_write_read extends uvm_sequence #(trans);
  `uvm_object_utils(seq_write_read)

  trans req;

  function new(string name="seq_write_read");
    super.new(name);
  endfunction

  task body();

    for(int addr = 32'h0000_0000;
            addr <= 32'h0000_0024;
        addr += 4) begin
      repeat(100) begin

      req = trans::type_id::create("req");
      start_item(req);

      assert(req.randomize() with {
        is_write == 1'b1;

        AWADDR == addr;
        WDATA == 32'hA5A5A5A5;
        WSTRB == 4'b1111;

      });

      finish_item(req);
      end

      repeat(100)begin
      req = trans::type_id::create("req");
      start_item(req);

      assert(req.randomize() with {
        is_write == 1'b0;

        ARADDR == addr;
      });

      finish_item(req);
      end
    end

    repeat(100) begin
    req = trans::type_id::create("req");
    start_item(req);

    assert(req.randomize() with {
      is_write == 1'b1;

      AWADDR == 32'h0000_003C;
      WDATA == 32'h5A5A5A5A;
      WSTRB == 4'b1111;

    });

    finish_item(req);
    end

    repeat(100) begin

    req = trans::type_id::create("req");
    start_item(req);

    assert(req.randomize() with {
      is_write == 1'b0;

      ARADDR == 32'h0000_003C;
    });

    finish_item(req);
    end

  endtask

endclass



// 10. WRITE TO READ-ONLY
// RO = 0x28, 0x2C, 0x30

class seq_slverr_write extends uvm_sequence #(trans);
  `uvm_object_utils(seq_slverr_write)

  trans req;

  function new(string name="seq_slverr_write");
    super.new(name);
  endfunction

  task body();
    repeat(100) begin
      req = trans::type_id::create("req");
      start_item(req);

      assert(req.randomize() with {
        is_write == 1'b1;

        AWADDR inside {
          32'h0000_0028,
          32'h0000_002C,
          32'h0000_0030
        };

        WDATA == 32'hFFFFFFFF;
        WSTRB == 4'b1111;

      });

      finish_item(req);
    end
  endtask

endclass



// 11. READ FROM WRITE-ONLY
// WO = 0x34, 0x38

class seq_slverr_read extends uvm_sequence #(trans);
  `uvm_object_utils(seq_slverr_read)

  trans req;

  function new(string name="seq_slverr_read");
    super.new(name);
  endfunction

  task body();
    repeat(100) begin
      req = trans::type_id::create("req");
      start_item(req);

      assert(req.randomize() with {
        is_write == 1'b0;

        ARADDR inside {
          32'h0000_0034,
          32'h0000_0038
        };

      });

      finish_item(req);
    end
  endtask

endclass


// 12. INVALID WRITE - DECERR
// ADDR > 0x3F

class seq_decerr_write extends uvm_sequence #(trans);
  `uvm_object_utils(seq_decerr_write)

  trans req;

  function new(string name="seq_decerr_write");
    super.new(name);
  endfunction

  task body();

    for(int addr = 32'h0000_0040;
            addr <= 32'h0000_007C;
            addr += 4) begin

      repeat(100) begin
      req = trans::type_id::create("req");

      req.c_addr.constraint_mode(0);

      start_item(req);

      assert(req.randomize() with {
        is_write == 1'b1;

        AWADDR == addr;

        WDATA == 32'hDEADBEEF;
        WSTRB == 4'b1111;
      });

      finish_item(req);

      req.c_addr.constraint_mode(1);
end

    end

  endtask

endclass



// 13. INVALID READ - DECERR
// ADDR > 0x3F

class seq_decerr_read extends uvm_sequence #(trans);
  `uvm_object_utils(seq_decerr_read)

  trans req;

  function new(string name="seq_decerr_read");
    super.new(name);
  endfunction

  task body();

    for(int addr = 32'h0000_0040;
            addr <= 32'h0000_007C;
            addr += 4) begin

      repeat(100) begin
      req = trans::type_id::create("req");

      req.c_addr.constraint_mode(0);

      start_item(req);

      assert(req.randomize() with {
        is_write == 1'b0;

        ARADDR == addr;

      });

      finish_item(req);

      req.c_addr.constraint_mode(1);
    end
    end

  endtask

endclass



// 14. SIMULTANEOUS READ WRITE

class seq_simul extends uvm_sequence #(trans);
  `uvm_object_utils(seq_simul)

  trans req;

  function new(string name="seq_simul");
    super.new(name);
  endfunction

  task body();

    repeat(100) begin

      req = trans::type_id::create("req");
      start_item(req);

      assert(req.randomize() with {
        is_write == 1'b1;

        AWADDR inside {
          [32'h0000_0000:32'h0000_0024],
          [32'h0000_003C:32'h0000_003C]
        };

        ARADDR inside {
          [32'h0000_0000:32'h0000_0024],
          [32'h0000_003C:32'h0000_003C]
        };

        WSTRB == 4'b1111;

      });

      finish_item(req);

    end
  endtask
endclass



// 15. UNALIGNED WRITE

class seq_unaligned_write extends uvm_sequence #(trans);
  `uvm_object_utils(seq_unaligned_write)

  trans req;

  function new(string name="seq_unaligned_write");
    super.new(name);
  endfunction

  task body();

    for(int addr = 32'h0000_0001;
            addr <= 32'h0000_003F;
            addr++) begin

      if(addr[1:0] != 2'b00) begin

        repeat(100)begin
        req = trans::type_id::create("req");

        req.c_addr.constraint_mode(0);

        start_item(req);

        assert(req.randomize() with {
          is_write == 1'b1;

          AWADDR == addr;

          WDATA == 32'hAAAAAAAA;
          WSTRB == 4'b1111;

        });

        finish_item(req);

        req.c_addr.constraint_mode(1);
      end
      end

    end

  endtask

endclass



// 16. UNALIGNED READ

class seq_unaligned_read extends uvm_sequence #(trans);
  `uvm_object_utils(seq_unaligned_read)

  trans req;

  function new(string name="seq_unaligned_read");
    super.new(name);
  endfunction

  task body();

    for(int addr = 32'h0000_0001;
            addr <= 32'h0000_003F;
            addr++) begin

      if(addr[1:0] != 2'b00) begin

        repeat(100) begin
        req = trans::type_id::create("req");

        req.c_addr.constraint_mode(0);

        start_item(req);

        assert(req.randomize() with {
          is_write == 1'b0;

          ARADDR == addr;

        });

        finish_item(req);

        req.c_addr.constraint_mode(1);
        end
      end

    end

  endtask

endclass



// 17. BOUNDARY WRITE
// 0x00 AND 0x3C

class seq_boundary_write extends uvm_sequence #(trans);
  `uvm_object_utils(seq_boundary_write)

  trans req;

  function new(string name="seq_boundary_write");
    super.new(name);
  endfunction

  task body();

    repeat(100)begin
    req = trans::type_id::create("req");
    start_item(req);

    assert(req.randomize() with {
      is_write == 1'b1;

      AWADDR == 32'h0000_0000;
      WDATA == 32'h11111111;
      WSTRB == 4'b1111;

    });

    finish_item(req);
    end
    repeat(100) begin


    req = trans::type_id::create("req");
    start_item(req);

    assert(req.randomize() with {
      is_write == 1'b1;

      AWADDR == 32'h0000_003C;
      WDATA == 32'hCCCCCCCC;
      WSTRB == 4'b1111;

    });

    finish_item(req);
end
  endtask

endclass



// 18. BOUNDARY READ
// 0x00 AND 0x3C

class seq_boundary_read extends uvm_sequence #(trans);
  `uvm_object_utils(seq_boundary_read)

  trans req;

  function new(string name="seq_boundary_read");
    super.new(name);
  endfunction

  task body();
repeat(100)begin
    req = trans::type_id::create("req");
    start_item(req);

    assert(req.randomize() with {
      is_write == 1'b0;

      ARADDR == 32'h0000_0000;
    });

    finish_item(req);
end
repeat(100) begin
    req = trans::type_id::create("req");
    start_item(req);

    assert(req.randomize() with {
      is_write == 1'b0;


      ARADDR == 32'h0000_003C;
    });

    finish_item(req);
end
  endtask

endclass



// 19. IDLE

class seq_idle extends uvm_sequence #(trans);
  `uvm_object_utils(seq_idle)

  trans req;

  function new(string name="seq_idle");
    super.new(name);
  endfunction

  task body();

    repeat(100) begin
      req = trans::type_id::create("req");

      start_item(req);

      assert(req.randomize() with {
        is_write == 1'b0;
      });

      finish_item(req);
    end

  endtask

endclass

