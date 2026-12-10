module rop3_lut16
#(
  parameter N = 8
)
(
  input clk,
  input din_valid,
  input [3*N-1:0] din_data,
  input [7:0] Mode,
  input [1:0] Order,
  output reg dout_valid,
  output reg [N-1:0] dout_data
);

////define parameter
reg din_valid_half;
reg [3*N-1:0] din_data_half; //have to be wire!
reg [7:0] Mode_half; // same
reg [1:0] Order_half; //same
reg [N-1:0] dout_data_half;

reg [N-1:0] part1, part2, part3;
reg [N-1:0] din_datamax, din_datamed, din_datamin;
reg [N-1:0] P, S, D;

////Dff working
always@(posedge clk) begin
  din_valid_half       <= din_valid;
  din_data_half        <= din_data;
  Order_half           <= Order;
  Mode_half            <= Mode;
  dout_valid           <= din_valid_half; 
  dout_data            <= dout_data_half;
end

///// finding min, med, max
always @(*) begin
    part1 = din_data_half[3*N-1: 2*N];
    part2 = din_data_half[2*N-1: N];
    part3 = din_data_half[N-1: 0];
    // Max function
    din_datamax = (part1 >= part2) ? ((part1 >= part3) ? part1 : part3) 
                                   : ((part2 >= part3) ? part2 : part3);
    // Min function
    din_datamin = (part1 <= part2) ? ((part1 <= part3) ? part1 : part3) 
                                   : ((part2 <= part3) ? part2 : part3);
    // Med function
    din_datamed = (part1 >= part2) ? ((part2 >= part3) ? part2 : ((part1 <= part3) ? part1 : part3))
                                   : ((part1 >= part3) ? part1 : ((part2 <= part3) ? part2 : part3));
end

/////assign P, S ,D
always @(*) begin
	case (Order_half)
		2'b00: begin P = part1; S = part2; D = part3; end
		2'b01: begin P = din_datamax; S = din_datamed; D = din_datamin; end
		2'b10: begin P = din_datamin; S = din_datamax; D = din_datamed; end
		2'b11: begin P = din_datamed; S = din_datamin; D= din_datamax; end
		default: begin P = part3; S = part2; D = part1; end
	endcase
end

/////combinational logic
always @(*) begin
    if(din_valid_half) begin
 	 case (Mode_half)
		8'h00: dout_data_half = {N{1'b0}};
		8'h11: dout_data_half = ~(D|S);
		8'h33: dout_data_half = ~S;
		8'h44: dout_data_half = S&~D;
		8'h55: dout_data_half = ~D;
		8'h5A: dout_data_half = D^P;
		8'h66: dout_data_half = D^S;
		8'h88: dout_data_half = D&S;
		8'hBB: dout_data_half = D|~S;
		8'hC0: dout_data_half = P&S;
		8'hCC: dout_data_half = S;
		8'hEE: dout_data_half = D|S;
		8'hF0: dout_data_half = P;
		8'hFB: dout_data_half = D|P|~S;
		8'hFF: dout_data_half = {N{1'b1}};
		default: dout_data_half = {N{1'b0}};
   	endcase
     end
     else dout_data_half = {N{1'b0}};
end

endmodule

