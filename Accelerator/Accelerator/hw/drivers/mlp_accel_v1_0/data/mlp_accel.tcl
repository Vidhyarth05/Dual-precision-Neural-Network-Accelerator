

proc generate {drv_handle} {
	xdefine_include_file $drv_handle "xparameters.h" "mlp_accel" "NUM_INSTANCES" "DEVICE_ID"  "C_mlp_accel_BASEADDR" "C_mlp_accel_HIGHADDR"
}
