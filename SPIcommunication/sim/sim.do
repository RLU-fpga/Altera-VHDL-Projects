if {![file exists work]} { vlib work }
quit -sim

vcom -2008 ../rtl/spi_master.vhd
vcom -2008 ../rtl/tb_spi_master.vhd

vsim -voptargs="+acc" work.tb_spi_master
catch { add wave -r /* }
run 1 us