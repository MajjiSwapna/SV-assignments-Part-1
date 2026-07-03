`include "fsm7.sv"
module tb_fsm();
logic in1,a,b,c,d,clk;
logic o1;
fsm7 uut(in1,a,b,c,d,clk,o1);
always #1 clk = ~clk;
initial begin
	clk=0;in1=0;a=0;b=0;c=0;d=0;
	#1;
	in1 =1;a=1;b=0;c=0;d=1;
	#6;
	in1=0;
	#2;
	$finish;
end
endmodule
	
