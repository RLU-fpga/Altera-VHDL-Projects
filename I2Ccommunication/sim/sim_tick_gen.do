if {![file exists work]} {vlib work}
quit -sim

vcom -2008 ../rtl/i2c_tick_gen.vhd
vcom -2008 ../tb/tb_i2c_tick_gen.vhd

vsim -voptargs="+acc" work.tb_i2c_tick_gen
catch { add wave -r /* }
run 1 ms