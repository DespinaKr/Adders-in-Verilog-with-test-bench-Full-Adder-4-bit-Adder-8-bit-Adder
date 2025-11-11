module test_bench_8bit_ripple_carry;
  reg  [7:0] A, B;
  reg        Cin;           
  wire [8:0] res;           // {Cout, S[7:0]}


  ripple_carry_adder_8bit UUT (
    .S   (res[7:0]),
    .Cout(res[8]),
    .A   (A),
    .B   (B),
    .Cin (Cin)
  );

  // ΜΟΝΟ επιλεγμένα vectors + «καγκελο 10» (#10) ανάμεσα
  initial begin
    // αρχικοποίηση
    A = 8'd0;  B = 8'd0;  Cin = 1'b0;  #10;

    // --- ακραίες & χαρακτηριστικές τιμές (Cin=0) ---
    A = 8'h00; B = 8'hFF; Cin = 1'b0;  #10;  // 0 + 255
    A = 8'hFF; B = 8'h01; Cin = 1'b0;  #10;  // 255 + 1 = 256 -> Cout=1
    A = 8'h80; B = 8'h80; Cin = 1'b0;  #10;  // 128 + 128 = 256 -> Cout=1
    //A = 8'h7F; B = 8'h01; Cin = 1'b0;  #10;  // 127 + 1 = 128
    A = 8'hAA; B = 8'h55; Cin = 1'b0;  #10;  // εναλλάξ bits
    A = 8'hFF; B = 8'hFF; Cin = 1'b0;  #10;  // 255 + 255 = 510 -> Cout=1
    A = 8'd189; B = 8'd11; Cin = 1'b0; #10;  // 189 + 11 = 200 -> Cout=1
    // --- 1-2 δοκιμές με Cin=1  ---
    A = 8'h00; B = 8'h00; Cin = 1'b1;  #10;  // μόνο carry-in
    A = 8'hFF; B = 8'h00; Cin = 1'b1;  #10;  // 255 + 1

    $finish;
  end
endmodule
