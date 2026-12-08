# Project 0: Toolchain and blinky

**Board:** ULX3S (revision v3.0.x) with an ECP5 LFE5U-85F, package CABGA381

## Goal
Go from Verilog source to a blinking board with the open toolchain. Derive every pin assignment yourself from the schematic, and simulate the design before it touches hardware.

## What's new
An FPGA design has three parts:
- **The logic:** your Verilog.
- **The constraints:** which logical port goes to which physical pin, and with which electrical standard. For the ECP5 these go in an `.lpf` file.
- **The build flow** that turns them into a bitstream:
  1. **yosys:** synthesis, from Verilog to a netlist of FPGA primitives (LUTs, flip-flops, ...)
  2. **nextpnr-ecp5:** place and route, putting those primitives on the chip and connecting them
  3. **ecppack:** writes the bitstream
  4. **openFPGALoader:** loads it onto the board

For simulation, **Icarus Verilog** runs a *testbench*: a Verilog module that isn't synthesized, but drives your design's inputs, checks its outputs and writes a waveform file. You inspect the waveforms in **GTKWave**.

## Tasks
1. **Identify your hardware.**
   - The FPGA marking reads something like `LFE5U-85F-6BG381C`. The digit after `85F-` is the speed grade; note it.
   - Find the board revision printed on the PCB.
2. **Install the tools:** `nextpnr-ecp5`, `fpga-trellis` (provides `ecppack`), `iverilog` and `gtkwave`. You already have yosys and openFPGALoader. Check that each one runs.
3. **Find your pins in the schematic:**
   - the main clock oscillator: its frequency and FPGA pin
   - the 8 user LEDs
   - one push button

   For each LED and button, work out whether it's active high or active low. Write the assignments into your own `ulx3s.lpf`.
4. **Write a module** that divides the clock down so that:
   - `led[0]` toggles at about 1 Hz
   - the 8 LEDs together show a binary count

   Make the division a `parameter`.
5. **Write a testbench** that:
   - instantiates your module with a *small* division value, so simulation finishes quickly
   - dumps a VCD waveform file
   - checks automatically that the LEDs toggle after the expected number of clock cycles, and prints `PASS` or `FAIL`
6. **Build and load** it onto the board. For nextpnr, the 85F needs `--85k --package CABGA381 --speed <your speed grade>`.

## Acceptance criteria
- [ ] The testbench prints `PASS`, and you've looked at the waveform in GTKWave.
- [ ] The LEDs count on the board, with `led[0]` at roughly 1 Hz.
- [ ] You can answer:
  - How many LUTs and flip-flops did your design use (from the yosys or nextpnr log)?
  - What maximum clock frequency did nextpnr report?
  - Why does the testbench use a smaller division value than the real design?

## References
- **ULX3S schematic:** the `emard/ulx3s` repository on GitHub has schematics per board revision. Pick yours. This is your main source for this project.
- **ECP5 and ECP5-5G Family Data Sheet** (Lattice, FPGA-DS-02012): skim the architecture overview and the sections on I/O banks and the `sysIO` buffer standards, to understand what `IO_TYPE=LVCMOS33` means.
- **LPF syntax:** the Project Trellis and nextpnr-ecp5 documentation describe which LPF commands nextpnr understands (`LOCATE COMP`, `IOBUF PORT`, `FREQUENCY PORT`).
- **nextpnr-ecp5:** `nextpnr-ecp5 --help` lists the device, package and speed flags.
- **Icarus Verilog documentation:** `$dumpfile`, `$dumpvars`, `$display` and `$finish`.
- **Verilog language reference:** the IEEE 1800 SystemVerilog standard is free through the IEEE GET program and covers Verilog too. Use it as a reference, not to read front to back.

The ULX3S repositories also contain a ready-made LPF file. **Don't open it until your design works.** Afterwards, compare it with yours, and look at what's different and why.

## Stretch goals
- Make a button reset the counter. Think about what happens when the button changes at an arbitrary moment relative to the clock. That's the topic of Project 1, so for now just notice it.
- Write a Makefile with separate targets for simulation, build and programming.

## When you're done or stuck
Send your code and your answers to the questions above for review. When stuck, ask for a hint: you'll get the smallest one that unblocks you.
