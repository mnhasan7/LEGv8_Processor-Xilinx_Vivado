----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/02/2024 11:47:30 PM
-- Design Name: 
-- Module Name: tb_Instruction_Memory - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

entity tb_Instruction_Memory is
end tb_Instruction_Memory;

architecture Behavioral of tb_Instruction_Memory is
    -- Testbench Signals
    signal address : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal instruction : STD_LOGIC_VECTOR(31 downto 0);

    -- Instantiate the Instruction Memory
    component Instruction_Memory
        Port (
            address : in STD_LOGIC_VECTOR(31 downto 0);
            instruction : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

begin
    -- Connect the DUT (Device Under Test)
    uut: Instruction_Memory port map(
        address => address,
        instruction => instruction
    );

    -- Test Sequence
    process
    begin
        -- Test Address 0
        address <= X"00000000";  -- Address 0
        wait for 10 ns;

        -- Test Address 1
        address <= X"00000004";  -- Address 1 (word addressing)
        wait for 10 ns;

        -- Test Address 2
        address <= X"00000008";  -- Address 2
        wait for 10 ns;

        -- Test Invalid Address
        address <= X"FFFFFFFC";  -- Out of bounds (should return 0)
        wait for 10 ns;

        -- End Simulation
        wait;
    end process;
end Behavioral;
