
`timescale 1ns / 1ps

module sram_controller_tb;

    reg clk;
    reg rst;
    reg we;
    reg re;
    reg [9:0] addr;
    reg [31:0] din;

    wire [31:0] dout;
    wire ready;

    // SRAM controller instance
    sram_controller uut (
        .clk(clk),
        .rst(rst),
        .we(we),
        .re(re),
        .addr(addr),
        .din(din),
        .dout(dout),
        .ready(ready)
    );

    // Clock generation: 100 MHz
    always #5 clk = ~clk;

    initial begin

        // Initialize
        clk = 0;
        rst = 1;
        we = 0;
        re = 0;
        addr = 0;
        din = 0;

        // Reset
        #12;
        rst = 0;

        // TEST 1: WRITE 100 AT ADDRESS 5
        @(negedge clk);
        addr = 5;
        din = 100;
        we = 1;

        @(posedge clk);
        #1;

        // Stop writing and start reading
        @(negedge clk);
        we = 0;
        re = 1;

        @(posedge clk);
        #1;

        // Check TEST 1
        $display("TEST 1: ADDRESS=%d DATA=%d",
                  addr, dout);

        if (dout === 32'd100)
            $display("TEST 1 PASSED");
        else
            $display("TEST 1 FAILED");

        // Stop reading
        @(negedge clk);
        re = 0;

        // TEST 2: WRITE 200 AT ADDRESS 10
        @(negedge clk);
        addr = 10;
        din = 200;
        we = 1;

        @(posedge clk);
        #1;

        // Stop writing and start reading
        @(negedge clk);
        we = 0;
        re = 1;

        @(posedge clk);
        #1;

        // Check TEST 2
        $display("TEST 2: ADDRESS=%d DATA=%d",
                  addr, dout);

        if (dout === 32'd200)
            $display("TEST 2 PASSED");
        else
            $display("TEST 2 FAILED");

        @(negedge clk);
        re = 0;

        #10;
        $finish;

    end

endmodule


