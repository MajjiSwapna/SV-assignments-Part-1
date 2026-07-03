`include "three_ones.sv"
module tb_threeones ();
  parameter NO_ONES = 0, ONE_ONE = 1, TWO_ONES = 2, AT_LEAST_THREE_ONES = 3;
  logic signal, clock, output_enable;
  logic detect;
  three_ones #(NO_ONES, ONE_ONE, TWO_ONES, AT_LEAST_THREE_ONES) uut (
      signal,
      clock,
      output_enable,
      detect
  );
  always #2 clock = ~clock;
  initial begin
    clock = 0;
    signal = 0;
    output_enable = 0;
    @(posedge clock);
    clock = 1;
    signal = 1;
    output_enable = 1;
    repeat (4) @(posedge clock);
    signal = 0;
    @(posedge clock);
    $finish;
  end
endmodule


