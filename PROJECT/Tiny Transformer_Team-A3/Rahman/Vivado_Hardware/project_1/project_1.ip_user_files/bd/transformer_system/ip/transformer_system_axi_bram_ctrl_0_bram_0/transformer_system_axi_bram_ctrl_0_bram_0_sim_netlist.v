// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Thu Nov 26 21:18:11 2026
// Host        : DESKTOP-4GS9OU6 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/A3/tt/tt.gen/sources_1/bd/transformer_system/ip/transformer_system_axi_bram_ctrl_0_bram_0/transformer_system_axi_bram_ctrl_0_bram_0_sim_netlist.v
// Design      : transformer_system_axi_bram_ctrl_0_bram_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "transformer_system_axi_bram_ctrl_0_bram_0,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1" *) 
(* NotValidForBitStream *)
module transformer_system_axi_bram_ctrl_0_bram_0
   (clka,
    rsta,
    ena,
    wea,
    addra,
    dina,
    douta,
    rsta_busy);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE BRAM_CTRL, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA RST" *) input rsta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [3:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [31:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [31:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;
  output rsta_busy;

  wire [31:0]addra;
  wire clka;
  wire [31:0]dina;
  wire [31:0]douta;
  wire ena;
  wire rsta;
  wire rsta_busy;
  wire [3:0]wea;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [31:0]NLW_U0_doutb_UNCONNECTED;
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
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     5.3746 mW" *) 
  (* C_FAMILY = "artix7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "0" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "1" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "transformer_system_axi_bram_ctrl_0_bram_0.mem" *) 
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
  (* C_MEM_TYPE = "0" *) 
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
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  transformer_system_axi_bram_ctrl_0_bram_0_blk_mem_gen_v8_4_11 U0
       (.addra({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addra[12:2],1'b0,1'b0}),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(douta),
        .doutb(NLW_U0_doutb_UNCONNECTED[31:0]),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(1'b0),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[31:0]),
        .regcea(1'b1),
        .regceb(1'b1),
        .rsta(rsta),
        .rsta_busy(rsta_busy),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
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
        .web({1'b0,1'b0,1'b0,1'b0}));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2025.1"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
gydSV72FvW4hnoyUt6yZFJHfJqjRQWPUfYIuDKP0fpjrPOkLRbJGBr4Z9msYTvoIHRlYtXJ2YMY0
d1TIQb+FK4gKsTRru9wr397OxuFBsTRf4e+ZjpYZEdsnqYWcgMSzhN4yhPvO06GyZO15y/LKBxa8
3OKwxVlOLYXhv+sxdXg=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
WHB6Zbfa5Qi47krP9T4L8UnPOlr881dWx7UcYaZfNGIQQM0gadcoXbhucIpRaUuyOKxv6yhKveRN
h0l+N9+KX6rbZ6+TRhP9JAMuPhlpI7T42QtRv5zx9+m3ct5S0NMszbFaK8zeTAYra5BGP7BHmtkr
MpKfLK5sFyaTE/A7ACtAace9MwFTHDZdl9uUs4aY6KJlm6GaypKduiqkNugukJp5vlFPX/ZapJqG
KMtMhI6grhcuYb1FJrwRZ4jW7hs9HxddSdGLzsZ0HsBcO/qaCPTst+ZA0YIQfd5ULlFmPqq39FfO
p1P+2hEH2n+LycbMj5cn4Dxfqv2R8eucM78R3w==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
SmAzQA1VEuJXtJi5vXa2Jg7YvRqAJs6PX9HTZ1YqrJw4VfonBW3726gJ81BjlizpMkcf/Uk5sFIK
aPedVhEs4xCIZylz7gXYDshtytOA/pXUID2qV9nXr8qfI+FydSADUF3ScYDZmlkclFqlZrGq6DQ7
da3lJAzt2h/iR+cczrA=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
iAph5JWb/chMQpLPX1UoLjQDxN5l2I8McM/k2xN5wRht7HXoE6F5yV8luDjn3zkI6vnfUYo7BaI1
mogRRx+R3XcwxvhHr+lngh4+/YLVex1TFncl+kiUMAsu3M/FjFSiqGMVMdKTNLDqr35DuZJVyuiF
lTwXob/KkbQDJiJjBEoxbt+968rKRKRyJGcqIjm4mqRBdqMcgo3HOJFG74SFsWAQrxvXfBhdLSG3
OfoLfls9XDojBjp7G83k0h82g1eeWgBfydm/OcX9o48Pst93NvI4ua8WShZL8MCvRWYqWZrrjrWi
cfUjXAF5SDACjq1/OU6arz/Idz6/a7AP/jmexw==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
BY49GZBxBT/gjZDPyaSWlti/sctckoR7jK6NuWdhnF9tiyNfVU7BqjjwxSnyMi0Uucv1BKHXC18h
8hQbFWnNtrq71ilURotXux7sssHlVJ2i1CsJWU18DOcBWxm2ai89uwvxDJh3TJkBJixB5KPvsDhL
lWOjTvZWPoR+Ixy+Tzo+U5Vx7z7SOakRwTrn3u7+c3vmCEBphE+HKeJExhBAoOEd0SXK5iwXaByW
D7Wb7zq6NNUmnCyaJ2BG9kGxLVsf+md7SlocuaFsYyaRZhwPyTucxIlz1tLYwcytKzx0ovoax3no
nYgzlzP/F0/PDWk9BqXgr/tuclc4EZYX0cf4ng==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2025.1-2029.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
qGnCvL35qO7cbUEKCL50yDv1UvezcqBz601zctKop1954QlcjemzZWZHg1zJ00nJaToNdH2S8AKX
n8hNJvbQ+x5HEGL5DoSU9m5qjXd8xxocnZ0yzuZX/dGCT8kDn3gWJR2Gz13pT+w2LQUno1fX+MsC
ehgwvjBBT6GeYjdxHi+aybQUP9AblSxX/z3vh857SGCPohEWvghOgORCHAe45YD+ZWnL62FLxMM2
c+Ozq/Au/Q4q1Yzlzcfv8Mnsvg7OqOeEamQHbuYOfdkJUuYqOwsskEWW348u7FXtsf8m7P3pZyyz
IWyTDAW4igGguMPLHfbtK/twZx8ScJQmOKzglg==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Hz+6K8+wh5/fukU4ZWNDXGsq6hreSVCSPP67nA6kUz9Vpjy4TtTnOrrl1BWY0ivEC7Ldyw8VI60A
VO/WPlt409LdAZdMZGsEZ1JuTZ0m9LPcgu9CPCyoMECctmd8LHE+otY6etTmYABB9syY61rk2hrv
RgbcyT/HCK9TzWxSm+XMqvx2nvagCLkMDPh/JZv51fj2zcKaBPnxsz8rnDipaeo0fEyVRC3Y1F/V
U3RmXojBjIumPHSJkQ537dENJEIA0Ra65u8EM/+ItUn1bcryLcIbKy1xGadrHmHdHRUoRcAodO2C
B48bNVeL0VnGg8P9ACIB04lMNzn5p6A1tPOb4Q==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
YDpb+UeT0rJ543Q8wCo2xSS3gpVAT+JoStgBlV5IMjJoUOWkiOPn691FGChmDi3BTq5NxC73KHHR
1galACCjeTGq6cv+0Zc2Ocm1oobdrnSPHp7TMDr5Zle8FX6WywJCiGdoWBODggZSlbOASIK/PVfY
cZM2z60M6RSvzsi3TnYHiKYHpju8THVoSgRd6r31GcbiSy9TjjARERXan0OVc79jGuAg90mmDEEq
91eqmn6NZ9yLI2fgBjFUZbtFCpmJ8WGxOL1h39niWnRK3ZXnk8jcpnZUlxLbYTPO0Z3vVr1zrvcn
RVQloU0OLqg7M95zSs7NtX5Vzvb6jGbMehWV+WMMyxWmxL2XOwsAwPSeX2dI2r77pioY7X6VzH7f
/JxMAnq9udra3WGPsUkD1G0CvPkCC3zdxjpVaflY37ztX9UONhKtzMQa8lJc1IL8GhXRY3R9Lg2c
HIeXSGkpNNuFDqKT6Khe/6Casq+SjFJq+IH9IUtz6RUZTkbFb0Xhgm2P

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Q+63zFEYw/LeMgxa7g8g79GGvSyIKDKD8RvvC4DHDQuGObf6n9OGZX4e17v/E/+EDEwUhsWQHFDI
Lp/aH+6fNRmhu9BEWVjxq2WRrQSl4eQjfIaSOXu2dlYh3JjRJwiUp4LteVh8RFAf5t5sRQO4dRIK
x+h28yliSgibaWEAv5FaJQ1EFbNwmgedAaSYjgf2A3afBUcBh5Uy9VHbW/zRzdhhJdsVNBjZYcFy
CVLOcf1toCRp8J4U5FlnFMOzFegUbdXFQhq2VmIhPRxWjrfTk6iR4BcMEN9UMij/5IHRAeBdksyD
CqEKsyFxosbI5KVMRZ1Ln75Zipn0JdsGekHkxg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
DPUa5DLPYRWvbPnX0U412yoWvvvHyuq43DrYmDJGTK0cR5U4U6th8icYgizC1/hUAEzt19kM/hVa
zZh7bXSWACYLpcfhPY8dRTVGDZVjpbkraw0ceBryLP7jc6Jt5JdNw88tZtZpprCB7nQ25lUL82Hf
WTwL1ZqgGIvtfHhxO0JF5L5ES5giedwQ6u5ffXG3UB6ELcpQD1NvpW5lAz4mfXyvVDCAPZN581TF
tlAy79iKbPKlJ2zFn1BS2cuRIHHe2JRxwPo+0n5VD5CXVgg+lCYxTnCxI8CdyFaTumbs4IfAKwVI
wSN/btbwDUhW9hAHWHIRo+BpdJ4qeGcTDPKtsA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
mf5hcf6JE6yLm0jNCQnHMVmogjLlPz6re0FwG67yvOJ3FuEorru0emIeAKEwgOoxjUYNWvcM7QAH
/UEeB2EIdjLl6glPAUda0HjtaCU2rdncVdM8k6DSMBggc4yo18Qx5F+1TD/RoBgoo0jNkMdDy6wJ
JHjqlN+R01z3yYIMQ9f2z6ZaYncbBYEp4+YAb7g1D7CSMxP5cFRpQznRpYp0JwqJfT9CHzlKgdab
8B288NxeLM66iYodiTS+GSRGLGtDWXpz9yeiuiPe6kJxae2GJyHIMSfluO/0Slc3m24DQNdbojf8
jdc0G2UnrDe5mCUTfYiDmpOWTUJOdYo0FK0N2g==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 53696)
`pragma protect data_block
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
jN8=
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
