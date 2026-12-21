// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Sun Dec 13 15:47:17 2026
// Host        : DESKTOP-4GS9OU6 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/A3/tt_uart/project_1/project_1.gen/sources_1/bd/transformer_system/ip/transformer_system_seven_seg_controller_0_0/transformer_system_seven_seg_controller_0_0_stub.v
// Design      : transformer_system_seven_seg_controller_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "transformer_system_seven_seg_controller_0_0,seven_seg_controller,{}" *) (* core_generation_info = "transformer_system_seven_seg_controller_0_0,seven_seg_controller,{x_ipProduct=Vivado 2025.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=seven_seg_controller,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=VHDL,SCAN_TICKS=100000}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* ip_definition_source = "module_ref" *) (* x_core_info = "seven_seg_controller,Vivado 2025.1" *) 
module transformer_system_seven_seg_controller_0_0(clk, resetn, result_in, seg, an, dp)
/* synthesis syn_black_box black_box_pad_pin="resetn,result_in[7:0],seg[6:0],an[7:0],dp" */
/* synthesis syn_force_seq_prim="clk" */;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET resetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_1_clk_out1, INSERT_VIP 0" *) input clk /* synthesis syn_isclock = 1 */;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 resetn RST" *) (* x_interface_mode = "slave resetn" *) (* x_interface_parameter = "XIL_INTERFACENAME resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input resetn;
  input [7:0]result_in;
  output [6:0]seg;
  output [7:0]an;
  output dp;
endmodule
