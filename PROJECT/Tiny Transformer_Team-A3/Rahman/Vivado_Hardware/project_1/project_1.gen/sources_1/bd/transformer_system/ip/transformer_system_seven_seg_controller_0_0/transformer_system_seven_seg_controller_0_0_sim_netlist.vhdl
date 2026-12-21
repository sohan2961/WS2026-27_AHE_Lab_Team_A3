-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
-- Date        : Sun Dec 13 15:47:17 2026
-- Host        : DESKTOP-4GS9OU6 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/A3/tt_uart/project_1/project_1.gen/sources_1/bd/transformer_system/ip/transformer_system_seven_seg_controller_0_0/transformer_system_seven_seg_controller_0_0_sim_netlist.vhdl
-- Design      : transformer_system_seven_seg_controller_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a100tcsg324-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity transformer_system_seven_seg_controller_0_0_seven_seg_controller is
  port (
    seg : out STD_LOGIC_VECTOR ( 6 downto 0 );
    an : out STD_LOGIC_VECTOR ( 2 downto 0 );
    resetn : in STD_LOGIC;
    clk : in STD_LOGIC;
    result_in : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of transformer_system_seven_seg_controller_0_0_seven_seg_controller : entity is "seven_seg_controller";
end transformer_system_seven_seg_controller_0_0_seven_seg_controller;

architecture STRUCTURE of transformer_system_seven_seg_controller_0_0_seven_seg_controller is
  signal \digit_hundreds__0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \digit_hundreds__0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \digit_hundreds__0_carry__0_n_3\ : STD_LOGIC;
  signal \digit_hundreds__0_carry_i_1_n_0\ : STD_LOGIC;
  signal \digit_hundreds__0_carry_i_2_n_0\ : STD_LOGIC;
  signal \digit_hundreds__0_carry_i_3_n_0\ : STD_LOGIC;
  signal \digit_hundreds__0_carry_i_4_n_0\ : STD_LOGIC;
  signal \digit_hundreds__0_carry_i_5_n_0\ : STD_LOGIC;
  signal \digit_hundreds__0_carry_i_6_n_0\ : STD_LOGIC;
  signal \digit_hundreds__0_carry_n_0\ : STD_LOGIC;
  signal \digit_hundreds__0_carry_n_1\ : STD_LOGIC;
  signal \digit_hundreds__0_carry_n_2\ : STD_LOGIC;
  signal \digit_hundreds__0_carry_n_3\ : STD_LOGIC;
  signal digit_select : STD_LOGIC;
  signal \digit_select[0]_i_1_n_0\ : STD_LOGIC;
  signal \digit_select[1]_i_1_n_0\ : STD_LOGIC;
  signal \digit_select[1]_i_3_n_0\ : STD_LOGIC;
  signal \digit_select[1]_i_4_n_0\ : STD_LOGIC;
  signal \digit_select[1]_i_5_n_0\ : STD_LOGIC;
  signal \digit_select_reg_n_0_[0]\ : STD_LOGIC;
  signal \digit_select_reg_n_0_[1]\ : STD_LOGIC;
  signal display_value : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \display_value[7]_i_1_n_0\ : STD_LOGIC;
  signal display_value_0 : STD_LOGIC;
  signal \refresh_counter[0]_i_1_n_0\ : STD_LOGIC;
  signal \refresh_counter[0]_i_3_n_0\ : STD_LOGIC;
  signal refresh_counter_reg : STD_LOGIC_VECTOR ( 16 downto 0 );
  signal \refresh_counter_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \refresh_counter_reg[0]_i_2_n_1\ : STD_LOGIC;
  signal \refresh_counter_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \refresh_counter_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \refresh_counter_reg[0]_i_2_n_4\ : STD_LOGIC;
  signal \refresh_counter_reg[0]_i_2_n_5\ : STD_LOGIC;
  signal \refresh_counter_reg[0]_i_2_n_6\ : STD_LOGIC;
  signal \refresh_counter_reg[0]_i_2_n_7\ : STD_LOGIC;
  signal \refresh_counter_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \refresh_counter_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \refresh_counter_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \refresh_counter_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \refresh_counter_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \refresh_counter_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \refresh_counter_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \refresh_counter_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \refresh_counter_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \refresh_counter_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \refresh_counter_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \refresh_counter_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \refresh_counter_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \refresh_counter_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \refresh_counter_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \refresh_counter_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \refresh_counter_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \refresh_counter_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \refresh_counter_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \refresh_counter_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \refresh_counter_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \refresh_counter_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \refresh_counter_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \refresh_counter_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \refresh_counter_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal \seg[6]_INST_0_i_10_n_0\ : STD_LOGIC;
  signal \seg[6]_INST_0_i_11_n_0\ : STD_LOGIC;
  signal \seg[6]_INST_0_i_12_n_0\ : STD_LOGIC;
  signal \seg[6]_INST_0_i_13_n_0\ : STD_LOGIC;
  signal \seg[6]_INST_0_i_14_n_0\ : STD_LOGIC;
  signal \seg[6]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \seg[6]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \seg[6]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \seg[6]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \seg[6]_INST_0_i_5_n_0\ : STD_LOGIC;
  signal \seg[6]_INST_0_i_6_n_0\ : STD_LOGIC;
  signal \seg[6]_INST_0_i_7_n_0\ : STD_LOGIC;
  signal \seg[6]_INST_0_i_8_n_0\ : STD_LOGIC;
  signal \seg[6]_INST_0_i_9_n_0\ : STD_LOGIC;
  signal \NLW_digit_hundreds__0_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_digit_hundreds__0_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_digit_hundreds__0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_refresh_counter_reg[16]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_refresh_counter_reg[16]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \an[1]_INST_0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \an[2]_INST_0\ : label is "soft_lutpair1";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \digit_hundreds__0_carry\ : label is 35;
  attribute ADDER_THRESHOLD of \digit_hundreds__0_carry__0\ : label is 35;
  attribute SOFT_HLUTNM of \digit_select[0]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \digit_select[1]_i_1\ : label is "soft_lutpair2";
  attribute ADDER_THRESHOLD of \refresh_counter_reg[0]_i_2\ : label is 11;
  attribute ADDER_THRESHOLD of \refresh_counter_reg[12]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \refresh_counter_reg[16]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \refresh_counter_reg[4]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \refresh_counter_reg[8]_i_1\ : label is 11;
  attribute SOFT_HLUTNM of \seg[0]_INST_0\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \seg[2]_INST_0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \seg[3]_INST_0\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \seg[4]_INST_0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \seg[5]_INST_0\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \seg[6]_INST_0\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \seg[6]_INST_0_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \seg[6]_INST_0_i_12\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \seg[6]_INST_0_i_14\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \seg[6]_INST_0_i_3\ : label is "soft_lutpair5";
begin
\an[0]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \digit_select_reg_n_0_[1]\,
      I1 => \digit_select_reg_n_0_[0]\,
      O => an(0)
    );
