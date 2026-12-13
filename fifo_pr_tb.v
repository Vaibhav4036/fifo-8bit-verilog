
module fifo_pr_tb;
reg clk, reset, wr_en, rd_en;
reg [7:0] data_in;
wire full, empty; wire [7:0] data_out;

fifo_pr uut(
          .clk(clk),
          .reset(reset),
          .wr_en(wr_en),
          .rd_en(rd_en),
          .data_in(data_in),
          .data_out(data_out),
          .full(full),.empty(empty)
          );
          
initial
begin 
 $monitor($time,"clk=%b,reset=%b,wr_en=%b,rd_en=%b,data_in=%b,data_out=%b,full=%b,empty=%b",clk,reset,wr_en,rd_en,data_in,data_out,full,empty);
end
always #5 clk = ~clk;
initial 
begin 

// Initialize signals 
 clk = 0;
 reset =1; // FIFO is in reset
 wr_en =0; // No writing 
 rd_en =0; // No reading
 data_in =0; // Initial data value
 
 // Reset 
    #20 reset = 0;
 // First write 
    #10 data_in = 8'hA5; wr_en =1; 
    #10 wr_en = 0;
 // Second write
    #10 data_in = 8'h3c; wr_en =1;
    #10 wr_en = 0;
 // First read: A5
    #10 rd_en =1;
    #10 rd_en =0;
 // Second read: 3C
    #10 rd_en = 1;
    #10 rd_en = 0;
 // Try reading when FIFO is empty 
    #10 rd_en =1;
    #10 rd_en =0;
  // Write eight data bytes
    #10 data_in = 8'h11; wr_en = 1;
    #10 data_in = 8'h22;
    #10 data_in = 8'h33;
    #10 data_in = 8'h44;
    #10 data_in = 8'h55;
    #10 data_in = 8'h66;
    #10 data_in = 8'h77;
    #10 data_in = 8'h88;
    #10 wr_en = 0;

    // Try writing when FIFO is full
    #10 data_in = 8'h99; wr_en = 1;
    #10 wr_en = 0;

    // Read one item from full FIFO
    #10 rd_en = 1;
    #10 rd_en = 0;
    
    //Simulataneous read and write 
    #10 data_in = 8'hE5;
        wr_en = 1;
        rd_en = 1;
    #10 wr_en = 0;
        rd_en = 0;

    // Finish simulation
    #20 $finish;

end
endmodule
