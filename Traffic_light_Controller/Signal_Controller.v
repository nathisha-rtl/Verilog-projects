`define TRUE 1'b1
`define FALSE 1'b0

`define Y2RDELAY 3
`define R2GDELAY 2

module signal_controller(highway,country,X,clk,clear);
  input X ,clk,clear;
  output reg[1:0] highway,country;
  
  //traffic light values
  parameter RED=2'd0,
            YELLOW=2'd1,
            GREEN=2'd2;
  //state efinitions
  parameter S0=3'd0,
            S1=3'd1,
            S2=3'd2,
            S3=3'd3,
            S4=3'd4;
  reg [2:0] state,next_state;
  //state register
  always @(posedge clk) begin
    if(clear)
      state<=S0;
    else
      state<=next_state;
  end
  
  //output logic
  always @(state) begin
    highway=GREEN;
    country=RED;
    case(state)
      S0 : ;
      
      S1:
        highway=YELLOW;
      S2:
        highway=RED;
      S3: begin
        highway=RED;
        country=GREEN;
      end
      S4 :begin
        
       highway=RED;
       country=YELLOW;
      end
    endcase
  end
  
  //next state logic 
  always @(state or X) begin
    case(state)
      S0: 
        if(X)
          next_state=S1;
        else
          next_state=S0;
      
      S1: begin
        repeat (`Y2RDELAY) @(posedge clk);
          next_state=S2;
      end
      
      S2: begin
        repeat (`R2GDELAY) @(posedge clk);
        next_state=S3;
      end
      
      S3: begin
        if(X)
          next_state=S3;
        else
          next_state=S4;
      end
      
      S4: begin 
        repeat(`Y2RDELAY) @(posedge clk);
        next_state=S0;
      end
      
      default:
        next_state=S0;
    endcase
  end
endmodule
 
