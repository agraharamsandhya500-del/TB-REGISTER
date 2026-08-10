module register_file(
    input clk,
    input reset,
    input we,
    input [2:0] wr_addr,
    input [2:0] rd_addr1,
    input [2:0] rd_addr2,
    input [7:0] wr_data,
    output [7:0] rd_data1,
    output [7:0] rd_data2
);

reg [7:0] regfile [7:0];
integer i;

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        for(i=0;i<8;i=i+1)
            regfile[i] <= 8'b00000000;
    end
    else if(we)
    begin
        regfile[wr_addr] <= wr_data;
    end
end

assign rd_data1 = regfile[rd_addr1];
assign rd_data2 = regfile[rd_addr2];

endmodule