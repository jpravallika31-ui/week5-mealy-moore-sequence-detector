`timescale 1ns/1ps

module tb_week5;

    reg clk;
    reg rst_n;
    reg din;

    wire mealy_out;
    wire moore_out;

    integer i;

    reg [6:0] test_stream = 7'b1011011;

    mealy_detector MEALY (
        .clk(clk),
        .rst_n(rst_n),
        .din(din),
        .detected(mealy_out)
    );

    moore_detector MOORE (
        .clk(clk),
        .rst_n(rst_n),
        .din(din),
        .detected(moore_out)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst_n = 1;
        din = 0;

        $dumpfile("week5.vcd");
        $dumpvars(0, tb_week5);

        // Reset
        #2 rst_n = 0;
        #10 rst_n = 1;

        $display("Testing deterministic stream 1011011");

        for (i = 6; i >= 0; i = i - 1) begin
            @(negedge clk);
            din = test_stream[i];

            @(posedge clk);
            #1;

            $display("Input=%b Mealy=%b Moore=%b",
                     din, mealy_out, moore_out);
        end

        // Random input stream
        $display("Testing random input stream");

        for (i = 0; i < 20; i = i + 1) begin
            @(negedge clk);
            din = $random;

            @(posedge clk);
            #1;

            $display("Input=%b Mealy=%b Moore=%b",
                     din, mealy_out, moore_out);
        end

        $display("Simulation completed");

        #10;
        $finish;
    end

endmodule
