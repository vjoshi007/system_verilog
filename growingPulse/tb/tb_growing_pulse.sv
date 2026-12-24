`timescale 1ns/1ps

module tb_growing_pulse;
    logic clk;
    logic resetn;
    logic pulse;

    growing_pulse dut (
        .clk(clk),
        .resetn(resetn),
        .pulse(pulse)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 1'b0;
        resetn = 1'b0;

        $dumpfile("growing_pulse.vcd");
        $dumpvars(0, tb_growing_pulse);

        repeat (3) @(posedge clk);
        #1;
        if (pulse !== 1'b0)
            $fatal(1, "pulse is not low after reset");

        @(negedge clk);
        resetn = 1'b1;

        repeat (20) begin
            @(posedge clk);
            #1;
            $display("time=%0t counter=%0d latch0=%0d latch1=%0d pulse=%b",
                     $time, dut.counter, dut.latch0, dut.latch1, pulse);
        end

        $display("Simulation complete");
        $finish;
    end
endmodule
