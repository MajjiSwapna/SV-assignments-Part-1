`include "svdesign.sv"
module tb_svone ();
  parameter SIZE = 3;
  logic [SIZE-1:0] in1;
  logic [SIZE-1:0] out1;
  logic clk;
  svdesign #(SIZE) uut (
      in1,
      clk,
      out1
  );
  always #2 clk = ~clk;
  initial begin
    clk = 0;
    in1 = 3'b0;
    @(posedge clk);
    repeat (2) @(posedge clk);
    in1 = 3'd5;
    repeat (2) @(posedge clk);
    in1 = 3'd4;
    @(posedge clk);
    in1 = 3'b0;
    @(posedge clk);
    $finish;
  end
endmodule





