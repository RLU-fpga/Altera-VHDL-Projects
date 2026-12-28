if {![file exists work]} { vlib work }
quit -sim

vcom -2008 ../rtl/spi_top.vhd
vcom -2008 ../tb/tb_spi_top.vhd

vsim -voptargs="+acc" work.tb_spi_top
catch { add wave -r /* }
run 10 us