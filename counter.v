module half_second_counter (
    input wire clk,
    input wire rst_n,
    input wire enable_i,
    output wire half_sec_o//tin hieu khi du 50 xung clock da duoc dem
);
  parameter P_COUNT_MAX = 24_999_999;// xung  clk co tan so 50MHz, nen de co duoc 0.5s thi can dem duoc 25,000,000 xung clock
  parameter P_COUNT_WIDTH = 25;//để lưu tối đa 25,000,000 xung clock
  reg [P_COUNT_WIDTH-1:0] count_reg;
  assign half_sec_o = (count_reg == P_COUNT_MAX);
  always @(posedge clk or negedge rst_n) begin 
    if(!rst_n)begin
        count_reg <= {P_COUNT_WIDTH{1'b0}};
    end else if(enable_i)begin
        if(count_reg == P_COUNT_MAX)begin
            count_reg <= {P_COUNT_WIDTH{1'b0}};
        end else begin
            count_reg <= count_reg + 1'b1;
        end
    end
    end
endmodule