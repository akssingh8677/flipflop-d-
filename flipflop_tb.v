//test_bench of dflipflop

module tb_d_ff;
    reg clk, rst_n, d;
    wire q;

    d_ff uut (clk, rst_n, d, q);

    // Generate clock
    always #5 clk = ~clk;

    initial begin
        clk = 0; rst_n = 0; d = 0;
        #10;
        rst_n = 1;
        #10;
        d = 1;
        #10;
        d = 0;
        #10;
        d = 1;
        #10;
        $finish;
    end

    initial begin
        $monitor("Time=%0t, clk=%b, rst_n=%b, d=%b, q=%b", $time, clk, rst_n, d, q);
    end
endmodule
