module rop3_lut256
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
	8'h01: dout_data_half = (~P)&(~S)&(~D);
	8'h02: dout_data_half = (~P)&(~S)&(D);
	8'h04: dout_data_half = (~P)&(S)&(~D);
	8'h08: dout_data_half = (~P)&(S)&(D);
	8'h10: dout_data_half = (P)&(~S)&(~D);
	8'h20: dout_data_half = (P)&(~S)&(D);
	8'h40: dout_data_half = (P)&(S)&(~D);
	8'h80: dout_data_half = (P)&(S)&(D);
	8'h03: dout_data_half = ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
	8'h05: dout_data_half = ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
	8'h06: dout_data_half = ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
	8'h07: dout_data_half = ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
	8'h09: dout_data_half = ((~P)&(S)&(D)) | ((~P)&(~S)&(~D));
	8'h0a: dout_data_half = ((~P)&(S)&(D)) | ((~P)&(~S)&(D));
	8'h0b: dout_data_half = ((~P)&(S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
	8'h0c: dout_data_half = ((~P)&(S)&(D)) | ((~P)&(S)&(~D));
	8'h0d: dout_data_half = ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
	8'h0e: dout_data_half = ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
	8'h0f: dout_data_half = ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
	8'h11: dout_data_half = ((P)&(~S)&(~D)) | ((~P)&(~S)&(~D));
	8'h12: dout_data_half = ((P)&(~S)&(~D)) | ((~P)&(~S)&(D));
	8'h13: dout_data_half = ((P)&(~S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
	8'h14: dout_data_half = ((P)&(~S)&(~D)) | ((~P)&(S)&(~D));
	8'h15: dout_data_half = ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
	8'h16: dout_data_half = ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
	8'h17: dout_data_half = ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
	8'h18: dout_data_half = ((P)&(~S)&(~D)) | ((~P)&(S)&(D));
	8'h19: dout_data_half = ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(~D));
	8'h1a: dout_data_half = ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D));
	8'h1b: dout_data_half = ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
	8'h1c: dout_data_half = ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D));
	8'h1d: dout_data_half = ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
	8'h1e: dout_data_half = ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
	8'h1f: dout_data_half = ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
	8'h21: dout_data_half = ((P)&(~S)&(D)) | ((~P)&(~S)&(~D));
	8'h22: dout_data_half = ((P)&(~S)&(D)) | ((~P)&(~S)&(D));
	8'h23: dout_data_half = ((P)&(~S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
	8'h24: dout_data_half = ((P)&(~S)&(D)) | ((~P)&(S)&(~D));
	8'h25: dout_data_half = ((P)&(~S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
	8'h26: dout_data_half = ((P)&(~S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
	8'h27: dout_data_half = ((P)&(~S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
	8'h28: dout_data_half = ((P)&(~S)&(D)) | ((~P)&(S)&(D));
	8'h29: dout_data_half = ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(~D));
