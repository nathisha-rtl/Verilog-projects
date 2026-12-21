module signal_controller_tb;
  reg X,clk,clear;
  wire [1:0] highway,country;
  
  signal_controller uut(.X(X),
                        .clk(clk),
                        .clear(clear),
                        .highway(highway),
                        .country(country));
  initial begin
     clk=0;
     forever #5 clk= ~clk;
  end   
    
  initial begin
    $dumpfile("signal_controller.vcd");
    $dumpvars(0,signal_controller_tb);
    $monitor("Time=%0t | X=%b | clk=%b | clear=%b| highway=%b | country=%b " , $time ,X ,  clk , clear , highway , country);
    //initial values 
    X=0;
    clear=1;
    
    //wait for reset clock edge 
    @(posedge clk);
    @(posedge clk);
    clear=0;
    #1;
    X=1;//cars on country roadd
    #1; 
    
    //wait until the country road traffic light becomes green 
    wait(country==2'b10);
    
    X=0;//no cars on country road
    #1; 
    
    //wait until the highway becomes green 
    wait(highway==2'b10 && country==2'b00);
    #10;
    $finish;
  end
endmodule
