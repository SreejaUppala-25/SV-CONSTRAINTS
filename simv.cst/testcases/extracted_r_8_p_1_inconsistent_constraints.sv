class c_8_1;
    bit[31:0] prev_val = 32'h0;
    rand bit[31:0] rand_val; // rand_mode = ON 

    constraint c_12bits_high_this    // (constraint_mode = ON) (count_12bits.sv:6)
    {
       (($countones(rand_val)) == 12);
    }
    constraint c_only_4_bits_flip_this    // (constraint_mode = ON) (count_12bits.sv:10)
    {
       (($countones((rand_val ^ prev_val))) == 4);
    }
endclass

program p_8_1;
    c_8_1 obj;
    string randState;

    initial
        begin
            obj = new;
            randState = "0x01x11zx0xxx0x1xx0z0xx0z1x1x010xxxxzzzxxxzxxxxzxxxxxzxzxxzxxzzz";
            obj.set_randstate(randState);
            obj.randomize();
        end
endprogram
