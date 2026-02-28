iverilog -g2012 -o sim/sim rtl/synchro_single_bit.sv tb/synchro_single_bit_tb.sv
vvp sim/sim
gtkwave dump.vcd &disown
