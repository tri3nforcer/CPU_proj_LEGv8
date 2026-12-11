library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity instruction_memory is
    Port (
        read_addr   : in  STD_LOGIC_VECTOR (63 downto 0);
        instruction : out STD_LOGIC_VECTOR (31 downto 0)
    );
end instruction_memory;

architecture Behavioral of instruction_memory is
    type rom_array is array (0 to 63) of STD_LOGIC_VECTOR (31 downto 0);

    -- Preloaded with sample 32-bit LEGv8 machine-code instructions
    constant mem : rom_array := (
        0      => X"8B020023", -- Addr 0x00: ADD  X3, X1, X2
        1      => X"CB020024", -- Addr 0x04: SUB  X4, X1, X2
        2      => X"F8400025", -- Addr 0x08: LDUR X5, [X1, #0]
        3      => X"F8008043", -- Addr 0x0C: STUR X3, [X2, #8]
        4      => X"B4000084", -- Addr 0x10: CBZ  X4, #4
        others => X"00000000"  -- Unused slots default to 0
    );
begin
    -- Byte address divided by 4 via read_addr(7 downto 2)
    instruction <= mem(to_integer(unsigned(read_addr(7 downto 2))));
end Behavioral;