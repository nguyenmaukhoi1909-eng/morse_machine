module generator(
    input wire clk,
    input wire rst_n,
    input wire [5:0] letter_code_i,
    input wire letter_space_i,
    input wire word_space_i,
    input wire start_i,
    output wire morse_o,
    output wire busy_o
);
parameter clk_freq = 100;

reg start_i_1d;
wire start;
wire load;
wire sel;
wire [1:0] current_state;
wire counter_en;
wire [39:0] letter_morse_code;
wire [15:0] space_morse_code;
wire [1:0] dot_space_finish;
wire have_space_after_letter;
wire half_sec;

// one-cycle delay of start_i
//  clk         __|``|__|``|__
//
//  start_i     _____|````````
//
//  start_i_1d  ________|`````
//
//  start       _____|``|_____
// do start_i chỉ đc tồn tại trong 1 chu kỳ 
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        start_i_1d <= 1'b0;
    end else begin
        start_i_1d <= start_i;
    end
end

assign start = start_i && !start_i_1d; // start=1 trong 1 chu ky khi start_i chuyen tu 0 sang 1
assign load = ~busy_o; // khi khong ban thi load=1 de nap du lieu moi

moore_decoder u_decoder (
    .letter_code_i(letter_code_i),
    .letter_space_i(letter_space_i),
    .word_space_i(word_space_i),
    .letter_morse_code_o(letter_morse_code),
    .space_morse_code_o(space_morse_code)
);

left_shift_register u_shift (
    .clk(clk),
    .rst_n(rst_n),
    .load_i(load),
    .tick_i(half_sec),
    .letter_morse_code_i(letter_morse_code),
    .space_morse_code_i(space_morse_code),
    .sel_i(sel),
    .dot_space_finish_o(dot_space_finish),
    .have_space_after_letter_o(have_space_after_letter)
);

fsm u_fsm (
    .clk(clk),
    .rst_n(rst_n),
    .start_i(start),
    .tick_i(half_sec),
    .dot_space_finish_o(dot_space_finish),
    .have_space_after_letter_o(have_space_after_letter),
    .sel_i(sel),
    .current_state_o(current_state),
    .enable_i(counter_en)
);

half_second_counter #(
    .P_COUNT_MAX(49),
    .P_COUNT_WIDTH(6)
) u_counter (
    .clk(clk),
    .rst_n(rst_n),
    .enable_i(counter_en),
    .half_sec_o(half_sec)
);

morse_output u_out (
    .current_state_i(current_state),
    .morse_o(morse_o),
    .busy_o(busy_o)
);
buzzer_control u_buzzer (
    .clk(clk),
    .rst_n(rst_n),
    .morse_o(morse_o),
    .buzzer_out()
);
endmodule