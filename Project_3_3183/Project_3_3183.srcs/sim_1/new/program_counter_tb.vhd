library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity program_counter_tb is
end program_counter_tb;

architecture Behavioral of program_counter_tb is

    component program_counter
        Port (
            clock : in  STD_LOGIC;
            next_addr : in STD_LOGIC_VECTOR (63 downto 0);
            curr_addr : out STD_LOGIC_VECTOR (63 downto 0)
        );
    end component;

    constant clk_period : time := 10 ns;

    signal clock : STD_LOGIC := '0';
    signal next_addr : STD_LOGIC_VECTOR (63 downto 0) := (others => '0');
    signal curr_addr : STD_LOGIC_VECTOR (63 downto 0);

begin

    uut: program_counter
        port map (
            clock => clock,
            next_addr => next_addr,
            curr_addr => curr_addr
        );

    -- 10 ns clock period (rising edges at 5, 15, 25, 35, 45 ns)
    clk_process : process
    begin
        clock <= '0';
        wait for clk_period / 2;
        clock <= '1';
        wait for clk_period / 2;
    end process;

    stim_proc : process
    begin
        next_addr <= X"0000000000000004";
        wait for 10 ns;

        next_addr <= X"0000000000000008";
        wait for 10 ns;

        next_addr <= X"000000000000000C";
        wait for 10 ns;

        next_addr <= X"0000000000000010";
        wait for 10 ns;

        next_addr <= X"0000000000000014";
        wait for 20 ns;

        wait;
    end process;

end Behavioral;