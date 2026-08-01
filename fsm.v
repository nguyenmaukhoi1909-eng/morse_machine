module fsm (
    input wire clk,
    input wire rst_n,
    input wire start_i,
    input wire tick_i,
    input wire [1:0] dot_space_finish_o,
    input wire have_space_after_letter_o,
    output wire load_i,
    output wire sel_i,
    output wire [1:0] current_state_o,
    output wire enable_i
);
parameter IDLE=2'b00,LETTER_ON=2'b01,LETTER_OFF=2'b10,SPACE_OFF=2'b11;
reg [1:0] current_state,current_state_next;
always @(posedge clk or negedge rst_n)begin
    if(!rst_n)begin
        current_state<=IDLE;
    end else if(tick_i || start_i)begin
        current_state<=current_state_next;
    end
end
always @(*) begin
    case(current_state)
        IDLE:begin
            if(start_i && dot_space_finish_o==2'b00) begin
                current_state_next=LETTER_ON;
            end else begin
                current_state_next=IDLE;
            end
        end
        LETTER_ON:begin
            if(dot_space_finish_o==2'b01 && have_space_after_letter_o)begin
                current_state_next=SPACE_OFF;// sau khi truyen xing 1 letter va tiep tuc truyen space
            end else if(dot_space_finish_o==2'b01 && !have_space_after_letter_o)begin
                current_state_next=IDLE;// sau khi truyen xing 1 letter va ko truyen space
            end else if(dot_space_finish_o==2'b00)begin
                current_state_next=LETTER_OFF;// truyen space giưa cac dot va dash trong cung 1 letter
            end else begin
                current_state_next=LETTER_ON;// van truyen xing 1 letter
            end
        end
        LETTER_OFF:begin
            if(dot_space_finish_o==2'b11)begin
                current_state_next=LETTER_ON;// sau khi truyen các space ,bây giờ truyền các dot và dash
            end else if(dot_space_finish_o==2'b01)begin
                current_state_next=IDLE;// ket thuc truyen 1 letter
            end else if(dot_space_finish_o==2'b00)begin
                current_state_next=LETTER_OFF;// truyen space giưa cac dot va dash trong cung 1 letter
            end else begin
                current_state_next=LETTER_OFF;// van truyen space giưa cac dot va dash trong cung 1 letter
            end
        end
        SPACE_OFF:begin
           if(dot_space_finish_o==2'b01)begin
               current_state_next=IDLE;// ket thuc truyen 1 space giữa các letter or word
           end
           else begin
                current_state_next=SPACE_OFF;// van truyen space giữa các letter or word    
           end
        end
        default:current_state_next=IDLE;
    endcase
end
assign load_i=(current_state==IDLE)?1'b1:1'b0;
assign sel_i=(current_state==LETTER_ON)?1'b0:1'b1;
assign current_state_o=current_state;
assign enable_i=(current_state!=IDLE) || start_i;
endmodule

