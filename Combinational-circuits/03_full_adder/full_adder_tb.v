module full_adder_tb();
	reg a,b,cin;
	wire sum,cout;
	full_adder dut(a,b,cin,sum,cout);
	initial begin
		a=0;b=0;cin=0;
		#5 a=0;b=0;cin=1;
		#5 a=0;b=1;cin=0;
		#5 a=0;b=1;cin=1;
		#5 a=1;b=0;cin=0;
		#5 a=1;b=0;cin=1;
		#5 a=1;b=1;cin=0;
		#5 a=1;b=1;cin=1;
		#10 $finish
	end
	always @(a,b,cin)
		$display("time=%0t, Sum=%b, Carry=%b",$time,sum,cout);
endmodule
