
module fifo_pr(
   input clk,
   input reset,
   input wr_en, rd_en,
   input [7:0] data_in,
   
   output reg [7:0] data_out,
   output wire full, 
   output wire empty
    );
//Internal Registers
reg [2:0] wr_ptr;
reg [2:0] rd_ptr;
reg [3:0] count;

reg [7:0] memory [0:7];

assign empty = (count==0);
assign full = (count==8);

always@ (posedge clk or posedge reset)
begin
  if(reset)
  begin 
     wr_ptr <= 0;
     rd_ptr <= 0;
     count <= 0;
     data_out <= 0;
   end
  else 
  begin 
   if(wr_en && !full)
   begin 
      memory[wr_ptr] <= data_in;  
      wr_ptr <= wr_ptr+1'b1;
   end
   
   if(rd_en && !empty)
   begin 
     data_out <= memory[rd_ptr];
     rd_ptr <= rd_ptr+1'b1;
   end
   
  if (wr_en && !full && rd_en && !empty)
    count <= count;
  else if (wr_en && !full)
    count <= count + 1'b1;
  else if (rd_en && !empty)
    count <= count - 1'b1; 
  end
end
endmodule
