// tao buzzer bip voi tan so 1kHz tương ưng T =1000000
// tan so so xung clock la 50MHz, T=20 ns
// nen can 1 bo dem den 25,000 xung clock de tao ra tan so 1kHz
module buzzer_control (
    input wire clk,    // Xung clock chính từ Kit FPGA (50MHz)
    input wire rst_n,        
    input wire morse_o,      // Tín hiệu Morse từ mạch của bạn (1 = phát, 0 = tắt)
    output reg buzzer_out    // Chân nối ra Còi/Loa

);
  reg[14:0] clk_cnt;      // Bộ đếm từ 0 đến 25000
  always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        clk_cnt <= 15'b0;
        buzzer_out <= 1'b0; // Tắt còi khi reset
    end else if(morse_o) begin
        if(clk_cnt==15'd24_999) begin 
            clk_cnt <= 15'b0;
            buzzer_out <= ~buzzer_out; // Đảo trạng thái còi
        end else begin
            clk_cnt <= clk_cnt + 1'b1; // Tăng bộ đếm
        end
    end
    else begin 
        // THÊM NHÁNH NÀY: Khi không phát Morse, chốt múc 0
        clk_cnt <= 15'b0;
        buzzer_out <= 1'b0; 
    end
   end 
endmodule