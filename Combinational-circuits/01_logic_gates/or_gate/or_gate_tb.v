module or_gate_tb();
	reg a,b;
	wire c;
	or_gate dut(a,b,c);
	initial begin
		a=0;b=0;
		#5 a=0;b=1;
		#5 a=1;b=0;
		#5 a=1;b=1;
		#10 $finish;
	end
	always @(a,b) begin
		$display("time=%0t,a=%b,b=%b,c=%b",$time,a,b,c);
	end
endmodule
