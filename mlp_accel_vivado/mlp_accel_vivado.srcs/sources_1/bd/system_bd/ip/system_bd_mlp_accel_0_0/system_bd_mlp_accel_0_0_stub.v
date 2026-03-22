// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Fri Feb 20 02:38:15 2026
// Host        : ASUS running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               e:/Sixth_Semester/OPENLAB/mlp_accel_vivado/mlp_accel_vivado.srcs/sources_1/bd/system_bd/ip/system_bd_mlp_accel_0_0/system_bd_mlp_accel_0_0_stub.v
// Design      : system_bd_mlp_accel_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "mlp_accel_v1_0,Vivado 2022.2" *)
module system_bd_mlp_accel_0_0(ps_bram_clk, ps_bram_rst, ps_bram_en, 
  ps_bram_we, ps_bram_addr, ps_bram_din, bram_clk, bram_rst, bram_en, bram_we, bram_addr, 
  bram_wrdata, bram_rddata, mlp_accel_aclk, mlp_accel_aresetn, mlp_accel_awaddr, 
  mlp_accel_awprot, mlp_accel_awvalid, mlp_accel_awready, mlp_accel_wdata, mlp_accel_wstrb, 
  mlp_accel_wvalid, mlp_accel_wready, mlp_accel_bresp, mlp_accel_bvalid, mlp_accel_bready, 
  mlp_accel_araddr, mlp_accel_arprot, mlp_accel_arvalid, mlp_accel_arready, 
  mlp_accel_rdata, mlp_accel_rresp, mlp_accel_rvalid, mlp_accel_rready)
/* synthesis syn_black_box black_box_pad_pin="ps_bram_clk,ps_bram_rst,ps_bram_en,ps_bram_we[3:0],ps_bram_addr[31:0],ps_bram_din[31:0],bram_clk,bram_rst,bram_en,bram_we[3:0],bram_addr[31:0],bram_wrdata[31:0],bram_rddata[31:0],mlp_accel_aclk,mlp_accel_aresetn,mlp_accel_awaddr[3:0],mlp_accel_awprot[2:0],mlp_accel_awvalid,mlp_accel_awready,mlp_accel_wdata[31:0],mlp_accel_wstrb[3:0],mlp_accel_wvalid,mlp_accel_wready,mlp_accel_bresp[1:0],mlp_accel_bvalid,mlp_accel_bready,mlp_accel_araddr[3:0],mlp_accel_arprot[2:0],mlp_accel_arvalid,mlp_accel_arready,mlp_accel_rdata[31:0],mlp_accel_rresp[1:0],mlp_accel_rvalid,mlp_accel_rready" */;
  input ps_bram_clk;
  input ps_bram_rst;
  input ps_bram_en;
  input [3:0]ps_bram_we;
  input [31:0]ps_bram_addr;
  input [31:0]ps_bram_din;
  output bram_clk;
  output bram_rst;
  output bram_en;
  output [3:0]bram_we;
  output [31:0]bram_addr;
  output [31:0]bram_wrdata;
  input [31:0]bram_rddata;
  input mlp_accel_aclk;
  input mlp_accel_aresetn;
  input [3:0]mlp_accel_awaddr;
  input [2:0]mlp_accel_awprot;
  input mlp_accel_awvalid;
  output mlp_accel_awready;
  input [31:0]mlp_accel_wdata;
  input [3:0]mlp_accel_wstrb;
  input mlp_accel_wvalid;
  output mlp_accel_wready;
  output [1:0]mlp_accel_bresp;
  output mlp_accel_bvalid;
  input mlp_accel_bready;
  input [3:0]mlp_accel_araddr;
  input [2:0]mlp_accel_arprot;
  input mlp_accel_arvalid;
  output mlp_accel_arready;
  output [31:0]mlp_accel_rdata;
  output [1:0]mlp_accel_rresp;
  output mlp_accel_rvalid;
  input mlp_accel_rready;
endmodule
