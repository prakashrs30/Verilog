module half_adder_tb();
	reg a,b;
	wire s,co;
	half_adder dut(a,b,s,co);
	initial begin
		a=0;b=0;
		#5 a=0;b=1;
		#5 a=1;b=0;
		#5 a=1;b=1;
		#10 $finish;
	end
	always @(a,b) begin
		$display("time=%0t,a=%b,b=%b,s=%b,co=%b",$time,a,b,s,co);
	end
endmodule
