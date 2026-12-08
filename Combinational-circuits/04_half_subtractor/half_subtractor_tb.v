module half_subtractor_tb();
	reg a,b;
	wire d,bout;
	half_subtractor dut(a,b,d,bout);
	initial begin
		a=0;b=0;
		#5 a=0;b=1;
		#5 a=1;b=0;
		#5 a=1;b=1;
		#10 $finish
	end
	always @(a,b)
		$display("time=%0t, D=%b, B=%b"$time,d,bout);
endmodule
