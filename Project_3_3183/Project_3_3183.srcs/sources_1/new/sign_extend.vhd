library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sign_extend is
    port (
        i : in std_logic_vector (31 downto 0);
        o : out std_logic_vector (63 downto 0)
    );
end sign_extend;

architecture Behavioral of sign_extend is
begin
    process(i)
    begin
        -- Default output (for R-format or unrecognized instructions)
        o <= (others => '0');

        -- D-format: LDUR (11111000010), STUR (11111000000) -> 9-bit immediate i(20 downto 12)
        if i(31 downto 21) = "11111000010" or i(31 downto 21) = "11111000000" then
            o(8 downto 0)  <= i(20 downto 12);
            o(63 downto 9) <= (others => i(20));

        -- CB-format: CBZ (10110100), CBNZ (10110101), B.cond (01010100) -> 19-bit immediate i(23 downto 5)
        elsif i(31 downto 24) = "10110100" or i(31 downto 24) = "10110101" or i(31 downto 24) = "01010100" then
            o(18 downto 0)  <= i(23 downto 5);
            o(63 downto 19) <= (others => i(23));

        -- B-format: B (000101), BL (100101) -> 26-bit immediate i(25 downto 0)
        elsif i(31 downto 26) = "000101" or i(31 downto 26) = "100101" then
            o(25 downto 0)  <= i(25 downto 0);
            o(63 downto 26) <= (others => i(25));

        -- I-format: ADDI, SUBI, ADDIS, SUBIS, ANDI, ORRI, EORI -> 12-bit immediate i(21 downto 10)
        elsif i(31 downto 22) = "1001000100" or i(31 downto 22) = "1101000100" or
              i(31 downto 22) = "1011000100" or i(31 downto 22) = "1111000100" or
              i(31 downto 22) = "1001001000" or i(31 downto 22) = "1011001000" or
              i(31 downto 22) = "1101001000" then
            o(11 downto 0)  <= i(21 downto 10);
            o(63 downto 12) <= (others => i(21));
        end if;
    end process;
end Behavioral;