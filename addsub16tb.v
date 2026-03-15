module addsub16tb;
wire [15:0]sum;
wire c;
reg [15:0] a,b;
reg cin;
reg mode;
addsub16 a1(sum,c,a,b,cin,mode);
initial begin
$monitor("s=%h,c=%b,a=%h,b=%h,cin=%b,mode=%b",sum,c,a,b,cin,mode);
a=16'b0000_0000_0000_0001; b = 16'hFFFF; cin = 0;mode=0;
#10 a=16'b0000_0000_0000_1001;b=16'b0000_0000_0000_0101;mode=1;
#10 a=16'b0000_0000_0000_0001;b=16'b0000_0000_0000_0001;mode=0;
#10 a=16'b0000_0000_0000_1111;b=16'b0000_0000_0000_1001;mode=1;
#10 a=16'b0000_0000_0000_0111;b=16'b0000_0000_0000_0111;mode=0;
#10 $finish;
end

initial begin
  $dumpfile("wave.vcd");   // output waveform file
  $dumpvars(0, addsub16tb); // dump all signals in testbench
end
endmodule
