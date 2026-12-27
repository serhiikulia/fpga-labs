
TOP      := top
DEVICE   := GW1NR-LV9QN88PC6/I5
FAMILY   := GW1N-9C
BOARD    := tangnano9k
BUILD    := build
FREQ     := 27
SOURCES  := top.v logic_gates.v
CST      := tangnano9k.cst

.PHONY: all load flash lint sim wave clean detect

all: $(BUILD)/$(TOP).fs

$(BUILD):
	mkdir -p $(BUILD)

$(BUILD)/$(TOP).json: $(SOURCES) | $(BUILD)
	yosys -p "read_verilog -sv $(SOURCES); synth_gowin -top $(TOP) -json $@"

$(BUILD)/pnr.json: $(BUILD)/$(TOP).json $(CST)
	nextpnr-himbaechel \
		--device $(DEVICE) \
		--vopt family=$(FAMILY) \
		--vopt cst=$(CST) \
		--freq $(FREQ) \
		--json $< \
		--write $@

$(BUILD)/$(TOP).fs: $(BUILD)/pnr.json
	gowin_pack -d $(FAMILY) -o $@ $<

load: all
	openFPGALoader -b $(BOARD) $(BUILD)/$(TOP).fs

flash: all
	openFPGALoader -b $(BOARD) -f $(BUILD)/$(TOP).fs

detect:
	openFPGALoader -b $(BOARD) --detect

lint:
	verilator --lint-only -Wall $(SOURCES)

sim: | $(BUILD)
	iverilog -g2012 -s logic_gates_tb -o $(BUILD)/sim $(SOURCES) logic_gates_tb.v
	vvp $(BUILD)/sim

wave:
	gtkwave $(BUILD)/logic_gates.vcd

clean:
	rm -rf $(BUILD)
