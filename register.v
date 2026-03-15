module register_file(
    input clk,
    input write_enable,
    input [2:0] write_reg,
    input [2:0] read_reg1,
    input [2:0] read_reg2,
    input [15:0] data_in,
    output [15:0] data_out1,
    output [15:0] data_out2
);

    reg [15:0] registers [0:7]; 
    integer i;

    initial begin
        for (i = 0; i < 8; i = i + 1)
            registers[i] = 16'd0;
    end 

    assign data_out1 = registers[read_reg1];  
    assign data_out2 = registers[read_reg2];  

    always @(posedge clk) begin
        if (write_enable) begin
            registers[write_reg] <= data_in;
        end
    end

endmodule