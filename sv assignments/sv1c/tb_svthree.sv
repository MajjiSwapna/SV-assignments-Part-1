`include "svdesign3.sv"
module tb_svthree ();
  parameter SIZE = 1;
  logic clk;
  logic [SIZE-1:0] in1;
  logic [SIZE-1:0] out1;
  svdesign3 #(SIZE) uut (
      in1,
      clk,
      out1
  );
  always #2 clk = ~clk;
  initial begin
    clk = 0;
    in1 = 0;
    @(posedge clk);
    in1 = 1;
    repeat (2) @(posedge clk);
    in1 = 0;
    repeat (4) @(posedge clk);
    in1 = 1;
    repeat (4) @(posedge clk);
    $finish;
  end
endmodule
