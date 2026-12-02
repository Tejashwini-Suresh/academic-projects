
`timescale 1ns/1ps

module sync_fifo_tb;

reg clk;
reg rst;
reg wr_en;
reg rd_en;
reg [7:0] data_in;
wire [7:0] data_out;
wire full;
wire empty;
integer error_count;

sync_fifo #(
    .DATA_WIDTH(8),
    .FIFO_DEPTH(4)
) uut (
    .clk(clk),
    .rst(rst),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
error_count = 0;
$dumpfile("fifo_wave.vcd");
$dumpvars(0, sync_fifo_tb);
    rst = 1;
    wr_en = 0;
    rd_en = 0;
    data_in = 0;

    #20;
    rst = 0;

    // Write data
    #10;
    wr_en = 1;
    data_in = 8'hA1;

    #10;
    data_in = 8'hB2;

    #10;
    data_in = 8'hC3;

    #10;
    data_in = 8'hD4;

    #10;
    wr_en = 0;
    // Check FIFO FULL condition
if (full !== 1'b1) begin
    $display("ERROR: FIFO should be FULL");
    error_count = error_count + 1;
end
else begin
    $display("PASS: FIFO FULL condition verified");
end
// Attempt to write when FIFO is FULL
$display("Starting FULL Write Protection Test");

wr_en = 1;
data_in = 8'hEE;

#10;
wr_en = 0;

if (full !== 1'b1) begin
    $display("ERROR: FIFO FULL protection failed");
    error_count = error_count + 1;
end
else begin
    $display("PASS: FULL write protection verified");
end

    // Read data and check output
#10;
rd_en = 1;

#10;
if (data_out !== 8'hA1) begin
    $display("ERROR: Expected A1, Got %h", data_out);
    error_count = error_count + 1;
end

#10;
if (data_out !== 8'hB2) begin
    $display("ERROR: Expected B2, Got %h", data_out);
    error_count = error_count + 1;
end

#10;
if (data_out !== 8'hC3) begin
    $display("ERROR: Expected C3, Got %h", data_out);
    error_count = error_count + 1;
end

#10;
if (data_out !== 8'hD4) begin
    $display("ERROR: Expected D4, Got %h", data_out);
    error_count = error_count + 1;
end

rd_en = 0;
// Check FIFO EMPTY condition
if (empty !== 1'b1) begin
    $display("ERROR: FIFO should be EMPTY");
    error_count = error_count + 1;
end
else begin
    $display("PASS: FIFO EMPTY condition verified");
end
// Pointer wrap-around test
$display("Starting Pointer Wrap-around Test");

#10;
wr_en = 1;
data_in = 8'hE1;

#10;
data_in = 8'hF2;

#10;
data_in = 8'hA3;

#10;
data_in = 8'hB4;

#10;
wr_en = 0;

// Check FULL after wrap-around writes
if (full !== 1'b1) begin
    $display("ERROR: FULL check failed after wrap-around writes");
    error_count = error_count + 1;
end

#10;
rd_en = 1;

#10;
if (data_out !== 8'hE1) begin
    $display("ERROR: Expected E1, Got %h", data_out);
    error_count = error_count + 1;
end

#10;
if (data_out !== 8'hF2) begin
    $display("ERROR: Expected F2, Got %h", data_out);
    error_count = error_count + 1;
end

#10;
if (data_out !== 8'hA3) begin
    $display("ERROR: Expected A3, Got %h", data_out);
    error_count = error_count + 1;
end

#10;
if (data_out !== 8'hB4) begin
    $display("ERROR: Expected B4, Got %h", data_out);
    error_count = error_count + 1;
end

rd_en = 0;

// Check EMPTY after wrap-around reads
if (empty !== 1'b1) begin
    $display("ERROR: EMPTY check failed after wrap-around reads");
    error_count = error_count + 1;
end
else begin
    $display("PASS: Pointer wrap-around test verified");
end
// Attempt to read when FIFO is EMPTY
$display("Starting EMPTY Read Protection Test");

rd_en = 1;
#10;

if (empty !== 1'b1) begin
    $display("ERROR: FIFO should remain EMPTY");
    error_count = error_count + 1;
end
else begin
    $display("PASS: EMPTY read protection verified");
end

rd_en = 0;
if (error_count == 0)
    $display("TEST PASSED: All FIFO data checks successful!");
else
    $display("TEST FAILED: %0d errors detected", error_count);

$display("FIFO Test Completed");
$finish;
end
// Monitor signals
initial begin
    $monitor("Time=%0t | rst=%b | wr_en=%b | rd_en=%b | data_in=%h | data_out=%h | full=%b | empty=%b",
             $time, rst, wr_en, rd_en, data_in, data_out, full, empty);
end

endmodule