library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity program_counter is
    Port (
        clock : in  STD_LOGIC;
        next_addr : in  STD_LOGIC_VECTOR (63 downto 0);
        curr_addr : out STD_LOGIC_VECTOR (63 downto 0)
    );
end program_counter;

architecture Behavioral of program_counter is
    -- 64-bit register holding the current instruction address
    signal pc_reg : STD_LOGIC_VECTOR (63 downto 0) := X"0000000000000000";
begin
    process(clock)
    begin
        if rising_edge(clock) then
            pc_reg <= next_addr;
        end if;
    end process;

    curr_addr <= pc_reg;
end Behavioral;