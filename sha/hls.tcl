open_project sha_syn
source ../config.tcl

add_files sha_driver.c -cflags "-Dmain=chstone_main"
add_files -tb ../common/tb.c

set_top chstone_main

open_solution -reset solution
set_part $part_name
create_clock -period $period

if {$enable_csim} {
    csim_design
}
if {$enable_synth} {
    csynth_design
}
if {$enable_cosim} {
    cosim_design -rtl verilog
}
if {$enable_impl} {
    export_design -flow impl -rtl verilog -format ip_catalog
}
