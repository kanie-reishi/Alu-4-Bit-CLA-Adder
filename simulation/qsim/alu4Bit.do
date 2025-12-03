onerror {quit -f}
vlib work
vlog -work work alu4Bit.vo
vlog -work work alu4Bit.vt
vsim -novopt -c -t 1ps -L cycloneii_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.alu4Bit_vlg_vec_tst
vcd file -direction alu4Bit.msim.vcd
vcd add -internal alu4Bit_vlg_vec_tst/*
vcd add -internal alu4Bit_vlg_vec_tst/i1/*
add wave /*
run -all
