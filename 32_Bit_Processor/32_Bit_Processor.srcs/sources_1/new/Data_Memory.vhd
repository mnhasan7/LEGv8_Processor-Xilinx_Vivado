

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Data_Memory is
    Port (
        clk : in STD_LOGIC;                       -- Clock signal
        MemWrite : in STD_LOGIC;                  -- Memory Write Enable
        MemRead : in STD_LOGIC;                   -- Memory Read Enable
        address : in STD_LOGIC_VECTOR(31 downto 0); -- Memory Address
        write_data : in STD_LOGIC_VECTOR(31 downto 0); -- Data to Write
        read_data : out STD_LOGIC_VECTOR(31 downto 0)  -- Data to Read
    );
end Data_Memory;

architecture Behavioral of Data_Memory is
    -- Declare memory array (128 words, 32 bits each)
    type memory_array is array (0 to 127) of STD_LOGIC_VECTOR(31 downto 0);
    signal memory : memory_array := (others => (others => '0')); -- Initialize to zero
begin
    -- Read Operation
    process(address, MemRead)
    begin
        if MemRead = '1' then
            read_data <= memory(to_integer(unsigned(address(8 downto 2))));
        else
            read_data <= (others => '0'); -- Default value
        end if;
    end process;

    -- Write Operation
    process(clk)
    begin
        if rising_edge(clk) then
            if MemWrite = '1' then
                memory(to_integer(unsigned(address(8 downto 2)))) <= write_data;
            end if;
        end if;
    end process;
end Behavioral;
