library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Register_File is
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           reg_write : in STD_LOGIC;
           write_reg : in STD_LOGIC_VECTOR (4 downto 0);
           write_data : in STD_LOGIC_VECTOR (31 downto 0);
           read_reg1 : in STD_LOGIC_VECTOR (4 downto 0);
           read_reg2 : in STD_LOGIC_VECTOR (4 downto 0);
           read_data1 : out STD_LOGIC_VECTOR (31 downto 0);
           read_data2 : out STD_LOGIC_VECTOR (31 downto 0));
end Register_File;

architecture Behavioral of Register_File is
    type reg_array is array (0 to 31) of STD_LOGIC_VECTOR(31 downto 0);
    signal registers : reg_array := (
        0  => (others => '0'),                     -- X0
        1  => std_logic_vector(to_unsigned(10, 32)), -- n = X1 = 10
        2  => (others => '0'),                     -- X2
        3  => (others => '0'),                     -- X3
        4  => (others => '0'),                     -- X4
        5  => (others => '0'),                     -- X5
        6  => (others => '0'),                     -- X6
        7  => (others => '0'),                     -- X7
        8  => (others => '0'),                     -- X8
        9  => std_logic_vector(to_unsigned(1, 32)),  -- a = X9 = 1
        10 => std_logic_vector(to_unsigned(5, 32)),  -- b = X10 = 2
        11 => std_logic_vector(to_unsigned(3, 32)),  -- c = X11 = 3
        12 => std_logic_vector(to_unsigned(4, 32)),  -- d = X12 = 4
        13 => std_logic_vector(to_unsigned(5, 32)),  -- f = X13 = 5
        14 => std_logic_vector(to_unsigned(6, 32)),  -- g = X14 = 6
        15 => std_logic_vector(to_unsigned(12, 32)),  -- h = X15 = 7
        16 => std_logic_vector(to_unsigned(8, 32)),  -- j = X16 = 8
        17 to 18 => (others => '0'),                -- X17-X18
        19 => std_logic_vector(to_unsigned(9, 32)),  -- i = X19 = 9
        others => (others => '0')                   -- Remaining registers
    );
begin
    -- Read Operations
    read_data1 <= registers(to_integer(unsigned(read_reg1)));
    read_data2 <= registers(to_integer(unsigned(read_reg2)));

    -- Write Operation
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                registers <= (
                    0  => (others => '0'),
                    1  => std_logic_vector(to_unsigned(10, 32)),
                    2  => (others => '0'),
                    3  => (others => '0'),
                    4  => (others => '0'),
                    5  => (others => '0'),
                    6  => (others => '0'),
                    7  => (others => '0'),
                    8  => (others => '0'),
                    9  => std_logic_vector(to_unsigned(1, 32)),
                    10 => std_logic_vector(to_unsigned(5, 32)),
                    11 => std_logic_vector(to_unsigned(3, 32)),
                    12 => std_logic_vector(to_unsigned(4, 32)),
                    13 => std_logic_vector(to_unsigned(5, 32)),
                    14 => std_logic_vector(to_unsigned(6, 32)),
                    15 => std_logic_vector(to_unsigned(12, 32)),
                    16 => std_logic_vector(to_unsigned(8, 32)),
                    17 to 18 => (others => '0'),
                    19 => std_logic_vector(to_unsigned(9, 32)),
                    others => (others => '0')
                );
            elsif reg_write = '1' then
                registers(to_integer(unsigned(write_reg))) <= write_data;
            end if;
        end if;
    end process;

end Behavioral;

