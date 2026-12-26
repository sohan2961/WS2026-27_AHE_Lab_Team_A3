transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib activehdl/xilinx_vip
vlib activehdl/xpm
vlib activehdl/xbip_utils_v3_0_14
vlib activehdl/axi_utils_v2_0_10
vlib activehdl/xbip_pipe_v3_0_10
vlib activehdl/xbip_dsp48_wrapper_v3_0_7
vlib activehdl/mult_gen_v12_0_23
vlib activehdl/floating_point_v7_1_20
vlib activehdl/xil_defaultlib
vlib activehdl/microblaze_v11_0_15
vlib activehdl/lmb_v10_v3_0_15
vlib activehdl/lmb_bram_if_cntlr_v4_0_26
vlib activehdl/axi_lite_ipif_v3_0_4
vlib activehdl/mdm_v3_2_28
vlib activehdl/proc_sys_reset_v5_0_17
vlib activehdl/xlconstant_v1_1_10
vlib activehdl/axi_bram_ctrl_v4_1_13

vmap xilinx_vip activehdl/xilinx_vip
vmap xpm activehdl/xpm
vmap xbip_utils_v3_0_14 activehdl/xbip_utils_v3_0_14
vmap axi_utils_v2_0_10 activehdl/axi_utils_v2_0_10
vmap xbip_pipe_v3_0_10 activehdl/xbip_pipe_v3_0_10
vmap xbip_dsp48_wrapper_v3_0_7 activehdl/xbip_dsp48_wrapper_v3_0_7
vmap mult_gen_v12_0_23 activehdl/mult_gen_v12_0_23
vmap floating_point_v7_1_20 activehdl/floating_point_v7_1_20
vmap xil_defaultlib activehdl/xil_defaultlib
vmap microblaze_v11_0_15 activehdl/microblaze_v11_0_15
vmap lmb_v10_v3_0_15 activehdl/lmb_v10_v3_0_15
vmap lmb_bram_if_cntlr_v4_0_26 activehdl/lmb_bram_if_cntlr_v4_0_26
vmap axi_lite_ipif_v3_0_4 activehdl/axi_lite_ipif_v3_0_4
vmap mdm_v3_2_28 activehdl/mdm_v3_2_28
vmap proc_sys_reset_v5_0_17 activehdl/proc_sys_reset_v5_0_17
vmap xlconstant_v1_1_10 activehdl/xlconstant_v1_1_10
vmap axi_bram_ctrl_v4_1_13 activehdl/axi_bram_ctrl_v4_1_13

vlog -work xilinx_vip  -sv2k12 "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_7 -l mult_gen_v12_0_23 -l floating_point_v7_1_20 -l xil_defaultlib -l microblaze_v11_0_15 -l lmb_v10_v3_0_15 -l lmb_bram_if_cntlr_v4_0_26 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_28 -l proc_sys_reset_v5_0_17 -l xlconstant_v1_1_10 -l axi_bram_ctrl_v4_1_13 \
"C:/Xilinx/2025.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"C:/Xilinx/2025.1/Vivado/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"C:/Xilinx/2025.1/Vivado/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"C:/Xilinx/2025.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"C:/Xilinx/2025.1/Vivado/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"C:/Xilinx/2025.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"C:/Xilinx/2025.1/Vivado/data/xilinx_vip/hdl/axi_vip_if.sv" \
"C:/Xilinx/2025.1/Vivado/data/xilinx_vip/hdl/clk_vip_if.sv" \
"C:/Xilinx/2025.1/Vivado/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -sv2k12 "+incdir+../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../tt.gen/sources_1/bd/transformer_system/ip/transformer_system_attention_top_0_0/drivers/attention_top_v1_0/src" "+incdir+../../../../tt.gen/sources_1/bd/transformer_system/ipshared/a9be" "+incdir+../../../../tt.gen/sources_1/bd/transformer_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../tt.gen/sources_1/bd/transformer_system/ipshared/a8e4/hdl/verilog" "+incdir+../../../../tt.gen/sources_1/bd/transformer_system/ipshared/ec67/hdl" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_7 -l mult_gen_v12_0_23 -l floating_point_v7_1_20 -l xil_defaultlib -l microblaze_v11_0_15 -l lmb_v10_v3_0_15 -l lmb_bram_if_cntlr_v4_0_26 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_28 -l proc_sys_reset_v5_0_17 -l xlconstant_v1_1_10 -l axi_bram_ctrl_v4_1_13 \
"C:/Xilinx/2025.1/Vivado/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"C:/Xilinx/2025.1/Vivado/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"C:/Xilinx/2025.1/Vivado/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  \
"C:/Xilinx/2025.1/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work xbip_utils_v3_0_14 -93  \
"../../../../tt.gen/sources_1/bd/transformer_system/ip/transformer_system_attention_top_0_0/hdl/ip/attention_top_fadd_32ns_32ns_32_7_full_dsp_1_ip/hdl/xbip_utils_v3_0_vh_rfs.vhd" \

