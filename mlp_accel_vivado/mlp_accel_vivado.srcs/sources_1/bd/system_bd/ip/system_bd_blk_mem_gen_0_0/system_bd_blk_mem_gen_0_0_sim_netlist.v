// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Fri Feb 20 01:57:31 2026
// Host        : ASUS running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               e:/Sixth_Semester/OPENLAB/mlp_accel_vivado/mlp_accel_vivado.srcs/sources_1/bd/system_bd/ip/system_bd_blk_mem_gen_0_0/system_bd_blk_mem_gen_0_0_sim_netlist.v
// Design      : system_bd_blk_mem_gen_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_bd_blk_mem_gen_0_0,blk_mem_gen_v8_4_5,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_5,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module system_bd_blk_mem_gen_0_0
   (clka,
    rsta,
    ena,
    wea,
    addra,
    dina,
    douta,
    clkb,
    rstb,
    enb,
    web,
    addrb,
    dinb,
    doutb,
    rsta_busy,
    rstb_busy);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE BRAM_CTRL, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA RST" *) input rsta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [3:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [31:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [31:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE BRAM_CTRL, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB RST" *) input rstb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB WE" *) input [3:0]web;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [31:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DIN" *) input [31:0]dinb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [31:0]doutb;
  output rsta_busy;
  output rstb_busy;

  wire [31:0]addra;
  wire [31:0]addrb;
  wire clka;
  wire clkb;
  wire [31:0]dina;
  wire [31:0]dinb;
  wire [31:0]douta;
  wire [31:0]doutb;
  wire ena;
  wire enb;
  wire rsta;
  wire rsta_busy;
  wire rstb;
  wire rstb_busy;
  wire [3:0]wea;
  wire [3:0]web;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [31:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "32" *) 
  (* C_ADDRB_WIDTH = "32" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "8" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "0" *) 
  (* C_COUNT_36K_BRAM = "2" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "1" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "1" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     10.7492 mW" *) 
  (* C_FAMILY = "zynq" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "1" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "1" *) 
  (* C_HAS_RSTB = "1" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "NONE" *) 
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
  (* C_MEM_TYPE = "2" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "2048" *) 
  (* C_READ_DEPTH_B = "2048" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "32" *) 
  (* C_READ_WIDTH_B = "32" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "1" *) 
  (* C_USE_BYTE_WEA = "1" *) 
  (* C_USE_BYTE_WEB = "1" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "4" *) 
  (* C_WEB_WIDTH = "4" *) 
  (* C_WRITE_DEPTH_A = "2048" *) 
  (* C_WRITE_DEPTH_B = "2048" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "32" *) 
  (* C_WRITE_WIDTH_B = "32" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  system_bd_blk_mem_gen_0_0_blk_mem_gen_v8_4_5 U0
       (.addra({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addra[12:2],1'b0,1'b0}),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addrb[12:2],1'b0,1'b0}),
        .clka(clka),
        .clkb(clkb),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb(dinb),
        .douta(douta),
        .doutb(doutb),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(enb),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[31:0]),
        .regcea(1'b0),
        .regceb(1'b0),
        .rsta(rsta),
        .rsta_busy(rsta_busy),
        .rstb(rstb),
        .rstb_busy(rstb_busy),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[31:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[31:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(web));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
VHPlDkoDlWlBfBMvPBmGYmaek3s9hXXhjF28kllYPnaNm3TSnzzpXHWHc8Ye9/2L2yiQfJ1hTWou
Ia/zeQ8h9/dtr6QB5YkyW4wlb/LbMgXb+DGIXPSllNl0IMsRQIcQDbcQm1bO/nlhb+2pjxiuaQrl
DbvxoDwPs7z3LunRxsg=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
lmIhoX8hXuc7tNV1sXY1K2/gXL7Y7Hq73qQF7+x03UWWTRd3uhGmVQtOMVbhIW+66UkWUHiD26zL
fzqGor8bgSNGpSFyS11k4TwLQT4OfAMGO8C9Qmmh4+VENBnpS9TW+wHzCv8oUwht7xYtYRZvOvYK
F3fMppz2sBkUd1lciw98ZE/UmNkhqBuMfIYF43j45DEJ55PBhOZNg91Ls4v3qBHyBAaYPFFoMry3
d5Fw1PZyFQSEOSSpwgyds2aN0g6oIwl7zm0LJrM9VDAOxBUE50hk+oHr4jj8J8UhHQJnlEHm1Idm
rvxKygNKRvfSpa90NYxZJFYgqnrMYg+19+9aZA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
VkyCjO2onoeZWEoYQ/4ue7X5mkHyTYVW9xjdoTsGS4GdP/Q64VaCZL/jr6R8DVDXPMnH7tRMrDpo
jpYBnyzSgOkfgqM+96ioC2fDyAaG4gYgGLmrBR6qK3/mxXwAZZX+GJ9R/eWXkc9h8xN+gsSSX6/M
jIQCgeT6q7PB4dWT6KY=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Iub91V+TnhVlZCSLu6iKmFjix71y6/l83OPTs8uewWvkE7WcqYxEKi9fonXEkzAtWzuKwEUqnOlN
VBsNJqPUdKcd22q523mrdt89mpdosWD+hvZdO7ELhJniY5u9h49FFkubpN2JiUTcIcKEYxVNlds4
wyvaYUqbPVH5v2ooJwDdimS4GVn9HerCOgPwfshvQDNlMTxLcYju4v8BHMc5Rub9Q/ihvpQU74v2
ouZ9XIwA+C6pBLwvaqS8jE7HXOokgqJilaX/W/t+KEgiFry/txRTMU9WMD7tCN7lcfjCydmS3Lq+
3u6Hsr0S8BwNjcaDpZDnBTygUJd4JSqREnk33w==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
U46EWFmKmpZGaWfyL+dokyQtJtaOYsa7HCW/+fdtw9/yHKTWFpmqKBZngBj5rPkNhtTDDCJkqsYj
tUXg1j4tgIBaCQn9B0q/aG+B3gPLrudp9hLL25mVbsfiTzdekiV2hJMmhuMoavKKPJHC6zyW7kZi
80er82OQy8h+Df/fe6TRjH9xEt3/b80tRKUMbxkLfnnkAyyf1KfOhB6/uyI4mwXuQR+DsAbzybKR
YtXpOiW72tGrXTFlzcwbHamWZefqsilVpBw6V5dh33vYKGx50xwWpj76maAkpQrOpB7zufeldJe4
W1UOEN84AZdRTLkVSxamWo/wp8nP9fiGS/ItRw==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
qczgIJYpE/SzErzK7eWJBGcDFEzDLm8cKbwJbPXuM6YnJxx44W+E60R3war7K2QGFAkOoCDUtDC7
SghJGF32btaDLzeKm0tQ669sBtQmMIaBrlt7I9QBkNM8zN9GL92qxNC9o3UVWMOYy5BmH8nUPgcE
O6lRubeltlrTuDe7UJQ2nEPHcXjpUJJ8dxktyW+LovBy1OxW8g4GRAsmEJsoOEg0HuDdWcc4IshJ
PvwPJ7LblELAKsdkSt65y9VaklaEm7MlH4ImlgIa74TgRmutLUbWxM1QYhGE5rAzFhGU5i3RJOdx
L3N7GGGvLMW2z9NSHbIFX+/eNII9fNJ9nZbgLA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Ti1NUgDv8YPk90APMwfu/mRr38QYwAxZfv0T6zQ89YS55t2EquEGVqrEafYX6rTydLOw8le1Oucv
f2oERpSSSTih/ScZneSZmuPE/Zh2BU1Ajv0j+/+0uEWXU+5lLPbDJjnapTmJXih1MYPf0SHpZZmE
BKj2IEBI9MPZlh6bxpa5BWJnyPdAvHf+UNaMXU9+pmbtrzUVebql4mFJu45Z3+ehmFY4FBW3zXMF
44C4TlHACLwL3vHVMCVfeKhgdVDbpE+/IFhTStz7mZ9h9RKGanQcs6YDVM1R+2RKA1QT1fX4FiQc
1V+FGmrm1ujxmFGXwpfNKByVlfCY0oWhRJCYYQ==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
HuEXFK0NXt09xU2yxxjng1OLsT+ZEM4EhqBgpr9D2ljw2vDaMBrqEsRQTc2B9soDq3ewDduHJXBd
OGYxkPnoN6LhjULtB2nTgjcH6NxA4puZ1ZNcndDndVBo8rTW5W1OqHq6InAG0CqPpTIkuqz3ECPl
EysI++MCDfH6tIzlekxJFIJ1McJsTq5rFuLzMMcrmkBxgcayDpOcCFuzZzCczxmt/cCCIKmDybwT
OQXmOcLJoYLP4sFu6R9c6xO8i6p++crv2N3eIxZHKbek9xBBZqQM9EYuEtsbkqAs9XZpa16i5njR
BDFxTKcP6r7JgFALJE89AZhBbate5JXWp0v4ECZD18aEL17CipwcWPutNMdG1apzSPP5y59n7rMG
yxBPz1gKHc3Emkl4WcO0hjICxqmO6dMXoY8JvBSf6ry2l0sH9Ihr3Bq5WWmlhPHnoaNr5jl//vNe
KfToWtn97eoVSt1LnmXXnSpdigbHr0UIg8AdkpdkuNRaWdVicDdgSo49

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
mokwst2bn6UxD6V9UdIgCIG1QQ/d0FiJqYGOTI2eHPV6YElaLjnJ8DnQmZnGS95o3x93FDOoa58C
RwYsX1fVoVtXkj1LuZq0k7q9vEe4T8xMjpkeYtIHY9k0Xhy1Lq/xRlfzGAf9fvf9e+f4r7aR/Sb/
uCZxxugG5niTwLENY1n3NthYL0jvo8Fmdw4Qg0nTCGWlVCws+09K0g9/lx6I9EcuHHemcHO3fOZG
lMc4NaPNozKwnyDMoWUkwiVxyFEPFaQLNYqzjvR+CqrWfhFLo96JWhL+eaDoNuZoBVYQtNH5ZwBL
BoO27Pw10lgcReGlZBz3BLO7T4ddynCx0+eSnw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
PiP7AjOQqqouyQMoBQqgWIDhUSViq94rIvGiIJ/UKMDspM/yXw1caE8AhWHTjYckC4yLpPAz5P6s
1Z6flzDPrzVwg4e59X2cc4IMCHhedna0rDO804njcc6amRDTeLsMLTkWfvomB4xwszm2AgT+PRnB
WHd09ZUDVFjiBXT+Oa9AicgGJHrX3w823yBPuAa704kje/SzgtiDpcTU1eLmLhLW7LpEd9KIHd9s
ER7Uk9Orws0Kq9PMTqMX4hMn5K5mFakOeOURiEbUjdv5RiIJ2g/PlQXSItM8fHsBTQa6fOaJwQTI
vHwK3a8ZBHpfT1YH+n7wNiNUZwD4SFXm1QVx4g==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Ul5ZfTHJwMctaNhYRortUZizYMPYRef7uYqPSuMkxsArnxI/cjGh+KRMwzV86hyp/6TXSJIjm5ec
2wX2UONdPN+DOJ84jYC4JbgJQrPnTj7ioD8uLX/WlyPcQzyF5keqFgj5eR5s13FskVWCuAWf5m9w
mhFEKFjVXDAr7gVgAJh/hL8P6Psrnf+LGfiM8JhnDepsHEYykGlpD3fzru2BGgqHWqPqFMcnyVGl
vysaIXiJz/eYKvO8RGcgd3DJAM/wPm9A0m/DWcmSnczOgTjoqkHcBg2H5uJMLvufzmjImi6LYEqq
v04ESDEN31cSUzqUYcayvMFOnI/WNsWbFIa5+Q==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 59904)
`pragma protect data_block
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
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
