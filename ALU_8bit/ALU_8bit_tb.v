module ALU_8bit_tb;
  reg[7:0]A,B;
  reg[2:0]sel;
  wire[7:0]result;
  
  ALU_8bit uut(.A(A),
               .B(B),
               .sel(sel),
               .result(result));
  initial begin 
    $dumpfile("ALU_8bit.vcd");
    $dumpvars(0,ALU_8bit_tb);
    $monitor("time=%0t | A=%d | B=%d | sel=%b | result=%b " , $time , A , B , sel, result);
    
    A=8'd10;
    B=8'd5;
    
    sel=3'b000;
    #10;
    
    sel=3'b001;
    #10;
    
    sel=3'b010;
    #10;
    
    sel=3'b011;
    #10;
    
    sel=3'b100;
    #10;
    
    sel=3'b101;
    #10;
    
    sel=3'b110;
    #10;
    
    sel=3'b111;
    #10;
    $finish;
  end
endmodule
    
 
