-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Fri Feb 20 02:38:15 2026
-- Host        : ASUS running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               e:/Sixth_Semester/OPENLAB/mlp_accel_vivado/mlp_accel_vivado.srcs/sources_1/bd/system_bd/ip/system_bd_mlp_accel_0_0/system_bd_mlp_accel_0_0_stub.vhdl
-- Design      : system_bd_mlp_accel_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity system_bd_mlp_accel_0_0 is
  Port ( 
    ps_bram_clk : in STD_LOGIC;
    ps_bram_rst : in STD_LOGIC;
    ps_bram_en : in STD_LOGIC;
    ps_bram_we : in STD_LOGIC_VECTOR ( 3 downto 0 );
    ps_bram_addr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ps_bram_din : in STD_LOGIC_VECTOR ( 31 downto 0 );
    bram_clk : out STD_LOGIC;
    bram_rst : out STD_LOGIC;
    bram_en : out STD_LOGIC;
    bram_we : out STD_LOGIC_VECTOR ( 3 downto 0 );
    bram_addr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    bram_wrdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    bram_rddata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    mlp_accel_aclk : in STD_LOGIC;
    mlp_accel_aresetn : in STD_LOGIC;
    mlp_accel_awaddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    mlp_accel_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    mlp_accel_awvalid : in STD_LOGIC;
    mlp_accel_awready : out STD_LOGIC;
    mlp_accel_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    mlp_accel_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    mlp_accel_wvalid : in STD_LOGIC;
    mlp_accel_wready : out STD_LOGIC;
    mlp_accel_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    mlp_accel_bvalid : out STD_LOGIC;
    mlp_accel_bready : in STD_LOGIC;
    mlp_accel_araddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    mlp_accel_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    mlp_accel_arvalid : in STD_LOGIC;
    mlp_accel_arready : out STD_LOGIC;
    mlp_accel_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    mlp_accel_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    mlp_accel_rvalid : out STD_LOGIC;
    mlp_accel_rready : in STD_LOGIC
  );

end system_bd_mlp_accel_0_0;

architecture stub of system_bd_mlp_accel_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "ps_bram_clk,ps_bram_rst,ps_bram_en,ps_bram_we[3:0],ps_bram_addr[31:0],ps_bram_din[31:0],bram_clk,bram_rst,bram_en,bram_we[3:0],bram_addr[31:0],bram_wrdata[31:0],bram_rddata[31:0],mlp_accel_aclk,mlp_accel_aresetn,mlp_accel_awaddr[3:0],mlp_accel_awprot[2:0],mlp_accel_awvalid,mlp_accel_awready,mlp_accel_wdata[31:0],mlp_accel_wstrb[3:0],mlp_accel_wvalid,mlp_accel_wready,mlp_accel_bresp[1:0],mlp_accel_bvalid,mlp_accel_bready,mlp_accel_araddr[3:0],mlp_accel_arprot[2:0],mlp_accel_arvalid,mlp_accel_arready,mlp_accel_rdata[31:0],mlp_accel_rresp[1:0],mlp_accel_rvalid,mlp_accel_rready";
attribute x_core_info : string;
attribute x_core_info of stub : architecture is "mlp_accel_v1_0,Vivado 2022.2";
begin
end;
