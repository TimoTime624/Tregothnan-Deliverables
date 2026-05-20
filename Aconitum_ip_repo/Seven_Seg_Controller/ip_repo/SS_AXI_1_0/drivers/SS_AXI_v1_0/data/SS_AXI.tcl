

proc generate {drv_handle} {
	xdefine_include_file $drv_handle "xparameters.h" "SS_AXI" "NUM_INSTANCES" "DEVICE_ID"  "C_SS_AXI_BASEADDR" "C_SS_AXI_HIGHADDR"
}
