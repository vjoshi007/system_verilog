// DESCRIPTION :- Design a circuit that generates a growing pulse signal. 
//               The growing pulse signal has each low/high pair one clock cycle longer than the last:
// LOGIC GATE ESTIMATES :- 
// LATENCY ESTIMATES    :- 
// TBD                  :- 
// OWNER                :- VIVEK JOSHI
//

`timescale 1ns/1ps
module growing_pulse (
    input  logic clk,
    input  logic resetn,
    output logic pulse
);

logic[31:0] counter ;
logic[31:0] latch0  ;
logic[31:0] latch1  ;
logic       strt_pntr ; 

always_ff @(posedge clk) 
    begin : typical_cntr
        if(!resetn) begin  
            counter <= '{default : 0};  
            strt_pntr <= 1'b0;
        end else if((counter == latch0) | (counter == latch1)) begin 
            counter <= '{default : 0}; 
            strt_pntr <= 1'b1;
        end else begin 
            counter <= counter + 1'b1;
            strt_pntr <= 1'b1;
        end 
    end : typical_cntr

always_ff @(posedge clk)
    begin : latch_cntr_value_pulse_assignment
        if(!resetn) begin 
            latch0  <= 32'd0;
            latch1  <= 32'd0;
            pulse   <=  1'b0; 
        end else if(counter == latch0 && strt_pntr == 1'b1) begin
            latch0  <= counter+1'b1;
            pulse   <= !(pulse);
        end else if(counter == latch1 && strt_pntr == 1'b1) begin 
            latch1  <= counter+1'b1;
            pulse   <= !(pulse); 
        end 
    end : latch_cntr_value_pulse_assignment    

endmodule
