`timescale 1ns/1ps

module tb_register_file;

reg clk;
reg reset;
reg we;

reg [2:0] wr_addr;
reg [2:0] rd_addr1;
reg [2:0] rd_addr2;

reg [7:0] wr_data;

wire [7:0] rd_data1;
wire [7:0] rd_data2;

register_file uut(
    .clk(clk),
    .reset(reset),
    .we(we),
    .wr_addr(wr_addr),
    .rd_addr1(rd_addr1),
    .rd_addr2(rd_addr2),
    .wr_data(wr_data),
    .rd_data1(rd_data1),
    .rd_data2(rd_data2)
);

always #5 clk = ~clk;

initial
begin

$dumpfile("register_file.vcd");
$dumpvars(0,tb_register_file);

clk = 0;
reset = 1;
we = 0;

#10 reset = 0;

// Write 25 into Register 1
we = 1;
wr_addr = 3'b001;
wr_data = 8'd25;
#10;

// Write 100 into Register 3
wr_addr = 3'b011;
wr_data = 8'd100;
#10;

// Disable writing
we = 0;

// Read Registers
rd_addr1 = 3'b001;
rd_addr2 = 3'b011;
#10;

// Read another register
rd_addr1 = 3'b000;
rd_addr2 = 3'b001;
#10;

$finish;

end

initial
$monitor("Time=%0t WE=%b WR=%d DATA=%d RD1=%d OUT1=%d RD2=%d OUT2=%d",
$time,we,wr_addr,wr_data,rd_addr1,rd_data1,rd_addr2,rd_data2);

endmodule