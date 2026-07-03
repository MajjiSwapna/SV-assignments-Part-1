module fsm7(input in1,a,b,c,d,clk,output logic o1);
logic [3:0]state,next;
always_ff @(posedge clk)
	state <= next;
	always_comb
		begin
			next = state;
			unique case(1'b1)
			state[0]: begin
				next[0] = (in1==1'b1);
				o1=a;
			end
			state[1]:  begin
				next[1] = (1'b1);
				o1=b;
			end
			state[2]:  begin
				next[2] = (1'b1);
				o1=c;
			end
                        state[3]:  begin
				next[3] = (1'b1);
				o1=d;
			end
		endcase
	end
	endmodule