\an[1]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \digit_select_reg_n_0_[1]\,
      I1 => \digit_select_reg_n_0_[0]\,
      O => an(1)
    );
\an[2]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \digit_select_reg_n_0_[0]\,
      I1 => \digit_select_reg_n_0_[1]\,
      O => an(2)
    );
\digit_hundreds__0_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \digit_hundreds__0_carry_n_0\,
      CO(2) => \digit_hundreds__0_carry_n_1\,
      CO(1) => \digit_hundreds__0_carry_n_2\,
      CO(0) => \digit_hundreds__0_carry_n_3\,
      CYINIT => '0',
      DI(3) => \digit_hundreds__0_carry_i_1_n_0\,
      DI(2 downto 1) => B"00",
      DI(0) => \digit_hundreds__0_carry_i_2_n_0\,
      O(3 downto 0) => \NLW_digit_hundreds__0_carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \digit_hundreds__0_carry_i_3_n_0\,
      S(2) => \digit_hundreds__0_carry_i_4_n_0\,
      S(1) => \digit_hundreds__0_carry_i_5_n_0\,
      S(0) => \digit_hundreds__0_carry_i_6_n_0\
    );
\digit_hundreds__0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \digit_hundreds__0_carry_n_0\,
      CO(3 downto 1) => \NLW_digit_hundreds__0_carry__0_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \digit_hundreds__0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \digit_hundreds__0_carry__0_i_1_n_0\,
      O(3 downto 0) => \NLW_digit_hundreds__0_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 1) => B"000",
      S(0) => \digit_hundreds__0_carry__0_i_2_n_0\
    );
