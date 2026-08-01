module moore_decoder(
    input wire[5:0] letter_code_i,
    input wire letter_space_i,
    input wire word_space_i,
    output reg [39:0] letter_morse_code_o,//40 bit de luu 8 ky tu, moi ky tu duoc ma hoa bang 5 bit
    output reg [15:0] space_morse_code_o
);
always @(letter_code_i) begin
    case(letter_code_i)
      0 : letter_morse_code_o = 40'b1100111111010000000000000000000000000000; //A
      1 : letter_morse_code_o = 40'b1111110011001100110100000000000000000000; //B
      2 : letter_morse_code_o = 40'b1111110011001111110011010000000000000000; //C
      3 : letter_morse_code_o = 40'b1111110011001101000000000000000000000000; //D
      4 : letter_morse_code_o = 40'b1101000000000000000000000000000000000000; //E
      5 : letter_morse_code_o = 40'b1100110011111100110100000000000000000000; //F
      6 : letter_morse_code_o = 40'b1111110011111100110100000000000000000000; //G
      7 : letter_morse_code_o = 40'b1100110011001101000000000000000000000000; //H
      8 : letter_morse_code_o = 40'b1100110100000000000000000000000000000000; //I
      9 : letter_morse_code_o = 40'b1100111111001111110011111101000000000000; //J
      10: letter_morse_code_o = 40'b1111110011001111110100000000000000000000; //K
      11: letter_morse_code_o = 40'b1100111111001100110100000000000000000000; //L
      12: letter_morse_code_o = 40'b1111110011111101000000000000000000000000; //M
      13: letter_morse_code_o = 40'b1111110011010000000000000000000000000000; //N
      14: letter_morse_code_o = 40'b1111110011111100111111010000000000000000; //O
      15: letter_morse_code_o = 40'b1100111111001111110011010000000000000000; //P
      16: letter_morse_code_o = 40'b1111110011111100110011111101000000000000; //Q
      17: letter_morse_code_o = 40'b1100111111001101000000000000000000000000; //R
      18: letter_morse_code_o = 40'b1100110011010000000000000000000000000000; //S
      19: letter_morse_code_o = 40'b1111110100000000000000000000000000000000; //T
      20: letter_morse_code_o = 40'b1100110011111101000000000000000000000000; //U
      21: letter_morse_code_o = 40'b1100110011001111110100000000000000000000; //V
      22: letter_morse_code_o = 40'b1100111111001111110100000000000000000000; //W
      23: letter_morse_code_o = 40'b1111110011001100111111010000000000000000; //X
      24: letter_morse_code_o = 40'b1111110011001111110011111101000000000000; //Y
      25: letter_morse_code_o = 40'b1111110011111100110011010000000000000000; //Z
      26: letter_morse_code_o = 40'b1100111111001111110011111100111111010000; //1
      27: letter_morse_code_o = 40'b1100110011111100111111001111110100000000; //2
      28: letter_morse_code_o = 40'b1100110011001111110011111101000000000000; //3
      29: letter_morse_code_o = 40'b1100110011001100111111010000000000000000; //4
      30: letter_morse_code_o = 40'b1100110011001100110100000000000000000000; //5
      31: letter_morse_code_o = 40'b1111110011001100110011010000000000000000; //6
      32: letter_morse_code_o = 40'b1111110011111100110011001101000000000000; //7
      33: letter_morse_code_o = 40'b1111110011111100111111001100110100000000; //8
      34: letter_morse_code_o = 40'b1111110011111100111111001111110011010000; //9
      default : letter_morse_code_o = 40'b1111110011111100111111001111110011111101; //0
    endcase 
  end
always @(letter_space_i or word_space_i ) begin
    if(letter_space_i)begin
        space_morse_code_o = 16'b0000000100000000; //khoang trang giua cac ky tu
    end else if(word_space_i)begin
        space_morse_code_o = 16'b0000000000000001; //khoang trang giua cac tu
    end else begin
        space_morse_code_o = 16'b0100000000000000; //khong co khoang trang
    end
end
endmodule