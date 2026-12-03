module reg_set_module (

    input wire clk,
    input wire rst,
	 input wire [0:35] minus_occurrence_1,
	 input wire [0:35] plus_occurrence_1,
	 input wire [0:31] dp_result_1,
	 input wire [0:35] minus_occurrence_2,
	 input wire [0:35] plus_occurrence_2,
	 input wire [0:31] dp_result_2,
	 input wire [0:35] minus_occurrence_3,
	 input wire [0:35] plus_occurrence_3,
	 input wire [0:31] dp_result_3,
	 input wire [0:35] minus_occurrence_4,
	 input wire [0:35] plus_occurrence_4,
	 input wire [0:31] dp_result_4,
	 input wire [0:35] minus_occurrence_5,
	 input wire [0:35] plus_occurrence_5,
	 input wire [0:31] dp_result_5,
	 input wire [0:35] minus_occurrence_6,
	 input wire [0:35] plus_occurrence_6,
	 input wire [0:31] dp_result_6,
	 output wire [27647:0] payload_all

);

reg [31:0] count_plus_1[0:35];
reg [31:0] dp_plus_1[0:35];
reg [31:0] count_minus_1[0:35];
reg [31:0] dp_minus_1[0:35]; 

reg [31:0] count_plus_2[0:35];
reg [31:0] dp_plus_2[0:35];
reg [31:0] count_minus_2[0:35];
reg [31:0] dp_minus_2[0:35]; 

reg [31:0] count_plus_3[0:35];
reg [31:0] dp_plus_3[0:35];
reg [31:0] count_minus_3[0:35];
reg [31:0] dp_minus_3[0:35]; 

reg [31:0] count_plus_4[0:35];
reg [31:0] dp_plus_4[0:35];
reg [31:0] count_minus_4[0:35];
reg [31:0] dp_minus_4[0:35]; 

reg [31:0] count_plus_5[0:35];
reg [31:0] dp_plus_5[0:35];
reg [31:0] count_minus_5[0:35];
reg [31:0] dp_minus_5[0:35]; 

reg [31:0] count_plus_6[0:35];
reg [31:0] dp_plus_6[0:35];
reg [31:0] count_minus_6[0:35];
reg [31:0] dp_minus_6[0:35]; 

wire [4607:0] payload_1;
wire [4607:0] payload_2;
wire [4607:0] payload_3;
wire [4607:0] payload_4;
wire [4607:0] payload_5;
wire [4607:0] payload_6;

integer i;

genvar k;

generate
    for (k = 0; k < 36; k = k + 1) begin : gen_payload

        assign payload_1[(k*32)       +: 32] = count_plus_1[k];
        assign payload_1[(1152+k*32)  +: 32] = dp_plus_1[k];
        assign payload_1[(2304+k*32)  +: 32] = count_minus_1[k];
        assign payload_1[(3456+k*32)  +: 32] = dp_minus_1[k];
		  
		  assign payload_2[(k*32)       +: 32] = count_plus_2[k];
        assign payload_2[(1152+k*32)  +: 32] = dp_plus_2[k];
        assign payload_2[(2304+k*32)  +: 32] = count_minus_2[k];
        assign payload_2[(3456+k*32)  +: 32] = dp_minus_2[k];

		  assign payload_3[(k*32)       +: 32] = count_plus_3[k];
        assign payload_3[(1152+k*32)  +: 32] = dp_plus_3[k];
        assign payload_3[(2304+k*32)  +: 32] = count_minus_3[k];
        assign payload_3[(3456+k*32)  +: 32] = dp_minus_3[k];

		  assign payload_4[(k*32)       +: 32] = count_plus_4[k];
        assign payload_4[(1152+k*32)  +: 32] = dp_plus_4[k];
        assign payload_4[(2304+k*32)  +: 32] = count_minus_4[k];
        assign payload_4[(3456+k*32)  +: 32] = dp_minus_4[k];

		  assign payload_5[(k*32)       +: 32] = count_plus_5[k];
        assign payload_5[(1152+k*32)  +: 32] = dp_plus_5[k];
        assign payload_5[(2304+k*32)  +: 32] = count_minus_5[k];
        assign payload_5[(3456+k*32)  +: 32] = dp_minus_5[k];

		  assign payload_6[(k*32)       +: 32] = count_plus_6[k];
        assign payload_6[(1152+k*32)  +: 32] = dp_plus_6[k];
        assign payload_6[(2304+k*32)  +: 32] = count_minus_6[k];
        assign payload_6[(3456+k*32)  +: 32] = dp_minus_6[k];

    end