\digit_hundreds__0_carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => display_value(7),
      O => \digit_hundreds__0_carry__0_i_1_n_0\
    );
\digit_hundreds__0_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => display_value(6),
      I1 => display_value(7),
      O => \digit_hundreds__0_carry__0_i_2_n_0\
    );
\digit_hundreds__0_carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => display_value(7),
      I1 => display_value(5),
      O => \digit_hundreds__0_carry_i_1_n_0\
    );
\digit_hundreds__0_carry_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => display_value(3),
      O => \digit_hundreds__0_carry_i_2_n_0\
    );
\digit_hundreds__0_carry_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C9"
    )
        port map (
      I0 => display_value(5),
      I1 => display_value(6),
      I2 => display_value(7),
      O => \digit_hundreds__0_carry_i_3_n_0\
    );
\digit_hundreds__0_carry_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => display_value(5),
      I1 => display_value(7),
      O => \digit_hundreds__0_carry_i_4_n_0\
    );
\digit_hundreds__0_carry_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => display_value(4),
      O => \digit_hundreds__0_carry_i_5_n_0\
    );
\digit_hundreds__0_carry_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D2"
    )
        port map (
      I0 => display_value(2),
      I1 => display_value(7),
      I2 => display_value(3),
      O => \digit_hundreds__0_carry_i_6_n_0\
    );
\digit_select[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2600"
    )
        port map (
      I0 => \digit_select_reg_n_0_[0]\,
      I1 => digit_select,
      I2 => \digit_select_reg_n_0_[1]\,
      I3 => resetn,
      O => \digit_select[0]_i_1_n_0\
    );
\digit_select[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6200"
    )
        port map (
      I0 => \digit_select_reg_n_0_[1]\,
      I1 => digit_select,
      I2 => \digit_select_reg_n_0_[0]\,
      I3 => resetn,
      O => \digit_select[1]_i_1_n_0\
    );
\digit_select[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000020000000000"
    )
        port map (
      I0 => \digit_select[1]_i_3_n_0\,
      I1 => \digit_select[1]_i_4_n_0\,
      I2 => \digit_select[1]_i_5_n_0\,
      I3 => refresh_counter_reg(4),
      I4 => refresh_counter_reg(8),
      I5 => refresh_counter_reg(1),
      O => digit_select
    );
\digit_select[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000800000000000"
    )
        port map (
      I0 => refresh_counter_reg(7),
      I1 => refresh_counter_reg(0),
      I2 => refresh_counter_reg(10),
      I3 => refresh_counter_reg(16),
      I4 => refresh_counter_reg(14),
      I5 => refresh_counter_reg(9),
      O => \digit_select[1]_i_3_n_0\
    );
\digit_select[1]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => refresh_counter_reg(11),
      I1 => refresh_counter_reg(6),
      I2 => refresh_counter_reg(12),
      I3 => refresh_counter_reg(13),
      O => \digit_select[1]_i_4_n_0\
    );
\digit_select[1]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF7F"
    )
        port map (
      I0 => refresh_counter_reg(15),
      I1 => refresh_counter_reg(2),
      I2 => refresh_counter_reg(3),
      I3 => refresh_counter_reg(5),
      O => \digit_select[1]_i_5_n_0\
    );
\digit_select_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \digit_select[0]_i_1_n_0\,
      Q => \digit_select_reg_n_0_[0]\,
      R => '0'
    );
\digit_select_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \digit_select[1]_i_1_n_0\,
      Q => \digit_select_reg_n_0_[1]\,
      R => '0'
    );
\display_value[7]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => resetn,
      O => \display_value[7]_i_1_n_0\
    );
\display_value[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => digit_select,
      I1 => \digit_select_reg_n_0_[1]\,
      I2 => \digit_select_reg_n_0_[0]\,
      O => display_value_0
    );
\display_value_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => display_value_0,
      D => result_in(0),
      Q => display_value(0),
      R => \display_value[7]_i_1_n_0\
    );
\display_value_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => display_value_0,
      D => result_in(1),
      Q => display_value(1),
      R => \display_value[7]_i_1_n_0\
    );
\display_value_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => display_value_0,
      D => result_in(2),
      Q => display_value(2),
      R => \display_value[7]_i_1_n_0\
    );