8'h2a: dout_data_half = ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D));
8'h2b: dout_data_half = ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h2c: dout_data_half = ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D));
8'h2d: dout_data_half = ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'h2e: dout_data_half = ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'h2f: dout_data_half = ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h30: dout_data_half = ((P)&(~S)&(D)) | ((P)&(~S)&(~D));
8'h31: dout_data_half = ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(~D));
8'h32: dout_data_half = ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(D));
8'h33: dout_data_half = ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h34: dout_data_half = ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D));
8'h35: dout_data_half = ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'h36: dout_data_half = ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'h37: dout_data_half = ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h38: dout_data_half = ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D));
8'h39: dout_data_half = ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(~D));
8'h3a: dout_data_half = ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D));
8'h3b: dout_data_half = ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h3c: dout_data_half = ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D));
8'h3d: dout_data_half = ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'h3e: dout_data_half = ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'h3f: dout_data_half = ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h41: dout_data_half = ((P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'h42: dout_data_half = ((P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'h43: dout_data_half = ((P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h44: dout_data_half = ((P)&(S)&(~D)) | ((~P)&(S)&(~D));
8'h45: dout_data_half = ((P)&(S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'h46: dout_data_half = ((P)&(S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'h47: dout_data_half = ((P)&(S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h48: dout_data_half = ((P)&(S)&(~D)) | ((~P)&(S)&(D));
8'h49: dout_data_half = ((P)&(S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(~D));
8'h4a: dout_data_half = ((P)&(S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D));
8'h4b: dout_data_half = ((P)&(S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h4c: dout_data_half = ((P)&(S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D));
8'h4d: dout_data_half = ((P)&(S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'h4e: dout_data_half = ((P)&(S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'h4f: dout_data_half = ((P)&(S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h50: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(~D));
8'h51: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(~D));
8'h52: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(D));
8'h53: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h54: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D));
8'h55: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'h56: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'h57: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h58: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D));
8'h59: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(~D));
8'h5a: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D));
8'h5b: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h5c: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D));
8'h5d: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'h5e: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'h5f: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h60: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D));
8'h61: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h62: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(~S)&(D));
8'h63: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h64: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(~D));
8'h65: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'h66: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'h67: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h68: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D));
8'h69: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(~D));
8'h6a: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D));
8'h6b: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h6c: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D));
8'h6d: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'h6e: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'h6f: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h70: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D));
8'h71: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(~D));
8'h72: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(D));
8'h73: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h74: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D));
8'h75: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'h76: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'h77: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h78: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D));
8'h79: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(~D));
8'h7a: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D));
8'h7b: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h7c: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D));
8'h7d: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'h7e: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'h7f: dout_data_half = ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h81: dout_data_half = ((P)&(S)&(D)) | ((~P)&(~S)&(~D));
8'h82: dout_data_half = ((P)&(S)&(D)) | ((~P)&(~S)&(D));
8'h83: dout_data_half = ((P)&(S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h84: dout_data_half = ((P)&(S)&(D)) | ((~P)&(S)&(~D));
8'h85: dout_data_half = ((P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'h86: dout_data_half = ((P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'h87: dout_data_half = ((P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h88: dout_data_half = ((P)&(S)&(D)) | ((~P)&(S)&(D));
8'h89: dout_data_half = ((P)&(S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(~D));
8'h8a: dout_data_half = ((P)&(S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D));
8'h8b: dout_data_half = ((P)&(S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h8c: dout_data_half = ((P)&(S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D));
8'h8d: dout_data_half = ((P)&(S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'h8e: dout_data_half = ((P)&(S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'h8f: dout_data_half = ((P)&(S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h90: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(~D));
8'h91: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(~D));
8'h92: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(D));
8'h93: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h94: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D));
8'h95: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'h96: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'h97: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h98: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D));
8'h99: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(~D));
8'h9a: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D));
8'h9b: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'h9c: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D));
8'h9d: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'h9e: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'h9f: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'ha0: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D));
8'ha1: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'ha2: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((~P)&(~S)&(D));
8'ha3: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'ha4: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(~D));
8'ha5: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'ha6: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'ha7: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'ha8: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D));
8'ha9: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(~D));
8'haa: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D));
8'hab: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'hac: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D));
8'had: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'hae: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'haf: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'hb0: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D));
8'hb1: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(~D));
8'hb2: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(D));
8'hb3: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'hb4: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D));
8'hb5: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'hb6: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'hb7: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'hb8: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D));
8'hb9: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(~D));
8'hba: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D));
8'hbb: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'hbc: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D));
8'hbd: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'hbe: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'hbf: dout_data_half = ((P)&(S)&(D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'hc0: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D));
8'hc1: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'hc2: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'hc3: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'hc4: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((~P)&(S)&(~D));
8'hc5: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'hc6: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'hc7: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'hc8: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((~P)&(S)&(D));
8'hc9: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(~D));
8'hca: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D));
8'hcb: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'hcc: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D));
8'hcd: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'hce: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'hcf: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'hd0: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(~D));
8'hd1: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(~D));
8'hd2: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(D));
8'hd3: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'hd4: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D));
8'hd5: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'hd6: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'hd7: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'hd8: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D));
8'hd9: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(~D));
8'hda: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D));
8'hdb: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'hdc: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D));
8'hdd: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'hde: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'hdf: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'he0: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D));
8'he1: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'he2: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(~S)&(D));
8'he3: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'he4: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(~D));
8'he5: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'he6: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'he7: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'he8: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D));
8'he9: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(~D));
8'hea: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D));
8'heb: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'hec: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D));
8'hed: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'hee: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'hef: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'hf0: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D));
8'hf1: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(~D));
8'hf2: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(D));
8'hf3: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'hf4: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D));
8'hf5: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'hf6: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
8'hf7: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'hf8: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D));
8'hf9: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(~D));
8'hfa: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D));
8'hfb: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(~S)&(D)) | ((~P)&(~S)&(~D));
8'hfc: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D));
8'hfd: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(~D));
8'hfe: dout_data_half = ((P)&(S)&(D)) | ((P)&(S)&(~D)) | ((P)&(~S)&(D)) | ((P)&(~S)&(~D)) | ((~P)&(S)&(D)) | ((~P)&(S)&(~D)) | ((~P)&(~S)&(D));
	8'hff: dout_data_half = {N{1'b1}};
		default: dout_data_half = {N{1'b0}};
   	endcase
     end
     else dout_data_half = {N{1'b0}};
end

endmodule
