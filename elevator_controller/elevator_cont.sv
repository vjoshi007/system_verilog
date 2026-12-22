/* DESCRIPTION :-  Design an elevator controller FSM with states IDLE, MOVING_UP, and MOVING_DOWN, reported on state as 00, 01, and 10. 
up_request is high while there is demand above the car and down_request while there is demand below it.
The FSM takes at most one transition per cycle. From IDLE it enters MOVING_UP when up_request is high, or MOVING_DOWN when only down_request is high. Once moving, it stays in that state while its own request is high and returns to IDLE in the cycle after that request goes low; the other request is ignored until then.
reset is an asynchronous, active-high reset to IDLE. */
// LATENCY     :-          1
// LOGIC GATE  :-       
// TBD         :-  
// AREA Beats  and fmax beats   
// Run command :- verilator --binary --timing -Wno-fatal .sv
//             :- ./obj_dir/edge_det

module elevator_cont(
    input logic   clk        ,
    input logic reset        ,
    input logic up_request   ,
    input logic down_request ,
    output logic[1:0] state
); 

typedef enum  logic[1:0] {IDLE, MOVING_UP, MOVING_DOWN} state_t;
state_t current_state;
state_t next_state   ;

always_comb begin
    case(current_state) 
        IDLE : begin
            state = 00; 
            if(up_request) 
                next_state = MOVING_UP;
            else if(down_request)
                next_state = MOVING_DOWN;
            else 
                next_state = IDLE;
        end 
        MOVING_UP :  begin
            state = 01;
            if(up_request) 
                next_state = MOVING_UP;
            else 
                next_state = IDLE;
        end     
        MOVING_DOWN :  begin
            state = 10;
            if(down_request) 
                next_state = MOVING_DOWN;
            else 
                next_state = IDLE;
        end 
        default : begin 
                next_state = IDLE ;
                state = 00;
        end 
    endcase   
end   

always_ff @(posedge clk, posedge reset) begin 
    if(reset) 
       current_state <= IDLE;
    else
       current_state <= next_state;
end 

endmodule 