\display_value_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => display_value_0,
      D => result_in(3),
      Q => display_value(3),
      R => \display_value[7]_i_1_n_0\
    );
\display_value_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => display_value_0,
      D => result_in(4),
      Q => display_value(4),
      R => \display_value[7]_i_1_n_0\
    );
\display_value_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => display_value_0,
      D => result_in(5),
      Q => display_value(5),
      R => \display_value[7]_i_1_n_0\
    );
\display_value_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => display_value_0,
      D => result_in(6),
      Q => display_value(6),
      R => \display_value[7]_i_1_n_0\
    );
\display_value_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => display_value_0,
      D => result_in(7),
      Q => display_value(7),
      R => \display_value[7]_i_1_n_0\
    );
\refresh_counter[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => digit_select,
      I1 => resetn,
      O => \refresh_counter[0]_i_1_n_0\
    );
\refresh_counter[0]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => refresh_counter_reg(0),
      O => \refresh_counter[0]_i_3_n_0\
    );
\refresh_counter_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \refresh_counter_reg[0]_i_2_n_7\,
      Q => refresh_counter_reg(0),
      R => \refresh_counter[0]_i_1_n_0\
    );
\refresh_counter_reg[0]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \refresh_counter_reg[0]_i_2_n_0\,
      CO(2) => \refresh_counter_reg[0]_i_2_n_1\,
      CO(1) => \refresh_counter_reg[0]_i_2_n_2\,
      CO(0) => \refresh_counter_reg[0]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \refresh_counter_reg[0]_i_2_n_4\,
      O(2) => \refresh_counter_reg[0]_i_2_n_5\,
      O(1) => \refresh_counter_reg[0]_i_2_n_6\,
      O(0) => \refresh_counter_reg[0]_i_2_n_7\,
      S(3 downto 1) => refresh_counter_reg(3 downto 1),
      S(0) => \refresh_counter[0]_i_3_n_0\
    );
\refresh_counter_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \refresh_counter_reg[8]_i_1_n_5\,
      Q => refresh_counter_reg(10),
      R => \refresh_counter[0]_i_1_n_0\
    );
\refresh_counter_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \refresh_counter_reg[8]_i_1_n_4\,
      Q => refresh_counter_reg(11),
      R => \refresh_counter[0]_i_1_n_0\
    );
\refresh_counter_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \refresh_counter_reg[12]_i_1_n_7\,
      Q => refresh_counter_reg(12),
      R => \refresh_counter[0]_i_1_n_0\
    );
\refresh_counter_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \refresh_counter_reg[8]_i_1_n_0\,
      CO(3) => \refresh_counter_reg[12]_i_1_n_0\,
      CO(2) => \refresh_counter_reg[12]_i_1_n_1\,
      CO(1) => \refresh_counter_reg[12]_i_1_n_2\,
      CO(0) => \refresh_counter_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \refresh_counter_reg[12]_i_1_n_4\,
      O(2) => \refresh_counter_reg[12]_i_1_n_5\,
      O(1) => \refresh_counter_reg[12]_i_1_n_6\,
      O(0) => \refresh_counter_reg[12]_i_1_n_7\,
      S(3 downto 0) => refresh_counter_reg(15 downto 12)
    );
\refresh_counter_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \refresh_counter_reg[12]_i_1_n_6\,
      Q => refresh_counter_reg(13),
      R => \refresh_counter[0]_i_1_n_0\
    );
\refresh_counter_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \refresh_counter_reg[12]_i_1_n_5\,
      Q => refresh_counter_reg(14),
      R => \refresh_counter[0]_i_1_n_0\
    );
\refresh_counter_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \refresh_counter_reg[12]_i_1_n_4\,
      Q => refresh_counter_reg(15),
      R => \refresh_counter[0]_i_1_n_0\
    );
\refresh_counter_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \refresh_counter_reg[16]_i_1_n_7\,
      Q => refresh_counter_reg(16),
      R => \refresh_counter[0]_i_1_n_0\
    );
\refresh_counter_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \refresh_counter_reg[12]_i_1_n_0\,
      CO(3 downto 0) => \NLW_refresh_counter_reg[16]_i_1_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_refresh_counter_reg[16]_i_1_O_UNCONNECTED\(3 downto 1),
      O(0) => \refresh_counter_reg[16]_i_1_n_7\,
      S(3 downto 1) => B"000",
      S(0) => refresh_counter_reg(16)
    );
