module left_shift_register (
    input wire clk,
    input wire rst_n,
    input wire load_i,
    input wire tick_i,
    input wire [39:0] letter_morse_code_i,
    input wire [15:0] space_morse_code_i,
    input wire sel_i,
    output wire [1:0] dot_space_finish_o,
    output wire have_space_after_letter_o
);
reg [39:0] letter_morse_code_reg;
reg [15:0] space_morse_code_reg;
always @(posedge clk or negedge rst_n) begin
    if(!rst_n)begin
        letter_morse_code_reg<=40'b0;
        space_morse_code_reg<=16'b0;
    end else if(load_i)begin
        letter_morse_code_reg<=letter_morse_code_i;
        space_morse_code_reg<=space_morse_code_i;
    end
    else if(tick_i) begin
        if(letter_morse_code_reg!=40'b0&& !sel_i)begin
            letter_morse_code_reg<=letter_morse_code_reg<<2;
            space_morse_code_reg<=space_morse_code_reg;
        end else if(space_morse_code_reg!=16'b0)begin
            space_morse_code_reg<=space_morse_code_reg<<2;
            letter_morse_code_reg<=letter_morse_code_reg;
        end
    end
end
assign dot_space_finish_o=(sel_i)? space_morse_code_reg[15:14]:letter_morse_code_reg[39:38];
assign have_space_after_letter_o=space_morse_code_reg[15:14]==2'b00;
endmodule