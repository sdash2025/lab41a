module sevenseg2(input logic[3:0] data,
                output logic[6:0] segments);
 always_comb
 case(data)
 //gfe_dcfa
 4'h0: segments =7'b1000000;
 4'h1: segments =7'b1111001;
 4'h2: segments =7'b0100100;
 4'h3: segments =7'b0110000;
 4'h4: segments= 7'b0011001;
 4'h5: segments= 7'b0010010;
 4'h6: segments= 7'b0000010;	
 4'h7: segments= 7'b1111000;	
 4'h8: segments= 7'b0000000;
 4'h9: segments= 7'b0011000;
 4'ha: segments= 7'b0001000;	
 4'hb: segments= 7'b0000011;
 4'hc: segments= 7'b0100111;
 4'hd: segments= 7'b0100001;
 4'he: segments= 7'b0000110;
 4'hf: segments= 7'b0001110;
 
 default: segments= 7'b1111111;
 endcase
  
 /*assign segments[6]= (~data[3]&~data[2]&~data[1])|
 (~data[3]&data[2]&data[1]&data[0]);
	
 assign segments[5]=	(~data[3]&~data[2]&~data[1]&data[0])|
 (~data[3]&~data[2]&data[1]&~data[0])|(~data[3]&data[1]&data[0]);
 
 assign segments[4]=	(~data[3]&data[2]&~data[1])|
 (~data[3]&~data[1]&data[0])|(data[3]&~data[2]&~data[1]&data[0])|
 (~data[3]&data[1]&data[0]);
 
 assign segments[3]=(~data[3]&~data[2]&~data[1]&data[0])|
 (~data[3]&data[2]&~data[1]&~data[0])|(data[3]&~data[2]&~data[1]&data[0])|
 (data[3]&~data[2]&data[1]&~data[0])|(data[2]&data[1]&data[0]);
 
 assign segments[2]=(data[3]&data[2]&~data[0])|(~data[3]&~data[2]&data[1]&~data[0])|
					 		 (data[2]&data[3]&data[1]&~data[0]);
							 
 assign segments[1]=(data[3]&data[2]&data[1])|(data[3]&data[1]&data[0])|
					 		 (data[3]&data[2]&~data[1]&~data[0])&(~data[3]&data[2]&~data[1]&data[0])|
							 (~data[3]&data[2]&data[1]&~data[0]);
							 
 assign segments[0]=(data[3]&data[2]&~data[1])|(data[3]&data[1]&data[0])|
					 		 (~data[3]&data[2]&~data[1]&~data[0])|(~data[3]&~data[2]&~data[1]&data[0]);
*/
endmodule	