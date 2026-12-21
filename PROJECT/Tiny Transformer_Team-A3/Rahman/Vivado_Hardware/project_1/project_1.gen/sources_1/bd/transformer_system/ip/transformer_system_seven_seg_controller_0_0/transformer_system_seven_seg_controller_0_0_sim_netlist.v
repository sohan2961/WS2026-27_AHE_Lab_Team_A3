// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Sun Dec 13 15:47:17 2026
// Host        : DESKTOP-4GS9OU6 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/A3/tt_uart/project_1/project_1.gen/sources_1/bd/transformer_system/ip/transformer_system_seven_seg_controller_0_0/transformer_system_seven_seg_controller_0_0_sim_netlist.v
// Design      : transformer_system_seven_seg_controller_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "transformer_system_seven_seg_controller_0_0,seven_seg_controller,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "seven_seg_controller,Vivado 2025.1" *) 
(* NotValidForBitStream *)
module transformer_system_seven_seg_controller_0_0
   (clk,
    resetn,
    result_in,
    seg,
    an,
    dp);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET resetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_1_clk_out1, INSERT_VIP 0" *) input clk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 resetn RST" *) (* x_interface_mode = "slave resetn" *) (* x_interface_parameter = "XIL_INTERFACENAME resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input resetn;
  input [7:0]result_in;
  output [6:0]seg;
  output [7:0]an;
  output dp;

  wire \<const1> ;
  wire [2:0]\^an ;
  wire clk;
  wire resetn;
  wire [7:0]result_in;
  wire [6:0]seg;

  assign an[7] = \<const1> ;
  assign an[6] = \<const1> ;
  assign an[5] = \<const1> ;
  assign an[4] = \<const1> ;
  assign an[3] = \<const1> ;
  assign an[2:0] = \^an [2:0];
  assign dp = \<const1> ;
  transformer_system_seven_seg_controller_0_0_seven_seg_controller U0
       (.an(\^an ),
        .clk(clk),
        .resetn(resetn),
        .result_in(result_in),
        .seg(seg));
  VCC VCC
       (.P(\<const1> ));
endmodule

(* ORIG_REF_NAME = "seven_seg_controller" *) 
module transformer_system_seven_seg_controller_0_0_seven_seg_controller
   (seg,
    an,
    resetn,
    clk,
    result_in);
  output [6:0]seg;
  output [2:0]an;
  input resetn;
  input clk;
  input [7:0]result_in;

  wire [2:0]an;
  wire clk;
  wire digit_hundreds__0_carry__0_i_1_n_0;
  wire digit_hundreds__0_carry__0_i_2_n_0;
  wire digit_hundreds__0_carry__0_n_3;
  wire digit_hundreds__0_carry_i_1_n_0;
  wire digit_hundreds__0_carry_i_2_n_0;
  wire digit_hundreds__0_carry_i_3_n_0;
  wire digit_hundreds__0_carry_i_4_n_0;
  wire digit_hundreds__0_carry_i_5_n_0;
  wire digit_hundreds__0_carry_i_6_n_0;
  wire digit_hundreds__0_carry_n_0;
  wire digit_hundreds__0_carry_n_1;
  wire digit_hundreds__0_carry_n_2;
  wire digit_hundreds__0_carry_n_3;
  wire digit_select;
  wire \digit_select[0]_i_1_n_0 ;
  wire \digit_select[1]_i_1_n_0 ;
  wire \digit_select[1]_i_3_n_0 ;
  wire \digit_select[1]_i_4_n_0 ;
  wire \digit_select[1]_i_5_n_0 ;
  wire \digit_select_reg_n_0_[0] ;
  wire \digit_select_reg_n_0_[1] ;
  wire [7:0]display_value;
  wire \display_value[7]_i_1_n_0 ;
  wire display_value_0;
  wire \refresh_counter[0]_i_1_n_0 ;
  wire \refresh_counter[0]_i_3_n_0 ;
  wire [16:0]refresh_counter_reg;
  wire \refresh_counter_reg[0]_i_2_n_0 ;
  wire \refresh_counter_reg[0]_i_2_n_1 ;
  wire \refresh_counter_reg[0]_i_2_n_2 ;
  wire \refresh_counter_reg[0]_i_2_n_3 ;
  wire \refresh_counter_reg[0]_i_2_n_4 ;
  wire \refresh_counter_reg[0]_i_2_n_5 ;
  wire \refresh_counter_reg[0]_i_2_n_6 ;
  wire \refresh_counter_reg[0]_i_2_n_7 ;
  wire \refresh_counter_reg[12]_i_1_n_0 ;
  wire \refresh_counter_reg[12]_i_1_n_1 ;
  wire \refresh_counter_reg[12]_i_1_n_2 ;
  wire \refresh_counter_reg[12]_i_1_n_3 ;
  wire \refresh_counter_reg[12]_i_1_n_4 ;
  wire \refresh_counter_reg[12]_i_1_n_5 ;
  wire \refresh_counter_reg[12]_i_1_n_6 ;
  wire \refresh_counter_reg[12]_i_1_n_7 ;
  wire \refresh_counter_reg[16]_i_1_n_7 ;
  wire \refresh_counter_reg[4]_i_1_n_0 ;
  wire \refresh_counter_reg[4]_i_1_n_1 ;
  wire \refresh_counter_reg[4]_i_1_n_2 ;
  wire \refresh_counter_reg[4]_i_1_n_3 ;
  wire \refresh_counter_reg[4]_i_1_n_4 ;
  wire \refresh_counter_reg[4]_i_1_n_5 ;
  wire \refresh_counter_reg[4]_i_1_n_6 ;
  wire \refresh_counter_reg[4]_i_1_n_7 ;
  wire \refresh_counter_reg[8]_i_1_n_0 ;
  wire \refresh_counter_reg[8]_i_1_n_1 ;
  wire \refresh_counter_reg[8]_i_1_n_2 ;
  wire \refresh_counter_reg[8]_i_1_n_3 ;
  wire \refresh_counter_reg[8]_i_1_n_4 ;
  wire \refresh_counter_reg[8]_i_1_n_5 ;
  wire \refresh_counter_reg[8]_i_1_n_6 ;
  wire \refresh_counter_reg[8]_i_1_n_7 ;
  wire resetn;
  wire [7:0]result_in;
  wire [6:0]seg;
  wire \seg[6]_INST_0_i_10_n_0 ;
  wire \seg[6]_INST_0_i_11_n_0 ;
  wire \seg[6]_INST_0_i_12_n_0 ;
  wire \seg[6]_INST_0_i_13_n_0 ;
  wire \seg[6]_INST_0_i_14_n_0 ;
  wire \seg[6]_INST_0_i_1_n_0 ;
  wire \seg[6]_INST_0_i_2_n_0 ;
  wire \seg[6]_INST_0_i_3_n_0 ;
  wire \seg[6]_INST_0_i_4_n_0 ;
  wire \seg[6]_INST_0_i_5_n_0 ;
  wire \seg[6]_INST_0_i_6_n_0 ;
  wire \seg[6]_INST_0_i_7_n_0 ;
  wire \seg[6]_INST_0_i_8_n_0 ;
  wire \seg[6]_INST_0_i_9_n_0 ;
  wire [3:0]NLW_digit_hundreds__0_carry_O_UNCONNECTED;
  wire [3:1]NLW_digit_hundreds__0_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_digit_hundreds__0_carry__0_O_UNCONNECTED;
  wire [3:0]\NLW_refresh_counter_reg[16]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_refresh_counter_reg[16]_i_1_O_UNCONNECTED ;

  LUT2 #(
    .INIT(4'hE)) 
    \an[0]_INST_0 
       (.I0(\digit_select_reg_n_0_[1] ),
        .I1(\digit_select_reg_n_0_[0] ),
        .O(an[0]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \an[1]_INST_0 
       (.I0(\digit_select_reg_n_0_[1] ),
        .I1(\digit_select_reg_n_0_[0] ),
        .O(an[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \an[2]_INST_0 
       (.I0(\digit_select_reg_n_0_[0] ),
        .I1(\digit_select_reg_n_0_[1] ),
        .O(an[2]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 digit_hundreds__0_carry
       (.CI(1'b0),
        .CO({digit_hundreds__0_carry_n_0,digit_hundreds__0_carry_n_1,digit_hundreds__0_carry_n_2,digit_hundreds__0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({digit_hundreds__0_carry_i_1_n_0,1'b0,1'b0,digit_hundreds__0_carry_i_2_n_0}),
        .O(NLW_digit_hundreds__0_carry_O_UNCONNECTED[3:0]),
        .S({digit_hundreds__0_carry_i_3_n_0,digit_hundreds__0_carry_i_4_n_0,digit_hundreds__0_carry_i_5_n_0,digit_hundreds__0_carry_i_6_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 digit_hundreds__0_carry__0
       (.CI(digit_hundreds__0_carry_n_0),
        .CO({NLW_digit_hundreds__0_carry__0_CO_UNCONNECTED[3:1],digit_hundreds__0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,digit_hundreds__0_carry__0_i_1_n_0}),
        .O(NLW_digit_hundreds__0_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,digit_hundreds__0_carry__0_i_2_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    digit_hundreds__0_carry__0_i_1
       (.I0(display_value[7]),
        .O(digit_hundreds__0_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    digit_hundreds__0_carry__0_i_2
       (.I0(display_value[6]),
        .I1(display_value[7]),
        .O(digit_hundreds__0_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    digit_hundreds__0_carry_i_1
       (.I0(display_value[7]),
        .I1(display_value[5]),
        .O(digit_hundreds__0_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    digit_hundreds__0_carry_i_2
       (.I0(display_value[3]),
        .O(digit_hundreds__0_carry_i_2_n_0));
  LUT3 #(
    .INIT(8'hC9)) 
    digit_hundreds__0_carry_i_3
       (.I0(display_value[5]),
        .I1(display_value[6]),
        .I2(display_value[7]),
        .O(digit_hundreds__0_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    digit_hundreds__0_carry_i_4
       (.I0(display_value[5]),
        .I1(display_value[7]),
        .O(digit_hundreds__0_carry_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    digit_hundreds__0_carry_i_5
       (.I0(display_value[4]),
        .O(digit_hundreds__0_carry_i_5_n_0));
  LUT3 #(
    .INIT(8'hD2)) 
    digit_hundreds__0_carry_i_6
       (.I0(display_value[2]),
        .I1(display_value[7]),
        .I2(display_value[3]),
        .O(digit_hundreds__0_carry_i_6_n_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h2600)) 
    \digit_select[0]_i_1 
       (.I0(\digit_select_reg_n_0_[0] ),
        .I1(digit_select),
        .I2(\digit_select_reg_n_0_[1] ),
        .I3(resetn),
        .O(\digit_select[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h6200)) 
    \digit_select[1]_i_1 
       (.I0(\digit_select_reg_n_0_[1] ),
        .I1(digit_select),
        .I2(\digit_select_reg_n_0_[0] ),
        .I3(resetn),
        .O(\digit_select[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000020000000000)) 
    \digit_select[1]_i_2 
       (.I0(\digit_select[1]_i_3_n_0 ),
        .I1(\digit_select[1]_i_4_n_0 ),
        .I2(\digit_select[1]_i_5_n_0 ),
        .I3(refresh_counter_reg[4]),
        .I4(refresh_counter_reg[8]),
        .I5(refresh_counter_reg[1]),
        .O(digit_select));
  LUT6 #(
    .INIT(64'h0000800000000000)) 
    \digit_select[1]_i_3 
       (.I0(refresh_counter_reg[7]),
        .I1(refresh_counter_reg[0]),
        .I2(refresh_counter_reg[10]),
        .I3(refresh_counter_reg[16]),
        .I4(refresh_counter_reg[14]),
        .I5(refresh_counter_reg[9]),
        .O(\digit_select[1]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \digit_select[1]_i_4 
       (.I0(refresh_counter_reg[11]),
        .I1(refresh_counter_reg[6]),
        .I2(refresh_counter_reg[12]),
        .I3(refresh_counter_reg[13]),
        .O(\digit_select[1]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFF7F)) 
    \digit_select[1]_i_5 
       (.I0(refresh_counter_reg[15]),
        .I1(refresh_counter_reg[2]),
        .I2(refresh_counter_reg[3]),
        .I3(refresh_counter_reg[5]),
        .O(\digit_select[1]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \digit_select_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\digit_select[0]_i_1_n_0 ),
        .Q(\digit_select_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \digit_select_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\digit_select[1]_i_1_n_0 ),
        .Q(\digit_select_reg_n_0_[1] ),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \display_value[7]_i_1 
       (.I0(resetn),
        .O(\display_value[7]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \display_value[7]_i_2 
       (.I0(digit_select),
        .I1(\digit_select_reg_n_0_[1] ),
        .I2(\digit_select_reg_n_0_[0] ),
        .O(display_value_0));
  FDRE #(
    .INIT(1'b0)) 
    \display_value_reg[0] 
       (.C(clk),
        .CE(display_value_0),
        .D(result_in[0]),
        .Q(display_value[0]),
        .R(\display_value[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \display_value_reg[1] 
       (.C(clk),
        .CE(display_value_0),
        .D(result_in[1]),
        .Q(display_value[1]),
        .R(\display_value[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \display_value_reg[2] 
       (.C(clk),
        .CE(display_value_0),
        .D(result_in[2]),
        .Q(display_value[2]),
        .R(\display_value[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \display_value_reg[3] 
       (.C(clk),
        .CE(display_value_0),
        .D(result_in[3]),
        .Q(display_value[3]),
        .R(\display_value[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \display_value_reg[4] 
       (.C(clk),
        .CE(display_value_0),
        .D(result_in[4]),
        .Q(display_value[4]),
        .R(\display_value[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \display_value_reg[5] 
       (.C(clk),
        .CE(display_value_0),
        .D(result_in[5]),
        .Q(display_value[5]),
        .R(\display_value[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \display_value_reg[6] 
       (.C(clk),
        .CE(display_value_0),
        .D(result_in[6]),
        .Q(display_value[6]),
        .R(\display_value[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \display_value_reg[7] 
       (.C(clk),
        .CE(display_value_0),
        .D(result_in[7]),
        .Q(display_value[7]),
        .R(\display_value[7]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \refresh_counter[0]_i_1 
       (.I0(digit_select),
        .I1(resetn),
        .O(\refresh_counter[0]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \refresh_counter[0]_i_3 
       (.I0(refresh_counter_reg[0]),
        .O(\refresh_counter[0]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_counter_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\refresh_counter_reg[0]_i_2_n_7 ),
        .Q(refresh_counter_reg[0]),
        .R(\refresh_counter[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \refresh_counter_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\refresh_counter_reg[0]_i_2_n_0 ,\refresh_counter_reg[0]_i_2_n_1 ,\refresh_counter_reg[0]_i_2_n_2 ,\refresh_counter_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\refresh_counter_reg[0]_i_2_n_4 ,\refresh_counter_reg[0]_i_2_n_5 ,\refresh_counter_reg[0]_i_2_n_6 ,\refresh_counter_reg[0]_i_2_n_7 }),
        .S({refresh_counter_reg[3:1],\refresh_counter[0]_i_3_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_counter_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(\refresh_counter_reg[8]_i_1_n_5 ),
        .Q(refresh_counter_reg[10]),
        .R(\refresh_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_counter_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(\refresh_counter_reg[8]_i_1_n_4 ),
        .Q(refresh_counter_reg[11]),
        .R(\refresh_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_counter_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(\refresh_counter_reg[12]_i_1_n_7 ),
        .Q(refresh_counter_reg[12]),
        .R(\refresh_counter[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \refresh_counter_reg[12]_i_1 
       (.CI(\refresh_counter_reg[8]_i_1_n_0 ),
        .CO({\refresh_counter_reg[12]_i_1_n_0 ,\refresh_counter_reg[12]_i_1_n_1 ,\refresh_counter_reg[12]_i_1_n_2 ,\refresh_counter_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\refresh_counter_reg[12]_i_1_n_4 ,\refresh_counter_reg[12]_i_1_n_5 ,\refresh_counter_reg[12]_i_1_n_6 ,\refresh_counter_reg[12]_i_1_n_7 }),
        .S(refresh_counter_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_counter_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(\refresh_counter_reg[12]_i_1_n_6 ),
        .Q(refresh_counter_reg[13]),
        .R(\refresh_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_counter_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(\refresh_counter_reg[12]_i_1_n_5 ),
        .Q(refresh_counter_reg[14]),
        .R(\refresh_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_counter_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(\refresh_counter_reg[12]_i_1_n_4 ),
        .Q(refresh_counter_reg[15]),
        .R(\refresh_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_counter_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\refresh_counter_reg[16]_i_1_n_7 ),
        .Q(refresh_counter_reg[16]),
        .R(\refresh_counter[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \refresh_counter_reg[16]_i_1 
       (.CI(\refresh_counter_reg[12]_i_1_n_0 ),
        .CO(\NLW_refresh_counter_reg[16]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_refresh_counter_reg[16]_i_1_O_UNCONNECTED [3:1],\refresh_counter_reg[16]_i_1_n_7 }),
        .S({1'b0,1'b0,1'b0,refresh_counter_reg[16]}));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_counter_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\refresh_counter_reg[0]_i_2_n_6 ),
        .Q(refresh_counter_reg[1]),
        .R(\refresh_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_counter_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\refresh_counter_reg[0]_i_2_n_5 ),
        .Q(refresh_counter_reg[2]),
        .R(\refresh_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_counter_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\refresh_counter_reg[0]_i_2_n_4 ),
        .Q(refresh_counter_reg[3]),
        .R(\refresh_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_counter_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\refresh_counter_reg[4]_i_1_n_7 ),
        .Q(refresh_counter_reg[4]),
        .R(\refresh_counter[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \refresh_counter_reg[4]_i_1 
       (.CI(\refresh_counter_reg[0]_i_2_n_0 ),
        .CO({\refresh_counter_reg[4]_i_1_n_0 ,\refresh_counter_reg[4]_i_1_n_1 ,\refresh_counter_reg[4]_i_1_n_2 ,\refresh_counter_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\refresh_counter_reg[4]_i_1_n_4 ,\refresh_counter_reg[4]_i_1_n_5 ,\refresh_counter_reg[4]_i_1_n_6 ,\refresh_counter_reg[4]_i_1_n_7 }),
        .S(refresh_counter_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_counter_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\refresh_counter_reg[4]_i_1_n_6 ),
        .Q(refresh_counter_reg[5]),
        .R(\refresh_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_counter_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\refresh_counter_reg[4]_i_1_n_5 ),
        .Q(refresh_counter_reg[6]),
        .R(\refresh_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_counter_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\refresh_counter_reg[4]_i_1_n_4 ),
        .Q(refresh_counter_reg[7]),
        .R(\refresh_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_counter_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(\refresh_counter_reg[8]_i_1_n_7 ),
        .Q(refresh_counter_reg[8]),
        .R(\refresh_counter[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \refresh_counter_reg[8]_i_1 
       (.CI(\refresh_counter_reg[4]_i_1_n_0 ),
        .CO({\refresh_counter_reg[8]_i_1_n_0 ,\refresh_counter_reg[8]_i_1_n_1 ,\refresh_counter_reg[8]_i_1_n_2 ,\refresh_counter_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\refresh_counter_reg[8]_i_1_n_4 ,\refresh_counter_reg[8]_i_1_n_5 ,\refresh_counter_reg[8]_i_1_n_6 ,\refresh_counter_reg[8]_i_1_n_7 }),
        .S(refresh_counter_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \refresh_counter_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(\refresh_counter_reg[8]_i_1_n_6 ),
        .Q(refresh_counter_reg[9]),
        .R(\refresh_counter[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h001A)) 
    \seg[0]_INST_0 
       (.I0(\seg[6]_INST_0_i_2_n_0 ),
        .I1(\seg[6]_INST_0_i_1_n_0 ),
        .I2(\seg[6]_INST_0_i_3_n_0 ),
        .I3(\seg[6]_INST_0_i_4_n_0 ),
        .O(seg[0]));
  LUT3 #(
    .INIT(8'h41)) 
    \seg[1]_INST_0 
       (.I0(\seg[6]_INST_0_i_3_n_0 ),
        .I1(\seg[6]_INST_0_i_4_n_0 ),
        .I2(\seg[6]_INST_0_i_2_n_0 ),
        .O(seg[1]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \seg[2]_INST_0 
       (.I0(\seg[6]_INST_0_i_3_n_0 ),
        .I1(\seg[6]_INST_0_i_2_n_0 ),
        .I2(\seg[6]_INST_0_i_4_n_0 ),
        .O(seg[2]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h451A)) 
    \seg[3]_INST_0 
       (.I0(\seg[6]_INST_0_i_2_n_0 ),
        .I1(\seg[6]_INST_0_i_1_n_0 ),
        .I2(\seg[6]_INST_0_i_3_n_0 ),
        .I3(\seg[6]_INST_0_i_4_n_0 ),
        .O(seg[3]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h1F)) 
    \seg[4]_INST_0 
       (.I0(\seg[6]_INST_0_i_3_n_0 ),
        .I1(\seg[6]_INST_0_i_4_n_0 ),
        .I2(\seg[6]_INST_0_i_2_n_0 ),
        .O(seg[4]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h00B2)) 
    \seg[5]_INST_0 
       (.I0(\seg[6]_INST_0_i_3_n_0 ),
        .I1(\seg[6]_INST_0_i_2_n_0 ),
        .I2(\seg[6]_INST_0_i_4_n_0 ),
        .I3(\seg[6]_INST_0_i_1_n_0 ),
        .O(seg[5]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h0150)) 
    \seg[6]_INST_0 
       (.I0(\seg[6]_INST_0_i_1_n_0 ),
        .I1(\seg[6]_INST_0_i_2_n_0 ),
        .I2(\seg[6]_INST_0_i_3_n_0 ),
        .I3(\seg[6]_INST_0_i_4_n_0 ),
        .O(seg[6]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h0151)) 
    \seg[6]_INST_0_i_1 
       (.I0(\digit_select_reg_n_0_[1] ),
        .I1(\seg[6]_INST_0_i_5_n_0 ),
        .I2(\digit_select_reg_n_0_[0] ),
        .I3(\seg[6]_INST_0_i_6_n_0 ),
        .O(\seg[6]_INST_0_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hCC767EC3C87EFCC7)) 
    \seg[6]_INST_0_i_10 
       (.I0(display_value[3]),
        .I1(display_value[4]),
        .I2(display_value[6]),
        .I3(display_value[7]),
        .I4(display_value[5]),
        .I5(display_value[2]),
        .O(\seg[6]_INST_0_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h2D0F69424296F0B4)) 
    \seg[6]_INST_0_i_11 
       (.I0(\seg[6]_INST_0_i_14_n_0 ),
        .I1(display_value[3]),
        .I2(display_value[1]),
        .I3(display_value[2]),
        .I4(\seg[6]_INST_0_i_13_n_0 ),
        .I5(\seg[6]_INST_0_i_12_n_0 ),
        .O(\seg[6]_INST_0_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hA6DB5924)) 
    \seg[6]_INST_0_i_12 
       (.I0(display_value[6]),
        .I1(display_value[7]),
        .I2(display_value[5]),
        .I3(display_value[4]),
        .I4(display_value[3]),
        .O(\seg[6]_INST_0_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h3C9E793C381C6138)) 
    \seg[6]_INST_0_i_13 
       (.I0(display_value[3]),
        .I1(display_value[4]),
        .I2(display_value[6]),
        .I3(display_value[5]),
        .I4(display_value[7]),
        .I5(display_value[2]),
        .O(\seg[6]_INST_0_i_13_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h9929B96B)) 
    \seg[6]_INST_0_i_14 
       (.I0(display_value[5]),
        .I1(display_value[7]),
        .I2(display_value[6]),
        .I3(display_value[4]),
        .I4(display_value[3]),
        .O(\seg[6]_INST_0_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hCFFC4444CFFC7777)) 
    \seg[6]_INST_0_i_2 
       (.I0(\seg[6]_INST_0_i_7_n_0 ),
        .I1(\digit_select_reg_n_0_[0] ),
        .I2(display_value[7]),
        .I3(digit_hundreds__0_carry__0_n_3),
        .I4(\digit_select_reg_n_0_[1] ),
        .I5(display_value[0]),
        .O(\seg[6]_INST_0_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hFEAE)) 
    \seg[6]_INST_0_i_3 
       (.I0(\digit_select_reg_n_0_[1] ),
        .I1(\seg[6]_INST_0_i_8_n_0 ),
        .I2(\digit_select_reg_n_0_[0] ),
        .I3(\seg[6]_INST_0_i_9_n_0 ),
        .O(\seg[6]_INST_0_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0030777700304444)) 
    \seg[6]_INST_0_i_4 
       (.I0(\seg[6]_INST_0_i_10_n_0 ),
        .I1(\digit_select_reg_n_0_[0] ),
        .I2(display_value[7]),
        .I3(digit_hundreds__0_carry__0_n_3),
        .I4(\digit_select_reg_n_0_[1] ),
        .I5(\seg[6]_INST_0_i_11_n_0 ),
        .O(\seg[6]_INST_0_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hF77EBDF734FFFF34)) 
    \seg[6]_INST_0_i_5 
       (.I0(\seg[6]_INST_0_i_12_n_0 ),
        .I1(\seg[6]_INST_0_i_13_n_0 ),
        .I2(display_value[2]),
        .I3(\seg[6]_INST_0_i_14_n_0 ),
        .I4(display_value[3]),
        .I5(display_value[1]),
        .O(\seg[6]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hE7FFE7BFE7FFEF9F)) 
    \seg[6]_INST_0_i_6 
       (.I0(display_value[5]),
        .I1(display_value[7]),
        .I2(display_value[6]),
        .I3(display_value[4]),
        .I4(display_value[3]),
        .I5(display_value[2]),
        .O(\seg[6]_INST_0_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hEAA84E4E8D8DEAA8)) 
    \seg[6]_INST_0_i_7 
       (.I0(\seg[6]_INST_0_i_12_n_0 ),
        .I1(\seg[6]_INST_0_i_13_n_0 ),
        .I2(display_value[2]),
        .I3(display_value[1]),
        .I4(display_value[3]),
        .I5(\seg[6]_INST_0_i_14_n_0 ),
        .O(\seg[6]_INST_0_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hC36BC38DC34EC36B)) 
    \seg[6]_INST_0_i_8 
       (.I0(\seg[6]_INST_0_i_12_n_0 ),
        .I1(\seg[6]_INST_0_i_13_n_0 ),
        .I2(display_value[2]),
        .I3(display_value[1]),
        .I4(display_value[3]),
        .I5(\seg[6]_INST_0_i_14_n_0 ),
        .O(\seg[6]_INST_0_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h3FC3FC133F83FC3F)) 
    \seg[6]_INST_0_i_9 
       (.I0(display_value[2]),
        .I1(display_value[5]),
        .I2(display_value[7]),
        .I3(display_value[6]),
        .I4(display_value[4]),
        .I5(display_value[3]),
        .O(\seg[6]_INST_0_i_9_n_0 ));
endmodule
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
