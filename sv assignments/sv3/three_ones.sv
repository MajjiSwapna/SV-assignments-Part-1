module three_ones (
    input  signal,
    clock,
    output_enable,
    output detect
);
  reg [1:0] cs;
  reg [1:0] ns;
  wire ungated_detect;
  parameter NO_ONES = 0, ONE_ONE = 1, TWO_ONES = 2, AT_LEAST_THREE_ONES = 3;
  assign detect = output_enable ? ungated_detect : 1'bz;

  always @(posedge clock) begin
    cs <= ns;
  end
  function detect_logic(input [1:0] cs, signal);
    begin
      if (signal == 0) ns = NO_ONES;
      else
        case (cs)
          NO_ONES: ns = ONE_ONE;
          ONE_ONE: ns = TWO_ONES;
          TWO_ONES, AT_LEAST_THREE_ONES: begin
            ns = AT_LEAST_THREE_ONES;
            detect_logic = 1;
          end
        endcase
    end
  endfunction
  assign ungated_detect = detect_logic(cs, signal);
endmodule

