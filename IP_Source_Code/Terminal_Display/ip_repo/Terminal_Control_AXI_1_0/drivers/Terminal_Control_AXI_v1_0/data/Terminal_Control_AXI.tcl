

proc generate {drv_handle} {
	xdefine_include_file $drv_handle "xparameters.h" "Terminal_Control_AXI" "NUM_INSTANCES" "DEVICE_ID"  "C_Terminal_Controls_AXI_BASEADDR" "C_Terminal_Controls_AXI_HIGHADDR"
}
