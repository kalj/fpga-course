SOURCE=blinky.v
TESTBENCH_SOURCE=blinky_tb.v
BITSTREAM=blinky.bit
NETLIST=blinky.json
PACKAGE=CABGA381
LPF=ulx3s.lpf
TEXTCFG=blinky.config
BOARD=ulx3s
TOP=blinky
SIM_DIVISORS=1 2 3 4 5 6 7 8 13 17 23 32
YOSYS_LOG=yosys.log
NEXTPNR_LOG=nextpnr.log

.PHONY: default load sim clean

default: $(BITSTREAM)

$(NETLIST): $(SOURCE)
	yosys -p "synth_ecp5 -top $(TOP); write_json $@" -l $(YOSYS_LOG) $<

$(TEXTCFG): $(NETLIST) $(LPF)
	nextpnr-ecp5 --85k --speed 6 --package $(PACKAGE) --lpf $(LPF) --json $< --textcfg $@ --log $(NEXTPNR_LOG)

$(BITSTREAM): $(TEXTCFG)
	ecppack --compress $< $@

load: $(BITSTREAM)
	openFPGALoader -b $(BOARD) $<


sim: $(SOURCE) $(TESTBENCH_SOURCE)
	for d in $(SIM_DIVISORS) ; do \
		echo simulation with DIVISOR=$$d ; \
		iverilog -P test.DIVISOR=$$d -o test-$$d $^ ; \
		vvp test-$$d || exit 1 ; \
		rm test-$$d ; \
	done

clean:
	$(RM) $(BITSTREAM) $(TEXTCFG) $(NETLIST) $(NEXTPNR_LOG) $(YOSYS_LOG)