\refresh_counter_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \refresh_counter_reg[0]_i_2_n_6\,
      Q => refresh_counter_reg(1),
      R => \refresh_counter[0]_i_1_n_0\
    );
\refresh_counter_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \refresh_counter_reg[0]_i_2_n_5\,
      Q => refresh_counter_reg(2),
      R => \refresh_counter[0]_i_1_n_0\
    );
\refresh_counter_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \refresh_counter_reg[0]_i_2_n_4\,
      Q => refresh_counter_reg(3),
      R => \refresh_counter[0]_i_1_n_0\
    );
\refresh_counter_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \refresh_counter_reg[4]_i_1_n_7\,
      Q => refresh_counter_reg(4),
      R => \refresh_counter[0]_i_1_n_0\
    );
\refresh_counter_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \refresh_counter_reg[0]_i_2_n_0\,
      CO(3) => \refresh_counter_reg[4]_i_1_n_0\,
      CO(2) => \refresh_counter_reg[4]_i_1_n_1\,
      CO(1) => \refresh_counter_reg[4]_i_1_n_2\,
      CO(0) => \refresh_counter_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \refresh_counter_reg[4]_i_1_n_4\,
      O(2) => \refresh_counter_reg[4]_i_1_n_5\,
      O(1) => \refresh_counter_reg[4]_i_1_n_6\,
      O(0) => \refresh_counter_reg[4]_i_1_n_7\,
      S(3 downto 0) => refresh_counter_reg(7 downto 4)
    );
\refresh_counter_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \refresh_counter_reg[4]_i_1_n_6\,
      Q => refresh_counter_reg(5),
      R => \refresh_counter[0]_i_1_n_0\
    );
\refresh_counter_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \refresh_counter_reg[4]_i_1_n_5\,
      Q => refresh_counter_reg(6),
      R => \refresh_counter[0]_i_1_n_0\
    );
\refresh_counter_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \refresh_counter_reg[4]_i_1_n_4\,
      Q => refresh_counter_reg(7),
      R => \refresh_counter[0]_i_1_n_0\
    );
\refresh_counter_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \refresh_counter_reg[8]_i_1_n_7\,
      Q => refresh_counter_reg(8),
      R => \refresh_counter[0]_i_1_n_0\
    );
\refresh_counter_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \refresh_counter_reg[4]_i_1_n_0\,
      CO(3) => \refresh_counter_reg[8]_i_1_n_0\,
      CO(2) => \refresh_counter_reg[8]_i_1_n_1\,
      CO(1) => \refresh_counter_reg[8]_i_1_n_2\,
      CO(0) => \refresh_counter_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \refresh_counter_reg[8]_i_1_n_4\,
      O(2) => \refresh_counter_reg[8]_i_1_n_5\,
      O(1) => \refresh_counter_reg[8]_i_1_n_6\,
      O(0) => \refresh_counter_reg[8]_i_1_n_7\,
      S(3 downto 0) => refresh_counter_reg(11 downto 8)
    );
\refresh_counter_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \refresh_counter_reg[8]_i_1_n_6\,
      Q => refresh_counter_reg(9),
      R => \refresh_counter[0]_i_1_n_0\
    );
\seg[0]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"001A"
    )
        port map (
      I0 => \seg[6]_INST_0_i_2_n_0\,
      I1 => \seg[6]_INST_0_i_1_n_0\,
      I2 => \seg[6]_INST_0_i_3_n_0\,
      I3 => \seg[6]_INST_0_i_4_n_0\,
      O => seg(0)
    );
\seg[1]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"41"
    )
        port map (
      I0 => \seg[6]_INST_0_i_3_n_0\,
      I1 => \seg[6]_INST_0_i_4_n_0\,
      I2 => \seg[6]_INST_0_i_2_n_0\,
      O => seg(1)
    );
\seg[2]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \seg[6]_INST_0_i_3_n_0\,
      I1 => \seg[6]_INST_0_i_2_n_0\,
      I2 => \seg[6]_INST_0_i_4_n_0\,
      O => seg(2)
    );
\seg[3]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"451A"
    )
        port map (
      I0 => \seg[6]_INST_0_i_2_n_0\,
      I1 => \seg[6]_INST_0_i_1_n_0\,
      I2 => \seg[6]_INST_0_i_3_n_0\,
      I3 => \seg[6]_INST_0_i_4_n_0\,
      O => seg(3)
    );
