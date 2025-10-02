module calc_top(input logic[9:0] SW,
                input logic[1:0] KEY,
					 output logic[9:0] LEDR,
					 output logic[6:0] HEX5,
					 output logic[6:0] HEX4,
					 output logic[6:0] HEX3,
					 output logic[6:0] HEX2,
					 output logic[6:0] HEX1,
					 output logic[6:0] HEX0);
	
 
	logic [3:0] a,b;
	logic enable_a, enable_b;
	logic [7:0] sum;
	assign sum=a+b; 
	logic [3:0] off =4'b1111;
	
	
	//set enable_a to sw[9] being on
	assign enable_a= SW[9];
	//set enable_b to sw[8] being on
	assign enable_b= SW[8];
	
	//assign LEDs to display SW input
	assign LEDR[9:0]=SW[9:0];
	
	assign HEX2 =7'b1111111;
	assign HEX4 =7'b1111111;
	
	//displays input a on HEX5
	sevenseg2 u1(.data(a),
	.segments(HEX5)
	);
	
	//displays input b on HEX3
	sevenseg2 u2(.data(b),
	.segments(HEX3)
	);
	
	//display ones digit of sum on HEX0
	sevenseg2 u3(.data(sum[3:0]),
	.segments(HEX0)
	);
	
	//displays carryover on HEX1             
   sevenseg2 u4(.data(sum[7:4]),
	.segments(HEX1)
	);
	
	/*
	//displays HEX2 and HEX4 off
	 sevenseg2 u5(.data(off),
	.segments(HEX2)
	);
	
	 sevenseg2 u6(.data(off),
	.segments(HEX4)
	);*/

	// if a  is enabled  switches are input for a if enable b then
	//switches are input for b
	
	always_ff @(posedge KEY[1]) begin
	
	 if (!KEY[0]) begin
	 a<=4'b0000;
	 b<=4'b0000;
	 end
	 
	 else begin 
	 if(enable_a) a<=SW[3:0];  
	 if(enable_b) b<=SW[3:0];
	 end
	   
	end
	
endmodule
			  