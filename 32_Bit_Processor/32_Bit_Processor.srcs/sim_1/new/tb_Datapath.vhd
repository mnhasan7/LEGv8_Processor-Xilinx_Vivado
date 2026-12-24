library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_Datapath is
end tb_Datapath;

architecture Behavioral of tb_Datapath is
    -- Testbench Signals
    signal clk : STD_LOGIC := '0';
    signal reset : STD_LOGIC := '0';
    signal instruction : STD_LOGIC_VECTOR(31 downto 0);
    signal zero : STD_LOGIC;

    -- Internal Signals for Memory
    type memory_array is array (0 to 127) of STD_LOGIC_VECTOR(31 downto 0);
    signal instruction_memory : memory_array := (
        0 => X"8A1303F3",  -- MOV X19, XZR
        1 => X"CB130261",  -- CMP X19, X1
        2 => X"541303F3",  -- B.GE EXIT
        3 => X"8B09014D",  -- ADD X13, X9, X10
        4 => X"CB0A016E",  -- SUB X14, X10, X11
        5 => X"D3690BEF",  -- LSL X15, X9, #2
        6 => X"D34A13F0",  -- LSR X16, X10, #4
        7 => X"CB0F0215",  -- SUB X21, X15, X16
        8 => X"B4000021",  -- CBZ X21, ELSE
        9 => X"8A0D01CC",  -- AND X12, X13, X14
        10 => X"14000003", -- B EXIT2
        11 => X"AA0D01CC", -- ELSE: OR X12, X13, X14
        12 => X"911307F3", -- EXIT2: ADDI X19, X19, #1
        13 => X"17FFFFF9", -- EXIT
        others => (others => '0')  -- Fill remaining memory with zeros
    );

    -- Instantiate the Datapath
    component Datapath
        Port (
            clk : in STD_LOGIC;
            reset : in STD_LOGIC;
            instruction : in STD_LOGIC_VECTOR(31 downto 0);
            zero : out STD_LOGIC
        );
    end component;

    -- Connect the DUT (Device Under Test)
    signal pc : INTEGER := 0; -- Program Counter for fetching instructions

begin
    -- Clock Generation
    clk_process : process
    begin
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end process;

    -- Instruction Fetch Logic
    process(clk)
    begin
        if rising_edge(clk) then
            instruction <= instruction_memory(pc);
            if reset = '0' then
                if pc < 127 then
                    pc <= pc + 1;
                else
                    pc <= 0; -- Restart for cyclic testing
                end if;
            else
                pc <= 0; -- Reset PC
            end if;
        end if;
    end process;

    -- Connect the DUT
    DUT: Datapath
        Port map (
            clk => clk,
            reset => reset,
            instruction => instruction,
            zero => zero
        );

    -- Test Sequence
    process
    begin
        -- Initialize and reset
        reset <= '1';
        wait for 10 ns;
        reset <= '0';

        -- Let the simulation run for a few clock cycles
        wait for 200 ns;

        -- End the simulation
        wait;
    end process;
end Behavioral;

