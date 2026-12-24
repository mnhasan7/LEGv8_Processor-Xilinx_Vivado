


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Instruction_Memory is
    Port (
        address : in STD_LOGIC_VECTOR(31 downto 0);  -- Address from PC
        instruction : out STD_LOGIC_VECTOR(31 downto 0) -- Fetched instruction
    );
end Instruction_Memory;

architecture Behavioral of Instruction_Memory is
    -- Declare an array to represent the memory (128 words, each 32-bit wide)
    type memory_array is array (0 to 127) of STD_LOGIC_VECTOR(31 downto 0);
    signal memory : memory_array := (
        0 => X"00000001",  -- Example: ADD R1, R2, R3
        1 => X"00000002",  -- Example: SUB R4, R5, R6
        2 => X"00000003",  -- Example: AND R7, R8, R9
        others => (others => '0') -- Initialize remaining memory to zero
    );
begin
    -- Output the instruction at the given address
    instruction <= memory(to_integer(unsigned(address(8 downto 2))));
    -- Address(8 downto 2): Use only the significant bits for word addressing
end Behavioral;