vcom -work axi_utils_v2_0_10 -93  \
"../../../../tt.gen/sources_1/bd/transformer_system/ip/transformer_system_attention_top_0_0/hdl/ip/attention_top_fadd_32ns_32ns_32_7_full_dsp_1_ip/hdl/axi_utils_v2_0_vh_rfs.vhd" \

vcom -work xbip_pipe_v3_0_10 -93  \
"../../../../tt.gen/sources_1/bd/transformer_system/ip/transformer_system_attention_top_0_0/hdl/ip/attention_top_fadd_32ns_32ns_32_7_full_dsp_1_ip/hdl/xbip_pipe_v3_0_vh_rfs.vhd" \

vcom -work xbip_dsp48_wrapper_v3_0_7 -93  \
"../../../../tt.gen/sources_1/bd/transformer_system/ip/transformer_system_attention_top_0_0/hdl/ip/attention_top_fadd_32ns_32ns_32_7_full_dsp_1_ip/hdl/xbip_dsp48_wrapper_v3_0_vh_rfs.vhd" \

vcom -work mult_gen_v12_0_23 -93  \
"../../../../tt.gen/sources_1/bd/transformer_system/ip/transformer_system_attention_top_0_0/hdl/ip/attention_top_fadd_32ns_32ns_32_7_full_dsp_1_ip/hdl/mult_gen_v12_0_vh_rfs.vhd" \

