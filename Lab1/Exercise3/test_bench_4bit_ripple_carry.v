module test_bench_4bit_tripple_carry;
    reg[3:0] A,B;
	wire [4:0] res;
	wire Cin = 1'b0;
	
	ripple_carry_adder_4bit UUT (
    .S(res[3:0]),
    .Cout(res[4]),
    .A (A),
    .B (B),
	.Cin(Cin)
  );
	
	initial
	begin
	   A = 4'd0;
       B = 4'd0;
	end
	
	always #10 B=B+1'b1;
	always #160 A=A+1'b1;

endmodule