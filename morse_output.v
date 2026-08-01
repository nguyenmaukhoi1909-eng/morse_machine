module morse_output(
    input wire [1:0] current_state_i,
    output wire morse_o,
    output wire busy_o
);
   localparam IDLE=2'b00;
   localparam LETTER_ON=2'b01;
   assign morse_o=(current_state_i==LETTER_ON)?1'b1:1'b0;
   assign busy_o=(current_state_i!=IDLE)?1'b1:1'b0;
endmodule