vcom -work floating_point_v7_1_20 -93  \
"../../../../tt.gen/sources_1/bd/transformer_system/ip/transformer_system_attention_top_0_0/hdl/ip/attention_top_fadd_32ns_32ns_32_7_full_dsp_1_ip/hdl/floating_point_v7_1_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../bd/transformer_system/ip/transformer_system_attention_top_0_0/hdl/ip/attention_top_fadd_32ns_32ns_32_7_full_dsp_1_ip/sim/attention_top_fadd_32ns_32ns_32_7_full_dsp_1_ip.vhd" \
"../../../bd/transformer_system/ip/transformer_system_attention_top_0_0/hdl/ip/attention_top_faddfsub_32ns_32ns_32_7_full_dsp_1_ip/sim/attention_top_faddfsub_32ns_32ns_32_7_full_dsp_1_ip.vhd" \
"../../../bd/transformer_system/ip/transformer_system_attention_top_0_0/hdl/ip/attention_top_fcmp_32ns_32ns_1_2_no_dsp_1_ip/sim/attention_top_fcmp_32ns_32ns_1_2_no_dsp_1_ip.vhd" \
"../../../bd/transformer_system/ip/transformer_system_attention_top_0_0/hdl/ip/attention_top_fdiv_32ns_32ns_32_16_no_dsp_1_ip/sim/attention_top_fdiv_32ns_32ns_32_16_no_dsp_1_ip.vhd" \
"../../../bd/transformer_system/ip/transformer_system_attention_top_0_0/hdl/ip/attention_top_fexp_32ns_32ns_32_10_full_dsp_1_ip/sim/attention_top_fexp_32ns_32ns_32_10_full_dsp_1_ip.vhd" \
"../../../bd/transformer_system/ip/transformer_system_attention_top_0_0/hdl/ip/attention_top_fmul_32ns_32ns_32_4_max_dsp_1_ip/sim/attention_top_fmul_32ns_32ns_32_4_max_dsp_1_ip.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_attention_block.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_attention_block_Pipeline_VITIS_LOOP_85_2.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_attention_block_Pipeline_VITIS_LOOP_94_4.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_attention_block_Pipeline_VITIS_LOOP_99_5.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_attention_block_Pipeline_VITIS_LOOP_104_6_VITIS_LOOP_105_7.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_attention_block_probability_0_RAM_AUTO_1R1W.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_attention_block_v_RAM_AUTO_1R1W.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_attention_top_Pipeline_VITIS_LOOP_22_1.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_attention_top_Pipeline_VITIS_LOOP_24_2.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_attention_top_Pipeline_VITIS_LOOP_27_3.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_control_s_axi.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_fadd_32ns_32ns_32_7_full_dsp_1.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_faddfsub_32ns_32ns_32_7_full_dsp_1.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_fcmp_32ns_32ns_1_2_no_dsp_1.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_fdiv_32ns_32ns_32_16_no_dsp_1.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_fexp_32ns_32ns_32_10_full_dsp_1.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_flow_control_loop_pipe_sequential_init.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_fmul_32ns_32ns_32_4_max_dsp_1.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_gmem_m_axi.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_mul_10ns_12ns_21_1_1.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_project_output_limited.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_project_output_limited_Pipeline_VITIS_LOOP_54_1_VITIS_LOOP_55_2.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_project_qkv_limited.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_sparsemux_17_3_32_1_1.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_sparsemux_33_4_32_1_1.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_sparsemux_35_5_32_1_1.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_urem_10ns_6ns_5_14_1.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_w_1_RAM_AUTO_1R1W.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_w_RAM_AUTO_1R1W.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top_y_RAM_AUTO_1R1W.vhd" \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/7eb7/hdl/vhdl/attention_top.vhd" \
"../../../bd/transformer_system/ip/transformer_system_attention_top_0_0/sim/transformer_system_attention_top_0_0.vhd" \

vcom -work microblaze_v11_0_15 -93  \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/75f6/hdl/microblaze_v11_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../bd/transformer_system/ip/transformer_system_microblaze_0_0/sim/transformer_system_microblaze_0_0.vhd" \

vcom -work lmb_v10_v3_0_15 -93  \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/b1c4/hdl/lmb_v10_v3_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../bd/transformer_system/ip/transformer_system_dlmb_v10_0/sim/transformer_system_dlmb_v10_0.vhd" \
"../../../bd/transformer_system/ip/transformer_system_ilmb_v10_0/sim/transformer_system_ilmb_v10_0.vhd" \

vcom -work lmb_bram_if_cntlr_v4_0_26 -93  \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/0e64/hdl/lmb_bram_if_cntlr_v4_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../bd/transformer_system/ip/transformer_system_dlmb_bram_if_cntlr_0/sim/transformer_system_dlmb_bram_if_cntlr_0.vhd" \
"../../../bd/transformer_system/ip/transformer_system_ilmb_bram_if_cntlr_0/sim/transformer_system_ilmb_bram_if_cntlr_0.vhd" \
"../../../bd/transformer_system/ip/transformer_system_lmb_bram_0/transformer_system_lmb_bram_0_sim_netlist.vhdl" \

vcom -work axi_lite_ipif_v3_0_4 -93  \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/66ea/hdl/axi_lite_ipif_v3_0_vh_rfs.vhd" \

vcom -work mdm_v3_2_28 -93  \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/00dd/hdl/mdm_v3_2_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../bd/transformer_system/ip/transformer_system_mdm_1_0/sim/transformer_system_mdm_1_0.vhd" \
"../../../bd/transformer_system/ip/transformer_system_clk_wiz_1_0/transformer_system_clk_wiz_1_0_sim_netlist.vhdl" \

