

module growing_pulse (
    input  logic clk,
    input  logic resetn,
    output logic pulse
);

    logic [31:0] counter;
    logic [31:0] threshold;

    logic        second_match;
    logic        strt_pntr;

    logic [31:0] counter_inc;
    logic        match;

    // Shared incrementer and comparator
    assign counter_inc = counter + 1'b1;
    assign match       = (counter == threshold);

    always_ff @(posedge clk) begin

        if (!resetn) begin
            counter     <= '0;
            threshold   <= '0;
            second_match <= 1'b0;
            strt_pntr   <= 1'b0;
            pulse       <= 1'b0;
        end

        else begin

            strt_pntr <= 1'b1;

            if (match) begin

                counter <= '0;

                if (strt_pntr) begin

                    pulse <= ~pulse;

                    if (second_match) begin
                        threshold    <= counter_inc;
                        second_match <= 1'b0;
                    end
                    else begin
                        second_match <= 1'b1;
                    end

                end

            end
            else begin
                counter <= counter_inc;
            end

        end

    end

endmodule
