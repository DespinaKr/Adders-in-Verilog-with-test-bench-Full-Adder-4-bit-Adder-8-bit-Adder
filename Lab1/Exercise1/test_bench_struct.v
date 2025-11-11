module test_bench_struct;
  reg [2:0] in;
  wire S, Cout;
  full_adder_struct fa0(S, Cout, in[2], in[1], in[0]);

  initial
    in = 3'b000;

  always
    #10 in = in + 1; 

endmodule
