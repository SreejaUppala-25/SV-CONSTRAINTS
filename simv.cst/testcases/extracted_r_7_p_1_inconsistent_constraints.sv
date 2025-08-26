class c_7_1;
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

program p_7_1;
    c_7_1 obj;
    string randState;

    initial
        begin
            obj = new;
            randState = "x00zx1zzx1x1zx0x0xx1x0z0z1110x1zxxxzxxxxxzxzxxzxxzzzzzxxzxzxzxxx";
            obj.set_randstate(randState);
            obj.randomize();
        end
endprogram
