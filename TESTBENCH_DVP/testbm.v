module tb;
    reg         clk = 1'b0;
    reg         rst = 1'b1;
    reg         enter = 1'b0;
    reg  [14:0] pin = 15'd0;
    wire [2:0]  y;
    wire [3:0]  an;
    wire [6:0]  led;

    topmodel tm (
        .clk(clk),
        .rst(rst),
        .enter(enter),
        .pin(pin),
        .y(y),
        .an(an),
        .led(led)
    );

    always #1 clk = ~clk;

    initial begin
        $dumpfile("tb.vcd");
        $dumpvars(0, tb);

        // 1. Release reset
        #400 rst = 1'b0;

        // 2. Wait for initial setup (PC = 0, 4, 8, 12)
        #1000;

        // 3. Enter correct PIN (32) and press enter on Attempt 1
        pin   = 15'b000000000100000; // Decimal 32
        #200;
        enter = 1'b1;

        // 4. Wait for CPU to verify PIN and display PASS
        #2000;
        $finish;
    end

endmodule