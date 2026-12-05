transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -vlog01compat -work work +incdir+C:/Users/irnpf/Desktop/P3 {C:/Users/irnpf/Desktop/P3/counter.v}
vlog -vlog01compat -work work +incdir+C:/Users/irnpf/Desktop/P3 {C:/Users/irnpf/Desktop/P3/FSM_light.v}
vlog -vlog01compat -work work +incdir+C:/Users/irnpf/Desktop/P3 {C:/Users/irnpf/Desktop/P3/FSM_speed.v}
vlog -vlog01compat -work work +incdir+C:/Users/irnpf/Desktop/P3 {C:/Users/irnpf/Desktop/P3/counter_variable.v}
vlog -vlog01compat -work work +incdir+C:/Users/irnpf/Desktop/P3 {C:/Users/irnpf/Desktop/P3/luces_speed.v}

vlog -vlog01compat -work work +incdir+C:/Users/irnpf/Desktop/P3 {C:/Users/irnpf/Desktop/P3/tb_luces_speed.v}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cycloneive_ver -L rtl_work -L work -voptargs="+acc"  tb_luces_speed

add wave *
view structure
view signals
run -all
