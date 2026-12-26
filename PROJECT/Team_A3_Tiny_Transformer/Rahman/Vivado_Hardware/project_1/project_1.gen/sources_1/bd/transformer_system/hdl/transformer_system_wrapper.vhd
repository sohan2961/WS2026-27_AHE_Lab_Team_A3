--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
--Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
--Date        : Sun Dec 13 20:34:26 2026
--Host        : DESKTOP-4GS9OU6 running 64-bit major release  (build 9200)
--Command     : generate_target transformer_system_wrapper.bd
--Design      : transformer_system_wrapper
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity transformer_system_wrapper is
  port (
    CPU_RESETN : in STD_LOGIC_VECTOR ( 0 to 0 );
    an : out STD_LOGIC_VECTOR ( 7 downto 0 );
    btnc : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk_100MHz : in STD_LOGIC;
    clk_locked_led : out STD_LOGIC;
    dp : out STD_LOGIC;
    mb_reset_led : out STD_LOGIC;
    seg : out STD_LOGIC_VECTOR ( 6 downto 0 );
    sw : in STD_LOGIC_VECTOR ( 15 downto 0 );
    uart_rx : in STD_LOGIC;
    uart_tx : out STD_LOGIC
  );
end transformer_system_wrapper;

architecture STRUCTURE of transformer_system_wrapper is
  component transformer_system is
  port (
    clk_100MHz : in STD_LOGIC;
    CPU_RESETN : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk_locked_led : out STD_LOGIC;
    mb_reset_led : out STD_LOGIC;
    uart_rx : in STD_LOGIC;
    uart_tx : out STD_LOGIC;
    sw : in STD_LOGIC_VECTOR ( 15 downto 0 );
    btnc : in STD_LOGIC_VECTOR ( 0 to 0 );
    seg : out STD_LOGIC_VECTOR ( 6 downto 0 );
    an : out STD_LOGIC_VECTOR ( 7 downto 0 );
    dp : out STD_LOGIC
  );
  end component transformer_system;
begin
transformer_system_i: component transformer_system
     port map (
      CPU_RESETN(0) => CPU_RESETN(0),
      an(7 downto 0) => an(7 downto 0),
      btnc(0) => btnc(0),
      clk_100MHz => clk_100MHz,
      clk_locked_led => clk_locked_led,
      dp => dp,
      mb_reset_led => mb_reset_led,
      seg(6 downto 0) => seg(6 downto 0),
      sw(15 downto 0) => sw(15 downto 0),
      uart_rx => uart_rx,
      uart_tx => uart_tx
    );
end STRUCTURE;
