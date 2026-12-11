----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/30/2026 10:28:08 PM
-- Design Name: 
-- Module Name: register_file_tb - Behavioral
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

entity register_file_tb is
end register_file_tb;

architecture Behavioral of register_file_tb is

    component register_file
        Port (
            ReadReg1 : in STD_LOGIC_VECTOR (4 downto 0);
            ReadReg2 : in STD_LOGIC_VECTOR (4 downto 0);
            WritReg : in STD_LOGIC_VECTOR (4 downto 0);
            WritData : in STD_LOGIC_VECTOR (63 downto 0);
            RegWrit : in STD_LOGIC;
            ReadData1 : out STD_LOGIC_VECTOR (63 downto 0);
            ReadData2 : out STD_LOGIC_VECTOR (63 downto 0);
            clock : in STD_LOGIC
        );
    end component;

    constant clk_period : time := 10 ns;

    signal ReadReg1 : STD_LOGIC_VECTOR (4 downto 0)  := (others => '0');
    signal ReadReg2 : STD_LOGIC_VECTOR (4 downto 0)  := (others => '0');
    signal WritReg : STD_LOGIC_VECTOR (4 downto 0)  := (others => '0');
    signal WritData : STD_LOGIC_VECTOR (63 downto 0) := (others => '0');
    signal RegWrit : STD_LOGIC := '0';
    signal ReadData1 : STD_LOGIC_VECTOR (63 downto 0);
    signal ReadData2 : STD_LOGIC_VECTOR (63 downto 0);
    signal clock : STD_LOGIC := '0';

begin

    uut: register_file
        port map (
            ReadReg1 => ReadReg1,
            ReadReg2 => ReadReg2,
            WritReg => WritReg,
            WritData => WritData,
            RegWrit => RegWrit,
            ReadData1 => ReadData1,
            ReadData2 => ReadData2,
            clock => clock
        );

    -- Clock generator (10 ns period; rising edges at 5, 15, 25 ns...)
    clk_process : process
    begin
        clock <= '0';
        wait for clk_period / 2;
        clock <= '1';
        wait for clk_period / 2;
    end process;

    stim_proc : process
    begin
        -- 1. Write 15 (0x0F) into X1
        RegWrit <= '1';
        WritReg <= "00001";
        WritData <= std_logic_vector(to_unsigned(15, 64));
        wait for 20 ns;

        -- 2. Write 8 (0x08) into X2
        RegWrit <= '1';
        WritReg <= "00010";
        WritData <= std_logic_vector(to_unsigned(8, 64));
        wait for 20 ns;

        -- 3. Disable writes and read X1 and X2
        RegWrit <= '0';
        ReadReg1 <= "00001";
        ReadReg2 <= "00010";
        wait for 20 ns;

        -- 4. Attempt to write 99 into X31 (XZR) and verify ReadData1 stays 0
        RegWrit <= '1';
        WritReg <= "11111";
        WritData <= std_logic_vector(to_unsigned(99, 64));
        ReadReg1 <= "11111";
        wait for 20 ns;

        RegWrit <= '0';
        wait;
    end process;

end Behavioral;