SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c
.DEFAULT_GOAL := help

TOP       ?= top
TB        ?= tb_top
CST       ?= constraints/tangnano9k.cst
DEVICE    ?= GW1NR-LV9QN88PC6/I5
FAMILY    ?= GW1N-9C
BOARD     ?= tangnano9k
FREQ      ?= 27

YOSYS     ?= yosys
NEXTPNR   ?= nextpnr-himbaechel
PACK      ?= gowin_pack
LOADER    ?= openFPGALoader
IVERILOG  ?= iverilog
VVP       ?= vvp
GTKWAVE   ?= gtkwave
DOT       ?= dot

RTL       ?= $(sort $(wildcard rtl/*.v rtl/*.sv))
TB_FILE   ?= tb/$(TB).v
BUILD     := build
OUT       := $(BUILD)/$(TOP)
SIM_OUT   := $(BUILD)/sim/$(TB)

.PHONY: help doctor sim wave synth stat schematic pnr bitstream flash detect clean

help:
	@printf '%s\n' \
	  'Tang Nano 9K FPGA project' \
	  '  make doctor     check tool availability' \
	  '  make sim        run testbench (TB=tb_top by default)' \
	  '  make wave       simulate and open GTKWave' \
	  '  make synth      synthesize RTL for Gowin' \
	  '  make stat       synthesize and show resource counts' \
	  '  make schematic  synthesize and generate SVG' \
	  '  make pnr        synthesize and place/route' \
	  '  make bitstream  build .fs bitstream' \
	  '  make flash      load bitstream into FPGA SRAM' \
	  '  make detect     detect attached FPGA over JTAG' \
	  '  make clean      remove generated build directory' \
	  '  Overrides: TOP=module TB=tb_module TB_FILE=path CST=path RTL="..."'

doctor:
	@missing=0; for tool in "$(YOSYS)" "$(NEXTPNR)" "$(PACK)" "$(LOADER)" "$(IVERILOG)" "$(VVP)" "$(GTKWAVE)" "$(DOT)"; do \
	  if command -v "$$tool" >/dev/null; then printf 'OK      %s\n' "$$tool"; \
	  else printf 'MISSING %s\n' "$$tool"; missing=1; fi; \
	done; exit $$missing

sim:
	@mkdir -p "$(SIM_OUT)"
	$(IVERILOG) -g2012 -Irtl -s $(TB) -o "$(SIM_OUT)/sim" $(RTL) "$(TB_FILE)"
	@rm -f -- "$(SIM_OUT)/wave.vcd"
	$(VVP) "$(SIM_OUT)/sim" +VCD="$(SIM_OUT)/wave.vcd" | tee "$(SIM_OUT)/sim.log"

wave: sim
	@test -f "$(SIM_OUT)/wave.vcd" || { echo 'Testbench must write the VCD using +VCD=...'; exit 1; }
	$(GTKWAVE) "$(SIM_OUT)/wave.vcd"

synth:
	@mkdir -p "$(OUT)"
	$(YOSYS) -l "$(OUT)/synth.log" -p 'read_verilog -sv -Irtl $(RTL); synth_gowin -top $(TOP) -json $(OUT)/synth.json; stat'

stat: synth
	@printf "\nStatistics are printed above and saved in %s\n" "$(OUT)/synth.log"

schematic: synth
	$(YOSYS) -p 'read_json $(OUT)/synth.json; show -format dot -prefix $(OUT)/schematic $(TOP)'
	$(DOT) -Tsvg "$(OUT)/schematic.dot" -o "$(OUT)/schematic.svg"

pnr: synth
	$(NEXTPNR) --json "$(OUT)/synth.json" --write "$(OUT)/pnr.json" \
	  --device "$(DEVICE)" --vopt "family=$(FAMILY)" --vopt "cst=$(CST)" \
	  --freq "$(FREQ)" 2>&1 | tee "$(OUT)/pnr.log"

bitstream: pnr
	$(PACK) -d "$(FAMILY)" -o "$(OUT)/$(TOP).fs" "$(OUT)/pnr.json"

flash: bitstream
	$(LOADER) -b "$(BOARD)" "$(OUT)/$(TOP).fs"

detect:
	$(LOADER) -b "$(BOARD)" --detect

clean:
	rm -rf -- build
