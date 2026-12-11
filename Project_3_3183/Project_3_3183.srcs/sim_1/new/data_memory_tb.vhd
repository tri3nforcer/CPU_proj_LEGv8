library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity data_memory_tb is
end data_memory_tb;

architecture Behavioral of data_memory_tb is

    component data_memory
        Port (
            clk        : in  STD_LOGIC;
            mem_read   : in  STD_LOGIC;
            mem_write  : in  STD_LOGIC;
            address    : in  STD_LOGIC_VECTOR (63 downto 0);
            write_data : in  STD_LOGIC_VECTOR (63 downto 0);
            read_data  : out STD_LOGIC_VECTOR (63 downto 0)
        );
    end component;

    signal clk        : STD_LOGIC := '0';
    signal mem_read   : STD_LOGIC := '0';
    signal mem_write  : STD_LOGIC := '0';
    signal address    : STD_LOGIC_VECTOR (63 downto 0) := (others => '0');
    signal write_data : STD_LOGIC_VECTOR (63 downto 0) := (others => '0');
    signal read_data  : STD_LOGIC_VECTOR (63 downto 0);

    constant clk_period : time := 20 ns;

begin

    uut: data_memory
        port map (
            clk        => clk,
            mem_read   => mem_read,
            mem_write  => mem_write,
            address    => address,
            write_data => write_data,
            read_data  => read_data
        );

    -- 20 ns clock (rising edges at 10, 30, 50, 70, 90, 110, 130 ns)
    clk_proc : process
    begin
        clk <= '0';
        wait for clk_period / 2;
        clk <= '1';
        wait for clk_period / 2;
    end process;

    stim_proc : process
    begin
        -- 1. Read initialized value at byte address 0 -> 0x00000000DEADBEEF
        address   <= X"0000000000000000";
        mem_read  <= '1';
        mem_write <= '0';
        wait for 20 ns;

        -- 2. Read initialized value at byte address 8 -> 0x0000000012345678
        address   <= X"0000000000000008";
        wait for 20 ns;

        -- 3. Disable mem_read -> read_data outputs 0
        mem_read  <= '0';
        wait for 20 ns;

        -- 4. Write 0x1122334455667788 to byte address 16 (0x10) on rising edge at 70 ns
        address    <= X"0000000000000010";
        write_data <= X"1122334455667788";
        mem_write  <= '1';
        wait for 20 ns;

        -- 5. Read back byte address 16 -> 0x1122334455667788
        mem_write  <= '0';
        mem_read   <= '1';
        wait for 20 ns;

        -- 6. Overwrite byte address 0 with 0xCAFEBABE00000001 on rising edge at 110 ns
        address    <= X"0000000000000000";
        write_data <= X"CAFEBABE00000001";
        mem_read   <= '0';
        mem_write  <= '1';
        wait for 20 ns;

        -- 7. Read back overwritten address 0 -> 0xCAFEBABE00000001
        mem_write  <= '0';
        mem_read   <= '1';
        wait for 20 ns;

        wait;
    end process;

end Behavioral;