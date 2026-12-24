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

logic[31:0] counter      ;
logic[31:0] counter_incr ;
logic[31:0] latch0       ;
logic[31:0] latch1       ;
logic       strt_pntr    ; 
logic       match0       ; 
logic       match1       ; 
logic strt_pntr_trig     ; 

assign counter_incr = counter + 1'b1;
assign match0       = (counter == latch0)? 1 : 0;
assign match1       = (counter == latch1)? 1 : 0;
assign strt_pntr_trig = (strt_pntr == 1)? 1: 0 ;  

always_ff @(posedge clk) 
    begin : typical_cntr
        if(!resetn) begin  
            counter <= '{default : 0};  
            strt_pntr <= 1'b0;
        end else  begin 
            strt_pntr <= 1'b1;
            if (match0 | match1)
                counter <= '{default : 0}; 
            else 
                counter <= counter_incr;  
        end 
    end : typical_cntr

always_ff @(posedge clk)
    begin : latch_cntr_value_pulse_assignment
        if(!resetn) begin 
            latch0  <= 32'd0;
            latch1  <= 32'd0;
            pulse   <=  1'b0; 
        end else if(match0 && strt_pntr_trig) begin
            latch0  <= counter_incr;  
            pulse   <= !(pulse);
        end else if(match1 && strt_pntr_trig) begin 
            latch1  <= counter_incr; 
            pulse   <= !(pulse); 
        end 
    end : latch_cntr_value_pulse_assignment    

endmodule
