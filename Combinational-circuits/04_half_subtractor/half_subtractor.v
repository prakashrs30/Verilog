module half_subtractor(A,B,D,BOUT);
	input A,B;
	output D,BOUT;
	assign D=A^B;
	assign BOUT=~A&B;
endmodule
