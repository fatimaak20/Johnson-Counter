
`timescale 1ns/1ps

module johnson_counter_tb;

reg clk;
reg rst;
wire [3:0] q;

johnson_counter dut(
    .clk(clk),
    .rst(rst),
    .q(q)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("johnson_counter.vcd");
    $dumpvars(0, johnson_counter_tb);

    clk = 0;
    rst = 1;

    $monitor("Time=%0dns rst=%b q=%b", $time, rst, q);

    #10 rst = 0;

    #120 $finish;
end

endmodule