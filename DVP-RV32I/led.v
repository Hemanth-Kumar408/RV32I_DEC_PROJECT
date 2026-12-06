module led_display(
    input clk, rst,
    input resulta,              // 0 -> FAIL, 1 -> PASS
    output reg [3:0] an,
    output reg [6:0] seg
);
    reg [17:0] refresh;
    reg [1:0]  count;
    reg [6:0]  o, tw, th, f;

    always @(posedge clk or posedge rst) begin
        if (rst == 1) begin
            refresh <= 18'd0;
            count   <= 2'b00;
        end
        else if (refresh[17] == 1) begin
            refresh <= 18'd0;
            if (count == 3) count <= 2'b00;
            else count <= count + 1;
        end
        else
            refresh <= refresh + 1;
    end

    always @(*) begin
        if (resulta == 0) begin
            o  = 7'b0111001; // l
            tw = 7'b1100111; // i
            th = 7'b0000100; // a
            f  = 7'b0011100; // f
        end
        else begin
            o  = 7'b0010010; // s
            tw = 7'b0010010; // s
            th = 7'b0000100;// a
            f  = 7'b0001100; // p
        end
    end

    always @(*) begin
        case (count)
            2'b00: begin
                an = 4'b1110; seg = o;
            end
            2'b01: begin
                an = 4'b1101; seg = tw;
            end
            2'b10: begin
                an = 4'b1011; seg = th;
            end
            2'b11: begin
                an = 4'b0111; seg = f;
            end
            default: begin
                an = 4'b1111; seg = 7'b1111111;
            end
        endcase
    end
endmodule