quit -sim

vlib work

vlog *.v

vsim work.tb_top_clock

add wave -position insertpoint sim:/tb_top_clock

run -all

wave zoom full