\seg[4]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"1F"
    )
        port map (
      I0 => \seg[6]_INST_0_i_3_n_0\,
      I1 => \seg[6]_INST_0_i_4_n_0\,
      I2 => \seg[6]_INST_0_i_2_n_0\,
      O => seg(4)
    );
\seg[5]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00B2"
    )
        port map (
      I0 => \seg[6]_INST_0_i_3_n_0\,
      I1 => \seg[6]_INST_0_i_2_n_0\,
      I2 => \seg[6]_INST_0_i_4_n_0\,
      I3 => \seg[6]_INST_0_i_1_n_0\,
      O => seg(5)
    );
\seg[6]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0150"
    )
        port map (
      I0 => \seg[6]_INST_0_i_1_n_0\,
      I1 => \seg[6]_INST_0_i_2_n_0\,
      I2 => \seg[6]_INST_0_i_3_n_0\,
      I3 => \seg[6]_INST_0_i_4_n_0\,
      O => seg(6)
    );
\seg[6]_INST_0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0151"
    )
        port map (
      I0 => \digit_select_reg_n_0_[1]\,
      I1 => \seg[6]_INST_0_i_5_n_0\,
      I2 => \digit_select_reg_n_0_[0]\,
      I3 => \seg[6]_INST_0_i_6_n_0\,
      O => \seg[6]_INST_0_i_1_n_0\
    );
\seg[6]_INST_0_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CC767EC3C87EFCC7"
    )
        port map (
      I0 => display_value(3),
      I1 => display_value(4),
      I2 => display_value(6),
      I3 => display_value(7),
      I4 => display_value(5),
      I5 => display_value(2),
      O => \seg[6]_INST_0_i_10_n_0\
    );
\seg[6]_INST_0_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2D0F69424296F0B4"
    )
        port map (
      I0 => \seg[6]_INST_0_i_14_n_0\,
      I1 => display_value(3),
      I2 => display_value(1),
      I3 => display_value(2),
      I4 => \seg[6]_INST_0_i_13_n_0\,
      I5 => \seg[6]_INST_0_i_12_n_0\,
      O => \seg[6]_INST_0_i_11_n_0\
    );
\seg[6]_INST_0_i_12\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A6DB5924"
    )
        port map (
      I0 => display_value(6),
      I1 => display_value(7),
      I2 => display_value(5),
      I3 => display_value(4),
      I4 => display_value(3),
      O => \seg[6]_INST_0_i_12_n_0\
    );
\seg[6]_INST_0_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3C9E793C381C6138"
    )
        port map (
      I0 => display_value(3),
      I1 => display_value(4),
      I2 => display_value(6),
      I3 => display_value(5),
      I4 => display_value(7),
      I5 => display_value(2),
      O => \seg[6]_INST_0_i_13_n_0\
    );
\seg[6]_INST_0_i_14\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"9929B96B"
    )
        port map (
      I0 => display_value(5),
      I1 => display_value(7),
      I2 => display_value(6),
      I3 => display_value(4),
      I4 => display_value(3),
      O => \seg[6]_INST_0_i_14_n_0\
    );
\seg[6]_INST_0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFFC4444CFFC7777"
    )
        port map (
      I0 => \seg[6]_INST_0_i_7_n_0\,
      I1 => \digit_select_reg_n_0_[0]\,
      I2 => display_value(7),
      I3 => \digit_hundreds__0_carry__0_n_3\,
      I4 => \digit_select_reg_n_0_[1]\,
      I5 => display_value(0),
      O => \seg[6]_INST_0_i_2_n_0\
    );
\seg[6]_INST_0_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEAE"
    )
        port map (
      I0 => \digit_select_reg_n_0_[1]\,
      I1 => \seg[6]_INST_0_i_8_n_0\,
      I2 => \digit_select_reg_n_0_[0]\,
      I3 => \seg[6]_INST_0_i_9_n_0\,
      O => \seg[6]_INST_0_i_3_n_0\
    );
\seg[6]_INST_0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0030777700304444"
    )
        port map (
      I0 => \seg[6]_INST_0_i_10_n_0\,
      I1 => \digit_select_reg_n_0_[0]\,
      I2 => display_value(7),
      I3 => \digit_hundreds__0_carry__0_n_3\,
      I4 => \digit_select_reg_n_0_[1]\,
      I5 => \seg[6]_INST_0_i_11_n_0\,
      O => \seg[6]_INST_0_i_4_n_0\
    );
