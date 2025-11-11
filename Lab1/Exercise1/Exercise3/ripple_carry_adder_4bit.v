module ripple_carry_adder_4bit(
  output [3:0] S,   // 4-bit sum
  output Cout,      // τελικός carry
  input  [3:0] A,   // 4-bit είσοδοι
  input  [3:0] B,
  input  Cin
);

  wire c1, c2, c3;  // ενδιάμεσοι carries

  // FA0 (LSB)
  full_adder_struct fa0 (
    .S(S[0]),
    .Cout(c1),
    .A(A[0]),
    .B(B[0]),
    .Cin(Cin)      
  );

  // FA1
  full_adder_struct fa1 (
    .S(S[1]),
    .Cout(c2),
    .A(A[1]),
    .B(B[1]),
    .Cin(c1)
  );

  // FA2
  full_adder_struct fa2 (
    .S(S[2]),
    .Cout(c3),
    .A(A[2]),
    .B(B[2]),
    .Cin(c2)
  );

  // FA3 (MSB)
  full_adder_struct fa3 (
    .S(S[3]),
    .Cout(Cout),
    .A(A[3]),
    .B(B[3]),
    .Cin(c3)
  );

endmodule
