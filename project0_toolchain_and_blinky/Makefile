SOURCE=blinky.v
TESTBENCH_SOURCE=blinky_tb.v
BITSTREAM=blinky.bit
TESTBENCH=test_bench
NETLIST=blinky.json
PACKAGE=CABGA381
LPF=ulx3s.lpf
TEXTCFG=blinky.config
BOARD=ulx3s
TOP=blinky
YOSYS_FLAGS=-top $(TOP) 

.PHONY: default load sim clean

default: $(BITSTREAM)

$(NETLIST): $(SOURCE)
	yosys -p "synth_ecp5 -top $(TOP); write_json $@" -l yosys.log $<

$(TEXTCFG): $(NETLIST) $(LPF)
	nextpnr-ecp5 --85k --speed 6 --package $(PACKAGE) --lpf $(LPF) --json $< --textcfg $@ --log nextpnr.log

$(BITSTREAM): $(TEXTCFG)
	ecppack --compress $< $@

load: $(BITSTREAM)
	openFPGALoader -b $(BOARD) $<


$(TESTBENCH): $(SOURCE) $(TESTBENCH_SOURCE)
	iverilog -o $@ $^

sim: $(TESTBENCH)
	vvp $(TESTBENCH)

clean:
	$(RM) $(BITSTREAM) $(TESTBENCH) $(TEXTCFG) $(NETLIST)

