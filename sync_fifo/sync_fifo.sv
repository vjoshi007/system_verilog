// Owner - Vivek Joshi
/* Description -  Design a synchronous FIFO storing up to DEPTH words of DATA_WIDTH bits.
On each rising edge: a write (wr_en high, not full) stores wr_data at the tail; a read (rd_en high, not empty) removes the head word, and rd_data shows it in the following cycle. A simultaneous read 
and write both complete, leaving count unchanged. Blocked operations are no-ops: a write while full is discarded, and a read while empty does nothing (including during simultaneous reads/writes).
In every cycle that does not follow a read, rd_data may take any value. full is high when count = DEPTH; empty when count = 0; count tracks the number of stored words.
On reset (resetn low, synchronous), the pointers and count clear to 0, leaving empty asserted.*/ 
// Gate count - 
// Latency - 
// TBD - 
// compile command - verilator --lint-only -Wall -sync_fifo.sv


module sync_fifo #(
    parameter DATA_WIDTH = 8,
    parameter DEPTH      = 8
) (
    input  logic                   clk,
    input  logic                   resetn,
    input  logic                   wr_en,
    input  logic [DATA_WIDTH-1:0]  wr_data,
    input  logic                   rd_en,
    
    output logic [DATA_WIDTH-1:0]  rd_data,
    output logic                   full,
    output logic                   empty,
    output logic [$clog2(DEPTH):0] count
);
  // your code here

 localparam int unsigned  ptr_width = (DEPTH > 1) ? $clog2(DEPTH) : 1 ;
 logic[DATA_WIDTH-1:0] mem[0:DEPTH-1] ;
 logic[ptr_width:0]    wr_ptr   ;
 logic[ptr_width:0]    rd_ptr   ;

always_ff @(posedge clk)
 begin : mem_rd_wr 
    if(!resetn) begin 
        wr_ptr <= 0;
        rd_ptr <= 0;
        rd_data <= '{default : 0};
    end else if((wr_en & !full) && (rd_en & !empty)) begin // do nothing should have the priority
        wr_ptr <= wr_ptr+1  ;
        rd_ptr <= rd_ptr+1  ;
        mem[wr_ptr[ptr_width-1:0]] <= wr_data ; 
        rd_data <= mem[rd_ptr[ptr_width-1:0]];
    end else if(wr_en & !full) begin  
        wr_ptr <= wr_ptr + 1;
        mem[wr_ptr[ptr_width-1:0]] <= wr_data ; 
    end else if(rd_en & !empty) begin  
        rd_ptr <= rd_ptr + 1;
        rd_data <= mem[rd_ptr[ptr_width-1:0]];
    end 
 end : mem_rd_wr 

assign count = wr_ptr - rd_ptr ; 
assign full  = (count == DEPTH)? 1 : 0;
assign empty = (count == 0)? 1 : 0 ; 

endmodule : sync_fifo