vcom -work proc_sys_reset_v5_0_17 -93  \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/9438/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../bd/transformer_system/ip/transformer_system_rst_clk_wiz_1_100M_0/sim/transformer_system_rst_clk_wiz_1_100M_0.vhd" \
"../../../bd/transformer_system/ip/transformer_system_util_vector_logic_0_0/transformer_system_util_vector_logic_0_0_sim_netlist.vhdl" \

vlog -work xlconstant_v1_1_10  -v2k5 "+incdir+../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../tt.gen/sources_1/bd/transformer_system/ip/transformer_system_attention_top_0_0/drivers/attention_top_v1_0/src" "+incdir+../../../../tt.gen/sources_1/bd/transformer_system/ipshared/a9be" "+incdir+../../../../tt.gen/sources_1/bd/transformer_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../tt.gen/sources_1/bd/transformer_system/ipshared/a8e4/hdl/verilog" "+incdir+../../../../tt.gen/sources_1/bd/transformer_system/ipshared/ec67/hdl" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_7 -l mult_gen_v12_0_23 -l floating_point_v7_1_20 -l xil_defaultlib -l microblaze_v11_0_15 -l lmb_v10_v3_0_15 -l lmb_bram_if_cntlr_v4_0_26 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_28 -l proc_sys_reset_v5_0_17 -l xlconstant_v1_1_10 -l axi_bram_ctrl_v4_1_13 \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/a165/hdl/xlconstant_v1_1_vl_rfs.v" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../../../tt.gen/sources_1/bd/transformer_system/ip/transformer_system_attention_top_0_0/drivers/attention_top_v1_0/src" "+incdir+../../../../tt.gen/sources_1/bd/transformer_system/ipshared/a9be" "+incdir+../../../../tt.gen/sources_1/bd/transformer_system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../tt.gen/sources_1/bd/transformer_system/ipshared/a8e4/hdl/verilog" "+incdir+../../../../tt.gen/sources_1/bd/transformer_system/ipshared/ec67/hdl" "+incdir+C:/Xilinx/2025.1/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xbip_utils_v3_0_14 -l axi_utils_v2_0_10 -l xbip_pipe_v3_0_10 -l xbip_dsp48_wrapper_v3_0_7 -l mult_gen_v12_0_23 -l floating_point_v7_1_20 -l xil_defaultlib -l microblaze_v11_0_15 -l lmb_v10_v3_0_15 -l lmb_bram_if_cntlr_v4_0_26 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_28 -l proc_sys_reset_v5_0_17 -l xlconstant_v1_1_10 -l axi_bram_ctrl_v4_1_13 \
"../../../bd/transformer_system/ip/transformer_system_xlconstant_0_0/sim/transformer_system_xlconstant_0_0.v" \

vcom -work xil_defaultlib -93  \
"../../../bd/transformer_system/ip/transformer_system_axi_smc_0/transformer_system_axi_smc_0_sim_netlist.vhdl" \

vcom -work axi_bram_ctrl_v4_1_13 -93  \
"../../../../tt.gen/sources_1/bd/transformer_system/ipshared/2f03/hdl/axi_bram_ctrl_v4_1_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../bd/transformer_system/ip/transformer_system_axi_bram_ctrl_0_0/sim/transformer_system_axi_bram_ctrl_0_0.vhd" \
"../../../bd/transformer_system/ip/transformer_system_axi_bram_ctrl_0_bram_0/transformer_system_axi_bram_ctrl_0_bram_0_sim_netlist.vhdl" \
"../../../bd/transformer_system/ip/transformer_system_axi_smc_1_0/transformer_system_axi_smc_1_0_sim_netlist.vhdl" \
"../../../bd/transformer_system/sim/transformer_system.vhd" \

vlog -work xil_defaultlib \
"glbl.v"

