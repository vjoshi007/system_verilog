/*
OWNER : VIVEK JOSHI
LATENCY : 
LOGIC GATE ESTIMATES : 
TBD :
DESCRIPTION : Design a module that tracks the second-largest of a sequence of unsigned values.
Each cycle without a reset, din is the next value of the sequence. dout is the second-largest value of the sequence so far: 
the second value when the values are sorted from largest to smallest, repeats included. It is 0 while the sequence has 
fewer than two values. dout is registered: it covers the values up to the cycle before.

resetn is a synchronous, active-low reset that empties the sequence.

*/


module second_largest #(
    parameter DATA_WIDTH = 32
) (
    input  logic                  clk,
    input  logic                  resetn,
    input  logic [DATA_WIDTH-1:0] din,
    output logic [DATA_WIDTH-1:0] dout
);
  logic [DATA_WIDTH-1:0] largest_value;
  logic [DATA_WIDTH-1:0] second_largest_value;
  logic valid ;

  always_ff @(posedge clk) 
   begin : comparision
      if(!resetn) begin 
       largest_value <= '{default :0};
       dout          <= '{default :0};
       valid         <= '0 ; 
      end else if(din > largest_value) begin  
       largest_value <= din;
       second_largest_value <= largest_value;
       valid         <= '1; 
       if(valid) begin 
         dout <= largest_value;
       end
      end else if(din > second_largest_value) begin 
        valid <= '1;
        second_largest_value <= din;
        if(valid) begin 
            dout <= din;
        end
      end 
   end : comparision ; 
       
endmodule