\seg[6]_INST_0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F77EBDF734FFFF34"
    )
        port map (
      I0 => \seg[6]_INST_0_i_12_n_0\,
      I1 => \seg[6]_INST_0_i_13_n_0\,
      I2 => display_value(2),
      I3 => \seg[6]_INST_0_i_14_n_0\,
      I4 => display_value(3),
      I5 => display_value(1),
      O => \seg[6]_INST_0_i_5_n_0\
    );
\seg[6]_INST_0_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E7FFE7BFE7FFEF9F"
    )
        port map (
      I0 => display_value(5),
      I1 => display_value(7),
      I2 => display_value(6),
      I3 => display_value(4),
      I4 => display_value(3),
      I5 => display_value(2),
      O => \seg[6]_INST_0_i_6_n_0\
    );
\seg[6]_INST_0_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EAA84E4E8D8DEAA8"
    )
        port map (
      I0 => \seg[6]_INST_0_i_12_n_0\,
      I1 => \seg[6]_INST_0_i_13_n_0\,
      I2 => display_value(2),
      I3 => display_value(1),
      I4 => display_value(3),
      I5 => \seg[6]_INST_0_i_14_n_0\,
      O => \seg[6]_INST_0_i_7_n_0\
    );
\seg[6]_INST_0_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C36BC38DC34EC36B"
    )
        port map (
      I0 => \seg[6]_INST_0_i_12_n_0\,
      I1 => \seg[6]_INST_0_i_13_n_0\,
      I2 => display_value(2),
      I3 => display_value(1),
      I4 => display_value(3),
      I5 => \seg[6]_INST_0_i_14_n_0\,
      O => \seg[6]_INST_0_i_8_n_0\
    );
\seg[6]_INST_0_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3FC3FC133F83FC3F"
    )
        port map (
      I0 => display_value(2),
      I1 => display_value(5),
      I2 => display_value(7),
      I3 => display_value(6),
      I4 => display_value(4),
      I5 => display_value(3),
      O => \seg[6]_INST_0_i_9_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity transformer_system_seven_seg_controller_0_0 is
  port (
    clk : in STD_LOGIC;
    resetn : in STD_LOGIC;
    result_in : in STD_LOGIC_VECTOR ( 7 downto 0 );
    seg : out STD_LOGIC_VECTOR ( 6 downto 0 );
    an : out STD_LOGIC_VECTOR ( 7 downto 0 );
    dp : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of transformer_system_seven_seg_controller_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of transformer_system_seven_seg_controller_0_0 : entity is "transformer_system_seven_seg_controller_0_0,seven_seg_controller,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of transformer_system_seven_seg_controller_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of transformer_system_seven_seg_controller_0_0 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of transformer_system_seven_seg_controller_0_0 : entity is "seven_seg_controller,Vivado 2025.1";
end transformer_system_seven_seg_controller_0_0;

architecture STRUCTURE of transformer_system_seven_seg_controller_0_0 is
  signal \<const1>\ : STD_LOGIC;
  signal \^an\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_mode : string;
  attribute x_interface_mode of clk : signal is "slave clk";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET resetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_1_clk_out1, INSERT_VIP 0";
  attribute x_interface_info of resetn : signal is "xilinx.com:signal:reset:1.0 resetn RST";
  attribute x_interface_mode of resetn : signal is "slave resetn";
  attribute x_interface_parameter of resetn : signal is "XIL_INTERFACENAME resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
  an(7) <= \<const1>\;
  an(6) <= \<const1>\;
  an(5) <= \<const1>\;
  an(4) <= \<const1>\;
  an(3) <= \<const1>\;
  an(2 downto 0) <= \^an\(2 downto 0);
  dp <= \<const1>\;
U0: entity work.transformer_system_seven_seg_controller_0_0_seven_seg_controller
     port map (
      an(2 downto 0) => \^an\(2 downto 0),
      clk => clk,
      resetn => resetn,
      result_in(7 downto 0) => result_in(7 downto 0),
      seg(6 downto 0) => seg(6 downto 0)
    );
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
end STRUCTURE;
