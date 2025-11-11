
module full_adder_struct(S,Cout,A,B,Cin);

  output S;
  output Cout;
  input  A;
  input  B;
  input  Cin;
  
  wire and_ab;   // A & B
  wire and_ac;   // A & Cin
  wire and_bc;   // B & Cin

  // Sum: S = (A xor B) xor Cin
  xor (S, A, B, Cin);

  // Carry terms (three ANDs)
  and (and_ab, A, B);
  and (and_ac, A, Cin);
  and (and_bc, B, Cin);

  // Cout = and_ab OR and_ac OR and_bc
  or  (Cout, and_ab, and_ac, and_bc);

endmodule
