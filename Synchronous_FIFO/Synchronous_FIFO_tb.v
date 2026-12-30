module synchronous_FIFO_tb;
  parameter FIFO_DEPTH=8;
  parameter DATA_WIDTH=32;
  reg cs;
  reg clk;
  reg rst_n;
  reg write_en;
  reg read_en;
  reg [DATA_WIDTH-1:0] data_in;
  
  wire [DATA_WIDTH-1:0] data_out;
  wire empty;
  wire full;
  
  integer i;
  //module instantiation
  synchronous_FIFO 
  #(.FIFO_DEPTH(FIFO_DEPTH),
    .DATA_WIDTH(DATA_WIDTH))
  dut
  (.cs(cs),
   .clk(clk),
   .rst_n(rst_n),
   .write_en(write_en),
   .read_en(read_en),
   .data_in(data_in),
   .data_out(data_out),
   .empty(empty),
   .full(full));
  always begin
    #5 clk=~clk;
  end
  
  task write_data(input [DATA_WIDTH-1:0] d_in);
    begin
      @(posedge clk);
      cs=1;
      write_en=1;
      data_in=d_in;
      $display($time,"write_data data_in=%0d",data_in);
      
      @(posedge clk);
      cs=1;
      write_en=0;
    end
  endtask
  
  task read_data();
    begin
      @(posedge clk);
      cs=1;
      read_en=1;
      @(posedge clk);
      #1;
      $display($time,"read_data data_out=%0d",data_out);
       cs=1;
       read_en=0;
    end
  endtask
  initial begin
    $dumpfile("synchronous_FIF0.vcd");
    $dumpvars(0,synchronous_FIFO_tb);
    clk=0;
    cs=0;
    rst_n=0;
    data_in=0;
    write_en=0;
    read_en=0;
    
    #10;
    @(posedge clk)
    rst_n=1;
    
    $display($time,"\n Scenario 1");
    write_data(1);
    write_data(10);
    write_data(100);
    read_data();
    read_data();
    read_data();
    
    $display($time,"\n Scenario 2");
    for(i=0; i<FIFO_DEPTH; i=i+1)
    begin
      write_data(2**i);
      read_data();
    end
    
    $display($time,"\n Scenario 3");
    for(i=0;i<=FIFO_DEPTH ; i=i+1)
    begin
      write_data(2**i);
    end
    
    for(i=0; i<FIFO_DEPTH ; i=i+1)
    begin
      read_data();
    end
    #40;
    $finish;
  end
endmodule
    
