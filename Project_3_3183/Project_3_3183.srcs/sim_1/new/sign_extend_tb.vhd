library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sign_extend_tb is
end sign_extend_tb;

architecture Behavioral of sign_extend_tb is

    component sign_extend
        port (
            i : in std_logic_vector (31 downto 0);
            o : out std_logic_vector (63 downto 0)
        );
    end component;

    signal i : std_logic_vector (31 downto 0) := (others => '0');
    signal o : std_logic_vector (63 downto 0);

begin

    uut: sign_extend
        port map (
            i => i,
            o => o
        );

    stim_proc : process
    begin
        -- 1. D-format (LDUR): positive offset +16 (0x010)
        i <= X"F8410022";
        wait for 20 ns;

        -- 2. D-format (STUR): negative offset -8 (0x1F8 in 9-bit)
        i <= X"F81F8022";
        wait for 20 ns;

        -- 3. CB-format (CBZ): positive branch offset +5
        i <= X"B40000A3";
        wait for 20 ns;

        -- 4. CB-format (CBZ): negative branch offset -4
        i <= X"B4FFFF83";
        wait for 20 ns;

        -- 5. B-format (B): positive branch offset +10 (0xA)
        i <= X"1400000A";
        wait for 20 ns;

        -- 6. B-format (B): negative branch offset -2
        i <= X"17FFFFFE";
        wait for 20 ns;

        -- 7. I-format (ADDI): positive immediate +25 (0x19)
        i <= X"91006422";
        wait for 20 ns;

        -- 8. R-format (ADD): no immediate -> outputs 0
        i <= X"8B020023";
        wait for 20 ns;

        wait;
    end process;

end Behavioral;