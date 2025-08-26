
class bit_flipper;
  rand bit [31:0] rand_val;
       bit [31:0] prev_val;

  constraint c_12bits_high {
   soft $countones(rand_val) == 12;
  }

  constraint c_only_4_bits_flip {
   soft $countones(rand_val ^ prev_val) == 4;
  }

  function void post_randomize();
    prev_val = rand_val;  // store current value as previous for next time
  endfunction
endclass


module test;
  bit_flipper obj = new();

  initial begin
    obj.prev_val = 32'h00000FFF; // starting value (with 12 bits high)

    for (int i = 0; i < 10; i++) begin
      if (obj.randomize()) begin
        $display("Randomized value: %b", obj.rand_val);
      end else begin
        $display("Randomization failed at iteration %0d", i);
      end
    end
  end
endmodule

