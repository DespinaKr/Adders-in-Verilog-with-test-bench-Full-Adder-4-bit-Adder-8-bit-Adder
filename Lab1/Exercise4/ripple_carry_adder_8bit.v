module ripple_carry_adder_8bit(
  output [7:0] S, output Cout,
  input  [7:0] A, input [7:0] B, input Cin
);
  wire c4;
  ripple_carry_adder_4bit ga0 (.S(S[3:0]), .Cout(c4),   .A(A[3:0]), .B(B[3:0]), .Cin(Cin));
  ripple_carry_adder_4bit ga1 (.S(S[7:4]), .Cout(Cout), .A(A[7:4]), .B(B[7:4]), .Cin(c4));
endmodule
