library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity data_memory is
    Port (
        clk        : in  STD_LOGIC;
        mem_read   : in  STD_LOGIC;
        mem_write  : in  STD_LOGIC;
        address    : in  STD_LOGIC_VECTOR (63 downto 0);
        write_data : in  STD_LOGIC_VECTOR (63 downto 0);
        read_data  : out STD_LOGIC_VECTOR (63 downto 0)
    );
end data_memory;

architecture Behavioral of data_memory is
    type mem_array is array (0 to 63) of STD_LOGIC_VECTOR (7 downto 0);

    -- 64-byte memory initialized in Little-Endian order (LSB at lowest address)
    -- Address 0 (bytes 0..7)  = 0x00000000DEADBEEF
    -- Address 8 (bytes 8..15) = 0x0000000012345678
    signal ram : mem_array := (
        0  => X"EF", 1  => X"BE", 2  => X"AD", 3  => X"DE",
        4  => X"00", 5  => X"00", 6  => X"00", 7  => X"00",
        8  => X"78", 9  => X"56", 10 => X"34", 11 => X"12",
        12 => X"00", 13 => X"00", 14 => X"00", 15 => X"00",
        others => X"00"
    );
begin

    -- Synchronous Write (occurs on rising clock edge when mem_write = '1')
    process(clk)
        variable addr : integer range 0 to 63;
    begin
        if rising_edge(clk) then
            if mem_write = '1' then
                addr := to_integer(unsigned(address(5 downto 0)));
                if addr <= 56 then
                    ram(addr)     <= write_data(7 downto 0);
                    ram(addr + 1) <= write_data(15 downto 8);
                    ram(addr + 2) <= write_data(23 downto 16);
                    ram(addr + 3) <= write_data(31 downto 24);
                    ram(addr + 4) <= write_data(39 downto 32);
                    ram(addr + 5) <= write_data(47 downto 40);
                    ram(addr + 6) <= write_data(55 downto 48);
                    ram(addr + 7) <= write_data(63 downto 56);
                end if;
            end if;
        end if;
    end process;

    -- Combinational Read (active whenever mem_read = '1')
    process(mem_read, address, ram)
        variable addr : integer range 0 to 63;
    begin
        if mem_read = '1' then
            addr := to_integer(unsigned(address(5 downto 0)));
            if addr <= 56 then
                read_data <= ram(addr + 7) & ram(addr + 6) &
                             ram(addr + 5) & ram(addr + 4) &
                             ram(addr + 3) & ram(addr + 2) &
                             ram(addr + 1) & ram(addr);
            else
                read_data <= (others => '0');
            end if;
        else
            read_data <= (others => '0');
        end if;
    end process;

end Behavioral;