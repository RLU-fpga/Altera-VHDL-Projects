onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group {Tick test} /tb_i2c_tick_gen/u_dut/CLOCK_50M
add wave -noupdate -expand -group {Tick test} /tb_i2c_tick_gen/u_dut/RESET
add wave -noupdate -expand -group {Tick test} /tb_i2c_tick_gen/u_dut/I2C_BUS_ACTIVE
add wave -noupdate -expand -group {Tick test} /tb_i2c_tick_gen/u_dut/I2C_TICK_OUT
add wave -noupdate -expand -group {Tick test} -radix decimal /tb_i2c_tick_gen/u_dut/I2C_TICK_COUNTER
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {3195 ns} 0} {{Cursor 2} {0 ns} 0} {{Cursor 3} {8321 ns} 0}
quietly wave cursor active 2
configure wave -namecolwidth 150
configure wave -valuecolwidth 49
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ns} {32966 ns}
