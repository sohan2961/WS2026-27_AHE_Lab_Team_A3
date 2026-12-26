----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/13/2026 03:40:07 PM
-- Design Name: 
-- Module Name: tb_seven_seg_controller - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_seven_seg_controller is
end tb_seven_seg_controller;

architecture Behavioral of tb_seven_seg_controller is

    constant CLK_PERIOD : time := 10 ns;
    constant TEST_TICKS : positive := 10;

    signal clk       : std_logic := '0';
    signal resetn    : std_logic := '0';
    signal result_in : std_logic_vector(7 downto 0)
                       := (others => '0');

    signal seg : std_logic_vector(6 downto 0);
    signal an  : std_logic_vector(7 downto 0);
    signal dp  : std_logic;

    signal finished : boolean := false;

    function decode_digit(d : integer)
        return std_logic_vector is
    begin
        case d is
            when 0 => return "1000000";
            when 1 => return "1111001";
            when 2 => return "0100100";
            when 3 => return "0110000";
            when 4 => return "0011001";
            when 5 => return "0010010";
            when 6 => return "0000010";
            when 7 => return "1111000";
            when 8 => return "0000000";
            when 9 => return "0010000";
            when others => return "1111111";
        end case;
    end function;

begin

    DUT : entity work.seven_seg_controller
        generic map (
            SCAN_TICKS => TEST_TICKS
        )
        port map (
            clk       => clk,
            resetn    => resetn,
            result_in => result_in,
            seg       => seg,
            an        => an,
            dp        => dp
        );

    -- 100 MHz clock
    clock_process : process
    begin
        while not finished loop
            clk <= '0';
            wait for CLK_PERIOD / 2;
            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process;

    stimulus_process : process

        variable expected_digit : integer;
        variable seen : std_logic_vector(2 downto 0);

    begin

        resetn <= '0';
        wait for 100 ns;
        resetn <= '1';

        -- Test every possible 8-bit result
        for value in 0 to 255 loop

            result_in <=
                std_logic_vector(to_unsigned(value, 8));

            -- Allow one complete refresh frame
            -- plus settling time
            wait for 400 ns;

            seen := "000";

            -- Verify all three display digits
            for sample in 1 to 30 loop

                wait until rising_edge(clk);
                wait for 1 ns;

                assert dp = '1'
                    report "Decimal point error"
                    severity failure;

                case an is

                    when "11111110" =>
                        expected_digit := value mod 10;
                        seen(0) := '1';

                    when "11111101" =>
                        expected_digit :=
                            (value / 10) mod 10;
                        seen(1) := '1';

                    when "11111011" =>
                        expected_digit := value / 100;
                        seen(2) := '1';

                    when others =>
                        expected_digit := 0;
                        assert false
                            report "Invalid anode selection"
                            severity failure;

                end case;

                assert seg = decode_digit(expected_digit)
                    report "Display mismatch at value "
                           & integer'image(value)
                    severity failure;

            end loop;

            assert seen = "111"
                report "Not all three digits were scanned"
                severity failure;

        end loop;

        report "PASS: All 256 display values verified"
            severity note;

        report "PASS: Anode multiplexing verified"
            severity note;

        report "PASS: Seven-segment decoding verified"
            severity note;

        finished <= true;

        wait;

    end process;

end Behavioral;

