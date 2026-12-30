module synchronous_FIFO #(parameter FIFO_DEPTH=8,
      parameter DATA_WIDTH=32)
    //ports
    (input cs,
     input clk,
     input rst_n,
     input write_en,
     input read_en,
     input [DATA_WIDTH-1:0] data_in,
     output reg [DATA_WIDTH-1:0] data_out,
     output empty,
     output full);
    localparam FIFO_DEPTH_LOG=$clog2 (FIFO_DEPTH);
    
    //declare array
    reg[DATA_WIDTH-1:0]fifo[0:FIFO_DEPTH-1];
    
    //write and read pointers have 1 extra bit at MSB
    reg[FIFO_DEPTH_LOG:0] write_ptr;
    reg[FIFO_DEPTH_LOG:0] read_ptr;
    
    //write
    
    always @(posedge clk or negedge rst_n) begin
      if(!rst_n)
        write_ptr<=0;
      else if (cs && write_en && !full) begin
          fifo[write_ptr[FIFO_DEPTH_LOG-1:0]] <= data_in;
          write_ptr<=write_ptr+1'b1;
      end
    end
    
    //read
    
  always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        read_ptr<=0;
        data_out<=0;
    end
    else if(cs && read_en && !empty)begin
          data_out<=fifo[read_ptr[FIFO_DEPTH_LOG-1:0]];
          read_ptr<=read_ptr+1'b1;
    end
  end
 
    
    //declare empty/full logic
    
    assign empty = (read_ptr==write_ptr);
  assign full= (read_ptr =={~write_ptr[FIFO_DEPTH_LOG],write_ptr[FIFO_DEPTH_LOG-1:0]});
endmodule