endgenerate

assign payload_all = {payload_6, payload_5, payload_4, payload_3, payload_2, payload_1};
 
always @(posedge clk) begin

    
    if (rst) begin

	     for (i = 0; i < 36; i = i + 1)
		  
            count_plus_1[i] <= 32'd0;
				count_minus_1[i] <= 32'd0;
				dp_plus_1[i] <= 32'd0;
				dp_minus_1[i] <= 32'd0;
				
				count_plus_2[i] <= 32'd0;
				count_minus_2[i] <= 32'd0;
				dp_plus_2[i] <= 32'd0;
				dp_minus_2[i] <= 32'd0;
				
				count_plus_3[i] <= 32'd0;
				count_minus_3[i] <= 32'd0;
				dp_plus_3[i] <= 32'd0;
				dp_minus_3[i] <= 32'd0;
				
				count_plus_4[i] <= 32'd0;
				count_minus_4[i] <= 32'd0;
				dp_plus_4[i] <= 32'd0;
				dp_minus_4[i] <= 32'd0;
				
				count_plus_5[i] <= 32'd0;
				count_minus_5[i] <= 32'd0;
				dp_plus_5[i] <= 32'd0;
				dp_minus_5[i] <= 32'd0;
				
				count_plus_6[i] <= 32'd0;
				count_minus_6[i] <= 32'd0;
				dp_plus_6[i] <= 32'd0;
				dp_minus_6[i] <= 32'd0;
	 
    end

    else begin
	 
        for (i = 0; i < 36; i = i + 1)
		  
            if(minus_occurrence_1[i] == 1'b1) begin
				
				    count_minus_1[i] <= count_minus_1[i] + 32'd1;
					 dp_minus_1[i] <= dp_result_1 + dp_minus_1[i];  
					 
				end
				
				else if(plus_occurrence_1[i] == 1'b1) begin
				
				    count_plus_1[i] <= count_plus_1[i] + 32'd1;
					 dp_plus_1[i] <= dp_result_1 + dp_plus_1[i];
				
				end
				
				if(minus_occurrence_2[i] == 1'b1) begin
				
				    count_minus_2[i] <= count_minus_2[i] + 32'd1;
					 dp_minus_2[i] <= dp_result_2 + dp_minus_2[i];  
					 
				end
				
				else if(plus_occurrence_2[i] == 1'b1) begin
				
				    count_plus_2[i] <= count_plus_2[i] + 32'd1;
					 dp_plus_2[i] <= dp_result_2 + dp_plus_1[i];
				
				end
				
				if(minus_occurrence_3[i] == 1'b1) begin
				
				    count_minus_3[i] <= count_minus_3[i] + 32'd1;
					 dp_minus_3[i] <= dp_result_3 + dp_minus_3[i];  
					 
				end
				
				else if(plus_occurrence_3[i] == 1'b1) begin
				
				    count_plus_3[i] <= count_plus_3[i] + 32'd1;
					 dp_plus_3[i] <= dp_result_3 + dp_plus_3[i];
				
				end
				
				if(minus_occurrence_4[i] == 1'b1) begin
				
				    count_minus_4[i] <= count_minus_4[i] + 32'd1;
					 dp_minus_4[i] <= dp_result_4 + dp_minus_4[i];  
					 
				end
				
				else if(plus_occurrence_4[i] == 1'b1) begin
				
				    count_plus_4[i] <= count_plus_4[i] + 32'd1;
					 dp_plus_4[i] <= dp_result_4 + dp_plus_4[i];
				
				end
				
				if(minus_occurrence_5[i] == 1'b1) begin
				
				    count_minus_5[i] <= count_minus_5[i] + 32'd1;
					 dp_minus_5[i] <= dp_result_5 + dp_minus_5[i];  
					 
				end
				
				else if(plus_occurrence_5[i] == 1'b1) begin
				
				    count_plus_5[i] <= count_plus_5[i] + 32'd1;
					 dp_plus_5[i] <= dp_result_5 + dp_plus_5[i];
				
				end
				
				if(minus_occurrence_6[i] == 1'b1) begin
				
				    count_minus_6[i] <= count_minus_6[i] + 32'd1;
					 dp_minus_6[i] <= dp_result_6 + dp_minus_6[i];  
					 
				end
				
				else if(plus_occurrence_6[i] == 1'b1) begin
				
				    count_plus_6[i] <= count_plus_6[i] + 32'd1;
					 dp_plus_6[i] <= dp_result_6 + dp_plus_6[i];
				
				end
	 
	 end
	 end

endmodule