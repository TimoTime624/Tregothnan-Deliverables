

proc generate {drv_handle} {
	xdefine_include_file $drv_handle "xparameters.h" "Output_Controller" "NUM_INSTANCES" "DEVICE_ID"  "C_S_OUTPUT_AXI_BASEADDR" "C_S_OUTPUT_AXI_HIGHADDR"
}
