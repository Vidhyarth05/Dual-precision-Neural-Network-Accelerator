-- (c) Copyright 1995-2026 Xilinx, Inc. All rights reserved.
-- 
-- This file contains confidential and proprietary information
-- of Xilinx, Inc. and is protected under U.S. and
-- international copyright and other intellectual property
-- laws.
-- 
-- DISCLAIMER
-- This disclaimer is not a license and does not grant any
-- rights to the materials distributed herewith. Except as
-- otherwise provided in a valid license issued to you by
-- Xilinx, and to the maximum extent permitted by applicable
-- law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
-- WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
-- AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
-- BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
-- INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
-- (2) Xilinx shall not be liable (whether in contract or tort,
-- including negligence, or under any other theory of
-- liability) for any loss or damage of any kind or nature
-- related to, arising under or in connection with these
-- materials, including for any direct, or any indirect,
-- special, incidental, or consequential loss or damage
-- (including loss of data, profits, goodwill, or any type of
-- loss or damage suffered as a result of any action brought
-- by a third party) even if such damage or loss was
-- reasonably foreseeable or Xilinx had been advised of the
-- possibility of the same.
-- 
-- CRITICAL APPLICATIONS
-- Xilinx products are not designed or intended to be fail-
-- safe, or for use in any application requiring fail-safe
-- performance, such as life-support or safety devices or
-- systems, Class III medical devices, nuclear facilities,
-- applications related to the deployment of airbags, or any
-- other applications that could lead to death, personal
-- injury, or severe property or environmental damage
-- (individually and collectively, "Critical
-- Applications"). Customer assumes the sole risk and
-- liability of any use of Xilinx products in Critical
-- Applications, subject only to applicable laws and
-- regulations governing limitations on product liability.
-- 
-- THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
-- PART OF THIS FILE AT ALL TIMES.
-- 
-- DO NOT MODIFY THIS FILE.

-- IP VLNV: xilinx.com:user:mlp_accel:1.0
-- IP Revision: 37

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY system_bd_mlp_accel_0_0 IS
  PORT (
    ps_bram_clk : IN STD_LOGIC;
    ps_bram_rst : IN STD_LOGIC;
    ps_bram_en : IN STD_LOGIC;
    ps_bram_we : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    ps_bram_addr : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    ps_bram_din : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    bram_clk : OUT STD_LOGIC;
    bram_rst : OUT STD_LOGIC;
    bram_en : OUT STD_LOGIC;
    bram_we : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    bram_addr : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    bram_wrdata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    bram_rddata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    mlp_accel_aclk : IN STD_LOGIC;
    mlp_accel_aresetn : IN STD_LOGIC;
    mlp_accel_awaddr : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    mlp_accel_awprot : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    mlp_accel_awvalid : IN STD_LOGIC;
    mlp_accel_awready : OUT STD_LOGIC;
    mlp_accel_wdata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    mlp_accel_wstrb : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    mlp_accel_wvalid : IN STD_LOGIC;
    mlp_accel_wready : OUT STD_LOGIC;
    mlp_accel_bresp : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    mlp_accel_bvalid : OUT STD_LOGIC;
    mlp_accel_bready : IN STD_LOGIC;
    mlp_accel_araddr : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    mlp_accel_arprot : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    mlp_accel_arvalid : IN STD_LOGIC;
    mlp_accel_arready : OUT STD_LOGIC;
    mlp_accel_rdata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    mlp_accel_rresp : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    mlp_accel_rvalid : OUT STD_LOGIC;
    mlp_accel_rready : IN STD_LOGIC
  );
END system_bd_mlp_accel_0_0;

ARCHITECTURE system_bd_mlp_accel_0_0_arch OF system_bd_mlp_accel_0_0 IS
  ATTRIBUTE DowngradeIPIdentifiedWarnings : STRING;
  ATTRIBUTE DowngradeIPIdentifiedWarnings OF system_bd_mlp_accel_0_0_arch: ARCHITECTURE IS "yes";
  COMPONENT mlp_accel_v1_0 IS
    GENERIC (
      C_mlp_accel_DATA_WIDTH : INTEGER;
      C_mlp_accel_ADDR_WIDTH : INTEGER
    );
    PORT (
      ps_bram_clk : IN STD_LOGIC;
      ps_bram_rst : IN STD_LOGIC;
      ps_bram_en : IN STD_LOGIC;
      ps_bram_we : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
      ps_bram_addr : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
      ps_bram_din : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
      bram_clk : OUT STD_LOGIC;
      bram_rst : OUT STD_LOGIC;
      bram_en : OUT STD_LOGIC;
      bram_we : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
      bram_addr : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
      bram_wrdata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
      bram_rddata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
      mlp_accel_aclk : IN STD_LOGIC;
      mlp_accel_aresetn : IN STD_LOGIC;
      mlp_accel_awaddr : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
      mlp_accel_awprot : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
      mlp_accel_awvalid : IN STD_LOGIC;
      mlp_accel_awready : OUT STD_LOGIC;
      mlp_accel_wdata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
      mlp_accel_wstrb : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
      mlp_accel_wvalid : IN STD_LOGIC;
      mlp_accel_wready : OUT STD_LOGIC;
      mlp_accel_bresp : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
      mlp_accel_bvalid : OUT STD_LOGIC;
      mlp_accel_bready : IN STD_LOGIC;
      mlp_accel_araddr : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
      mlp_accel_arprot : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
      mlp_accel_arvalid : IN STD_LOGIC;
      mlp_accel_arready : OUT STD_LOGIC;
      mlp_accel_rdata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
      mlp_accel_rresp : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
      mlp_accel_rvalid : OUT STD_LOGIC;
      mlp_accel_rready : IN STD_LOGIC
    );
  END COMPONENT mlp_accel_v1_0;
  ATTRIBUTE X_CORE_INFO : STRING;
  ATTRIBUTE X_CORE_INFO OF system_bd_mlp_accel_0_0_arch: ARCHITECTURE IS "mlp_accel_v1_0,Vivado 2022.2";
  ATTRIBUTE CHECK_LICENSE_TYPE : STRING;
  ATTRIBUTE CHECK_LICENSE_TYPE OF system_bd_mlp_accel_0_0_arch : ARCHITECTURE IS "system_bd_mlp_accel_0_0,mlp_accel_v1_0,{}";
  ATTRIBUTE CORE_GENERATION_INFO : STRING;
  ATTRIBUTE CORE_GENERATION_INFO OF system_bd_mlp_accel_0_0_arch: ARCHITECTURE IS "system_bd_mlp_accel_0_0,mlp_accel_v1_0,{x_ipProduct=Vivado 2022.2,x_ipVendor=xilinx.com,x_ipLibrary=user,x_ipName=mlp_accel,x_ipVersion=1.0,x_ipCoreRevision=37,x_ipLanguage=VHDL,x_ipSimLanguage=VHDL,C_mlp_accel_DATA_WIDTH=32,C_mlp_accel_ADDR_WIDTH=4}";
  ATTRIBUTE X_INTERFACE_INFO : STRING;
  ATTRIBUTE X_INTERFACE_PARAMETER : STRING;
  ATTRIBUTE X_INTERFACE_PARAMETER OF bram_clk: SIGNAL IS "XIL_INTERFACENAME bram_clk, ASSOCIATED_RESET bram_rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN system_bd_mlp_accel_0_0_bram_clk, INSERT_VIP 0";
  ATTRIBUTE X_INTERFACE_INFO OF bram_clk: SIGNAL IS "xilinx.com:signal:clock:1.0 bram_clk CLK";
  ATTRIBUTE X_INTERFACE_PARAMETER OF bram_rst: SIGNAL IS "XIL_INTERFACENAME bram_rst, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  ATTRIBUTE X_INTERFACE_INFO OF bram_rst: SIGNAL IS "xilinx.com:signal:reset:1.0 bram_rst RST";
  ATTRIBUTE X_INTERFACE_PARAMETER OF mlp_accel_aclk: SIGNAL IS "XIL_INTERFACENAME mlp_accel_CLK, ASSOCIATED_BUSIF mlp_accel, ASSOCIATED_RESET mlp_accel_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0, XIL_INTERFACENAME mlp_accel_aclk, ASSOCIATED_RESET mlp_accel_RST, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN system_bd_processing_system7_0_0_FCLK_CLK0, ASSOCIATED_BUSIF mlp_accel, INSERT_VIP 0";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_aclk: SIGNAL IS "xilinx.com:signal:clock:1.0 mlp_accel_CLK CLK, xilinx.com:signal:clock:1.0 mlp_accel_aclk CLK";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_araddr: SIGNAL IS "xilinx.com:interface:aximm:1.0 mlp_accel ARADDR";
  ATTRIBUTE X_INTERFACE_PARAMETER OF mlp_accel_aresetn: SIGNAL IS "XIL_INTERFACENAME mlp_accel_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0, XIL_INTERFACENAME mlp_accel_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_aresetn: SIGNAL IS "xilinx.com:signal:reset:1.0 mlp_accel_aresetn RST, xilinx.com:signal:reset:1.0 mlp_accel_RST RST";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_arprot: SIGNAL IS "xilinx.com:interface:aximm:1.0 mlp_accel ARPROT";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_arready: SIGNAL IS "xilinx.com:interface:aximm:1.0 mlp_accel ARREADY";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_arvalid: SIGNAL IS "xilinx.com:interface:aximm:1.0 mlp_accel ARVALID";
  ATTRIBUTE X_INTERFACE_PARAMETER OF mlp_accel_awaddr: SIGNAL IS "XIL_INTERFACENAME mlp_accel, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 4, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN system_bd_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREA" & 
"DS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_awaddr: SIGNAL IS "xilinx.com:interface:aximm:1.0 mlp_accel AWADDR";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_awprot: SIGNAL IS "xilinx.com:interface:aximm:1.0 mlp_accel AWPROT";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_awready: SIGNAL IS "xilinx.com:interface:aximm:1.0 mlp_accel AWREADY";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_awvalid: SIGNAL IS "xilinx.com:interface:aximm:1.0 mlp_accel AWVALID";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_bready: SIGNAL IS "xilinx.com:interface:aximm:1.0 mlp_accel BREADY";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_bresp: SIGNAL IS "xilinx.com:interface:aximm:1.0 mlp_accel BRESP";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_bvalid: SIGNAL IS "xilinx.com:interface:aximm:1.0 mlp_accel BVALID";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_rdata: SIGNAL IS "xilinx.com:interface:aximm:1.0 mlp_accel RDATA";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_rready: SIGNAL IS "xilinx.com:interface:aximm:1.0 mlp_accel RREADY";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_rresp: SIGNAL IS "xilinx.com:interface:aximm:1.0 mlp_accel RRESP";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_rvalid: SIGNAL IS "xilinx.com:interface:aximm:1.0 mlp_accel RVALID";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_wdata: SIGNAL IS "xilinx.com:interface:aximm:1.0 mlp_accel WDATA";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_wready: SIGNAL IS "xilinx.com:interface:aximm:1.0 mlp_accel WREADY";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_wstrb: SIGNAL IS "xilinx.com:interface:aximm:1.0 mlp_accel WSTRB";
  ATTRIBUTE X_INTERFACE_INFO OF mlp_accel_wvalid: SIGNAL IS "xilinx.com:interface:aximm:1.0 mlp_accel WVALID";
  ATTRIBUTE X_INTERFACE_PARAMETER OF ps_bram_clk: SIGNAL IS "XIL_INTERFACENAME ps_bram_clk, ASSOCIATED_RESET ps_bram_rst, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN system_bd_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  ATTRIBUTE X_INTERFACE_INFO OF ps_bram_clk: SIGNAL IS "xilinx.com:signal:clock:1.0 ps_bram_clk CLK";
  ATTRIBUTE X_INTERFACE_PARAMETER OF ps_bram_rst: SIGNAL IS "XIL_INTERFACENAME ps_bram_rst, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  ATTRIBUTE X_INTERFACE_INFO OF ps_bram_rst: SIGNAL IS "xilinx.com:signal:reset:1.0 ps_bram_rst RST";
BEGIN
  U0 : mlp_accel_v1_0
    GENERIC MAP (
      C_mlp_accel_DATA_WIDTH => 32,
      C_mlp_accel_ADDR_WIDTH => 4
    )
    PORT MAP (
      ps_bram_clk => ps_bram_clk,
      ps_bram_rst => ps_bram_rst,
      ps_bram_en => ps_bram_en,
      ps_bram_we => ps_bram_we,
      ps_bram_addr => ps_bram_addr,
      ps_bram_din => ps_bram_din,
      bram_clk => bram_clk,
      bram_rst => bram_rst,
      bram_en => bram_en,
      bram_we => bram_we,
      bram_addr => bram_addr,
      bram_wrdata => bram_wrdata,
      bram_rddata => bram_rddata,
      mlp_accel_aclk => mlp_accel_aclk,
      mlp_accel_aresetn => mlp_accel_aresetn,
      mlp_accel_awaddr => mlp_accel_awaddr,
      mlp_accel_awprot => mlp_accel_awprot,
      mlp_accel_awvalid => mlp_accel_awvalid,
      mlp_accel_awready => mlp_accel_awready,
      mlp_accel_wdata => mlp_accel_wdata,
      mlp_accel_wstrb => mlp_accel_wstrb,
      mlp_accel_wvalid => mlp_accel_wvalid,
      mlp_accel_wready => mlp_accel_wready,
      mlp_accel_bresp => mlp_accel_bresp,
      mlp_accel_bvalid => mlp_accel_bvalid,
      mlp_accel_bready => mlp_accel_bready,
      mlp_accel_araddr => mlp_accel_araddr,
      mlp_accel_arprot => mlp_accel_arprot,
      mlp_accel_arvalid => mlp_accel_arvalid,
      mlp_accel_arready => mlp_accel_arready,
      mlp_accel_rdata => mlp_accel_rdata,
      mlp_accel_rresp => mlp_accel_rresp,
      mlp_accel_rvalid => mlp_accel_rvalid,
      mlp_accel_rready => mlp_accel_rready
    );
END system_bd_mlp_accel_0_0_arch;
