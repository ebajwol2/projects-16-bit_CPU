# Makefile for 16-bit CPU Project

# Tools
IVERILOG = iverilog
VVP = vvp
GTKWAVE = gtkwave

# Directories
SRC_DIR = src
TB_DIR = tb
PROG_DIR = programs
SCRIPTS_DIR = scripts

# Source files
SOURCES = $(SRC_DIR)/alu.v \
          $(SRC_DIR)/regfile.v \
          $(SRC_DIR)/pc.v \
          $(SRC_DIR)/rom.v \
          $(SRC_DIR)/ram.v \
          $(SRC_DIR)/control_unit.v \
          $(SRC_DIR)/cpu.v

# Testbench
TB = $(TB_DIR)/cpu_tb.v

# Output files
VCD = cpu_tb.vcd
EXE = cpu_tb.vvp

.PHONY: all clean sim view assemble

all: assemble sim

# Assemble program
assemble:
	@echo "Assembling program..."
	@python3 $(SCRIPTS_DIR)/assemble.py $(PROG_DIR)/tetris.asm $(PROG_DIR)/program.hex || echo "Note: Using pre-assembled program.hex"

# Compile
compile: $(EXE)

$(EXE): $(SOURCES) $(TB)
	@echo "Compiling..."
	$(IVERILOG) -o $(EXE) $(SOURCES) $(TB)

# Simulate
sim: $(EXE)
	@echo "Running simulation..."
	$(VVP) $(EXE)

# View waveform
view: $(VCD)
	$(GTKWAVE) $(VCD) &

# Clean
clean:
	rm -f $(EXE) $(VCD) *.vcd
	@echo "Cleaned build files"

# Help
help:
	@echo "Available targets:"
	@echo "  all      - Assemble and simulate"
	@echo "  assemble - Assemble assembly program"
	@echo "  compile  - Compile Verilog sources"
	@echo "  sim      - Run simulation"
	@echo "  view     - View waveform"
	@echo "  clean    - Remove build files"

