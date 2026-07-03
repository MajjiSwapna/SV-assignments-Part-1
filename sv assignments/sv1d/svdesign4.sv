module svdesign4 #(
    parameter SIZE = 1
) (
    input [SIZE-1:0] in1,
    clk,
    output logic [SIZE-1:0] out1
);
  logic [SIZE-1:0] tmp;
  always @(clk)
    if (clk == 1) tmp <= in1;
    else out1 <= tmp;
endmodule
