# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct E:\Sixth_Semester\OPENLAB\Accelerator\Accelerator\platform.tcl
# 
# OR launch xsct and run below command.
# source E:\Sixth_Semester\OPENLAB\Accelerator\Accelerator\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {Accelerator}\
-hw {E:\Sixth_Semester\OPENLAB\mlp_accel_vivado\Accelerator_V2.xsa}\
-proc {ps7_cortexa9_0} -os {standalone} -out {E:/Sixth_Semester/OPENLAB/Accelerator}

platform write
platform generate -domains 
platform generate
platform clean
platform generate
platform clean
platform generate
platform active {Accelerator}
platform config -updatehw {E:/Sixth_Semester/OPENLAB/mlp_accel_vivado/Accelerator_V2.xsa}
platform config -updatehw {E:/Sixth_Semester/OPENLAB/mlp_accel_vivado/Accelerator_V2.xsa}
platform clean
platform generate
platform clean
platform generate
platform active {Accelerator}
platform config -updatehw {E:/Sixth_Semester/OPENLAB/mlp_accel_vivado/Accelerator_V2.xsa}
platform clean
platform clean
platform generate
platform clean
platform generate
platform clean
platform generate
platform config -updatehw {E:/Sixth_Semester/OPENLAB/mlp_accel_vivado/Accelerator_V2.xsa}
platform clean
platform clean
platform generate
platform clean
platform generate
platform clean
platform generate
platform clean
platform generate
platform active {Accelerator}
platform config -desc {Accelerator}
platform write
platform config -updatehw {E:/Sixth_Semester/OPENLAB/mlp_accel_vivado/Accelerator_V2.xsa}
platform active {Accelerator}
platform config -updatehw {E:/Sixth_Semester/OPENLAB/mlp_accel_vivado/Accelerator_V2.xsa}
platform clean
platform generate
platform clean
platform generate
platform active {Accelerator}
platform config -updatehw {E:/Sixth_Semester/OPENLAB/mlp_accel_vivado/Accelerator_V2.xsa}
platform clean
platform generate
platform clean
platform generate
platform active {Accelerator}
platform config -updatehw {E:/Sixth_Semester/OPENLAB/mlp_accel_vivado/Accelerator_V2.xsa}
platform clean
platform clean
platform generate
platform clean
platform generate
