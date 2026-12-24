Name = growing_pulse
TOP  = tb_growing_pulse

RTL  = rtl/$(Name).sv
TB   = tb/$(TOP).sv

BUILD = sim/obj_dir

all:  compile run wave

compile:
	verilator --binary --timing --trace-vcd -Wall \
	--top-module $(TOP) \
	--Mdir $(BUILD) \
	$(RTL) $(TB)

run:
	./$(BUILD)/V$(TOP)

wave:
	gtkwave ./$(Name).vcd

clean:
	rm -rf $(BUILD) ./$(Name).vcd
