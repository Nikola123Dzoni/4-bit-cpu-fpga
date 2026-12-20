onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -divider "Clock and Reset"
add wave -noupdate /testbench_cpu/clk
add wave -noupdate /testbench_cpu/rst_n

add wave -divider "Control Unit"
add wave -noupdate /testbench_cpu/cpu_inst/control_unit_inst/state_reg
add wave -noupdate /testbench_cpu/cpu_inst/opcode
add wave -noupdate /testbench_cpu/cpu_inst/mode

add wave -divider "Control Signals"
add wave -noupdate /testbench_cpu/cpu_inst/ir_ld
add wave -noupdate /testbench_cpu/cpu_inst/pc_ld
add wave -noupdate /testbench_cpu/cpu_inst/pc_inc
add wave -noupdate /testbench_cpu/cpu_inst/mar_ld
add wave -noupdate /testbench_cpu/cpu_inst/acc_ld
add wave -noupdate /testbench_cpu/cpu_inst/psw_ld

add wave -divider "Registers"
add wave -noupdate -radix unsigned /testbench_cpu/cpu_inst/pc_out
add wave -noupdate -radix hexadecimal /testbench_cpu/cpu_inst/ir_out
add wave -noupdate -radix unsigned /testbench_cpu/cpu_inst/mar_out
add wave -noupdate -radix unsigned /testbench_cpu/cpu_inst/acc_out
add wave -noupdate -radix binary /testbench_cpu/cpu_inst/psw_out

add wave -divider "Multiplexers"
add wave -noupdate /testbench_cpu/cpu_inst/addr_mx_select
add wave -noupdate /testbench_cpu/cpu_inst/op_mx_select

add wave -divider "ALU"
add wave -noupdate /testbench_cpu/cpu_inst/alu_oc
add wave -noupdate -radix unsigned /testbench_cpu/cpu_inst/alu_a
add wave -noupdate -radix unsigned /testbench_cpu/cpu_inst/alu_b
add wave -noupdate -radix unsigned /testbench_cpu/cpu_inst/alu_f
add wave -noupdate -radix binary /testbench_cpu/cpu_inst/alu_flags

add wave -divider "Memory"
add wave -noupdate /testbench_cpu/cpu_inst/mem_we
add wave -noupdate -radix unsigned /testbench_cpu/cpu_inst/mem_addr
add wave -noupdate -radix hexadecimal /testbench_cpu/cpu_inst/mem_data
add wave -noupdate -radix hexadecimal /testbench_cpu/cpu_inst/mem_out
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 0
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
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
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {200 ps}
