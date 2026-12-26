----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/13/2026 03:25:17 PM
-- Design Name: 
-- Module Name: seven_seg_controller - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------



library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity seven_seg_controller is
    generic (
        SCAN_TICKS : positive := 100000
    );
    port (
        clk        : in  STD_LOGIC;
        resetn     : in  STD_LOGIC;
        result_in  : in  STD_LOGIC_VECTOR(7 downto 0);
        seg        : out STD_LOGIC_VECTOR(6 downto 0);
        an         : out STD_LOGIC_VECTOR(7 downto 0);
        dp         : out STD_LOGIC
    );
end seven_seg_controller;

architecture Behavioral of seven_seg_controller is

    signal refresh_counter : integer
        range 0 to SCAN_TICKS - 1 := 0;

    signal digit_select : integer
        range 0 to 2 := 0;

    signal display_value : integer
        range 0 to 255 := 0;

    signal digit_hundreds : integer range 0 to 9;
    signal digit_tens     : integer range 0 to 9;
    signal digit_ones     : integer range 0 to 9;

    signal digit : integer range 0 to 9;

begin

    -- Disable decimal point
    dp <= '1';

    -- Binary to decimal conversion
    digit_hundreds <= display_value / 100;
    digit_tens     <= (display_value / 10) mod 10;
    digit_ones     <= display_value mod 10;

    -- Display refresh and frame buffering
    process(clk)
    begin
        if rising_edge(clk) then
            if resetn = '0' then

                refresh_counter <= 0;
                digit_select <= 0;
                display_value <= 0;

            else

                if refresh_counter = SCAN_TICKS - 1 then

                    refresh_counter <= 0;

                    if digit_select = 2 then

                        digit_select <= 0;

                        display_value <=
                            to_integer(unsigned(result_in));

                    else

                        digit_select <= digit_select + 1;

                    end if;

                else

                    refresh_counter <= refresh_counter + 1;

                end if;

            end if;
        end if;
    end process;

    -- Select the three rightmost digits
    process(digit_select, digit_hundreds,
            digit_tens, digit_ones)
    begin

        case digit_select is

            when 0 =>
                an <= "11111110";
                digit <= digit_ones;

            when 1 =>
                an <= "11111101";
                digit <= digit_tens;

            when 2 =>
                an <= "11111011";
                digit <= digit_hundreds;

            when others =>
                an <= "11111111";
                digit <= 0;

        end case;

    end process;

    -- Active-low seven-segment decoder
    -- Bit order: g f e d c b a
    process(digit)
    begin

        case digit is

            when 0 => seg <= "1000000";
            when 1 => seg <= "1111001";
            when 2 => seg <= "0100100";
            when 3 => seg <= "0110000";
            when 4 => seg <= "0011001";
            when 5 => seg <= "0010010";
            when 6 => seg <= "0000010";
            when 7 => seg <= "1111000";
            when 8 => seg <= "0000000";
            when 9 => seg <= "0010000";
            when others => seg <= "1111111";

        end case;

    end process;

end Behavioral;


