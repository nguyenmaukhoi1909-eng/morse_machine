`timescale 1ns/1ps

module tb;
    reg clk;
    reg rst_n;
    reg [5:0] letter_code_i;
    reg letter_space_i;
    reg word_space_i;
    reg start_i;
    wire morse_o;
    wire busy_o;

    // Instance khối generator của bạn
    generator u_generator(
        .clk(clk),
        .rst_n(rst_n),
        .letter_code_i(letter_code_i),
        .letter_space_i(letter_space_i),
        .word_space_i(word_space_i),
        .start_i(start_i),
        .morse_o(morse_o),
        .busy_o(busy_o)
    );

    // Tạo xung clock: Đảo mỗi 500ns -> Chu kỳ T = 1000ns (1 us) -> F = 1 MHz
    always #500 clk = ~clk;

    // Định nghĩa Task để gửi ký tự (Đã chuẩn hóa chuẩn Verilog-2001)
    task send_char(
        input [5:0] char_code,
        input       letter_space,
        input       word_space
    );
    begin
        // 1. Chờ cho đến khi Module rảnh (busy_o == 0)
        wait(busy_o == 1'b0);
        
        // 2. Đồng bộ dữ liệu theo cạnh xuống của clock để an toàn cho mạch nạp
        @(negedge clk);
        letter_code_i  = char_code;
        letter_space_i = letter_space;
        word_space_i   = word_space;
        start_i        = 1'b1;       // Bật tín hiệu start

        @(negedge clk);
        start_i        = 1'b0;       // Tắt tín hiệu start sau 1 chu kỳ

        // 3. Chờ một chút để mạch kịp kéo busy_o lên 1 trước khi check lệnh wait tiếp theo
        @(posedge clk); 
        
        // 4. Chờ cho đến khi module xử lý xong hoàn toàn ký tự này
        wait(busy_o == 1'b0);
        @(negedge clk); // Đợi thêm một chút để dữ liệu ổn định hẳn
    end
    endtask

    initial begin 
        // Khởi tạo giá trị ban đầu cho các reg
        clk           = 0;
        rst_n         = 0;
        letter_code_i = 6'b000000;
        letter_space_i= 1'b0;
        word_space_i  = 1'b0;
        start_i       = 1'b0;

        // In giám sát giá trị ra màn hình Console
        $monitor("Time=%0t ns | rst_n=%b | code=%d | start=%b | morse_o=%b | busy_o=%b", 
                 $time, rst_n, letter_code_i, start_i, morse_o, busy_o);

        #2500;          // Reset trong 2500 ns (2.5 us)
        rst_n = 1;      // Nhả nút reset
        #5000;          // Chờ thêm 5 us ổn định hệ thống

        // --- BẮT ĐẦU TRUYỀN CHỮ: K H O I   N G U Y E N ---
        
        // Chữ KHOI
        send_char(6'd10, 1'b1, 1'b0); // K + letter space
        send_char(6'd7,  1'b1, 1'b0); // H + letter space
        send_char(6'd14, 1'b1, 1'b0); // O + letter space
        send_char(6'd8,  1'b0, 1'b1); // I + word space (Khoảng cách giữa 2 từ)

        // Chữ NGUYEN
        send_char(6'd13, 1'b1, 1'b0); // N + letter space
        send_char(6'd6,  1'b1, 1'b0); // G + letter space
        send_char(6'd20, 1'b1, 1'b0); // U + letter space
        send_char(6'd24, 1'b1, 1'b0); // Y + letter space
        send_char(6'd4,  1'b1, 1'b0); // E + letter space
        send_char(6'd13, 1'b0, 1'b0); // N + no space

        // Đợi module xử lý xong xung cuối cùng
        wait(busy_o == 1'b0);
        #10000; // Chờ thêm 10 us trước khi kết thúc để xem rõ dạng sóng cuối
        
        $display("Mo phong hoan tat successfully!");
        $finish;
    end

    // Xuất file VCD để mở bằng GTKWave hoặc xem Waveform trên EDA Playground
    initial begin
        $dumpfile("generator.vcd");
        $dumpvars(0, tb);
    end

endmodule