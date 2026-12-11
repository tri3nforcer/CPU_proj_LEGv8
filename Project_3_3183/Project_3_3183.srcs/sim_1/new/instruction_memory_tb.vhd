library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity instruction_memory_tb is
end instruction_memory_tb;

architecture Behavioral of instruction_memory_tb is

    component instruction_memory
        Port (
            read_addr   : in  STD_LOGIC_VECTOR (63 downto 0);
            instruction : out STD_LOGIC_VECTOR (31 downto 0)
        );
    end component;

    signal read_addr   : STD_LOGIC_VECTOR (63 downto 0) := (others => '0');
    signal instruction : STD_LOGIC_VECTOR (31 downto 0);

begin

    uut: instruction_memory
        port map (
            read_addr   => read_addr,
            instruction => instruction
        );

    stim_proc : process
    begin
        read_addr <= X"0000000000000000";
        wait for 20 ns;

        read_addr <= X"0000000000000004";
        wait for 20 ns;

        read_addr <= X"0000000000000008";
        wait for 20 ns;

        read_addr <= X"000000000000000C";
        wait for 20 ns;

        read_addr <= X"0000000000000010";
        wait for 20 ns;

        read_addr <= X"0000000000000014";
        wait for 20 ns;

        wait;
    end process;

end Behavioral;