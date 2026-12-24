----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/02/2024 10:26:59 PM
-- Design Name: 
-- Module Name: tb_PC - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity tb_PC is
end tb_PC;

architecture Behavioral of tb_PC is
    -- Testbench Signals
    signal clk : STD_LOGIC := '0';
    signal reset : STD_LOGIC := '0';
    signal pc_in : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal pc_write : STD_LOGIC := '0';
    signal pc_out : STD_LOGIC_VECTOR(31 downto 0);

    -- Instantiate the PC module
    component PC
        Port (
            clk : in STD_LOGIC;
            reset : in STD_LOGIC;
            pc_in : in STD_LOGIC_VECTOR(31 downto 0);
            pc_write : in STD_LOGIC;
            pc_out : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

begin
    -- Connect the DUT (Device Under Test)
    uut: PC port map(
        clk => clk,
        reset => reset,
        pc_in => pc_in,
        pc_write => pc_write,
        pc_out => pc_out
    );

    -- Clock Generation
    clk_process : process
    begin
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end process;

    -- Test Sequence
    stimulus_process : process
    begin
        -- Test Reset
        reset <= '1';  -- Activate reset
        wait for 10 ns;
        reset <= '0';  -- Deactivate reset

        -- Test PC Increment
        wait for 20 ns;

        -- Test PC Update
        pc_in <= X"00000010";  -- Load value 10
        pc_write <= '1';       -- Enable PC update
        wait for 10 ns;
        pc_write <= '0';       -- Disable PC update

        -- Test Further Increment
        wait for 30 ns;

        -- End Simulation
        wait;
    end process;
end Behavioral;
