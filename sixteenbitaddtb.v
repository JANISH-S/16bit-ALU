module  sixteenbitaddtb;
wire [15:0] sum;
wire c;
reg [15:0] a,b;
reg cin;
sixteenbitadd a1(sum,c,a,b,cin);

initial begin
$monitor("s=%h,c=%b,a=%h,b=%h,cin=%b",sum,c,a,b,cin);
a=16'b0000_0000_0000_0001; b = 16'hFFFF; cin = 0;
#10 a=16'b0000_0000_0000_0101;b=16'b0000_0000_0000_0101;
#10 a=16'b0000_0000_0000_0001;b=16'b0000_0000_0000_0001;
#10 a=16'b0000_0000_0000_0101;b=16'b0000_0000_0000_1001;
#10 a=16'b0000_0000_0000_0111;b=16'b0000_0000_0000_0111;
#10 $finish;
end

initial begin
  $dumpfile("wave.vcd");   // output waveform file
  $dumpvars(0, sixteenbitaddtb); // dump all signals in testbench
end
endmodule