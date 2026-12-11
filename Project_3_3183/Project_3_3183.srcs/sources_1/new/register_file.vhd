----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/29/2026 10:49:44 PM
-- Design Name: 
-- Module Name: register_file - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity register_file is
    Port ( ReadReg1 : in STD_LOGIC_VECTOR (4 downto 0);
           ReadReg2 : in STD_LOGIC_VECTOR (4 downto 0);
           WritReg : in STD_LOGIC_VECTOR (4 downto 0);
           WritData : in STD_LOGIC_VECTOR (63 downto 0);
           RegWrit : in STD_LOGIC;
           ReadData1 : out STD_LOGIC_VECTOR (63 downto 0);
           ReadData2 : out STD_LOGIC_VECTOR (63 downto 0);
           Clock : in STD_LOGIC);
end register_file;

architecture Behavioral of register_file is
    --Create "array" of 32 64-bit registers
    TYPE registerFile IS ARRAY(0 TO 31) OF STD_LOGIC_VECTOR(63 DOWNTO 0);
    SIGNAL registers : registerFile := (OTHERS => X"0000000000000000");
begin
    --Read Data
    ReadData1 <= registers(to_integer(unsigned(ReadReg1)));
    ReadData2 <= registers(to_integer(unsigned(ReadReg2)));
    
    --Write data on Rizing edge
    PROCESS (clock) IS
    BEGIN
        IF rising_edge(clock) THEN
            IF RegWrit = '1' AND to_integer(unsigned(WritReg)) /= 31 THEN
                registers(to_integer(unsigned(WritReg))) <= WritData;
            END IF;
        END IF;
    END PROCESS;
end Behavioral;
