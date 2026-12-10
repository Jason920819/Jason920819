module rop3_smart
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
reg [3*N-1:0] din_data_half; 
reg [7:0] Mode_half; 
reg [1:0] Order_half; 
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
/////implement equation
integer i;
reg [7:0] temp1;
always@(*) begin
    temp1 = 8'b1;
    if(din_valid_half) begin
	for(i=0;i < N;i=i+1) begin
		dout_data_half[i] =| ((temp1[7:0]<<{P[i],S[i],D[i]}) & Mode_half[7:0]);
	end
    end
    else 
	dout_data_half = {N{1'b0}};
end
endmodule


