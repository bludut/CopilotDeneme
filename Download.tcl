# Vivado TCL script to program FPGA with MCS file
# User can change chain_index and mcs_file variables

set chain_index 1         ;# FPGA chain index (0, 1, 2, ...)
set mcs_file "path/to/your/file.mcs"

open_hw
connect_hw_server
open_hw_target

# Select FPGA by chain index
set fpga [lindex [get_hw_devices] $chain_index]
current_hw_device $fpga

# Refresh device
refresh_hw_device -update_hw_probes false $fpga

# Create config memory and load MCS file
create_hw_cfgmem -hw_device $fpga [lindex [get_cfgmem_parts] 0]
set_property PROGRAM.FILE $mcs_file [get_property CFGMEM $fpga]
program_hw_cfgmem -hw_cfgmem [get_property CFGMEM $fpga]

close_hw
