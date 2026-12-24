----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/05/2024 12:33:24 AM
-- Design Name: 
-- Module Name: tb_MUX2to1 - Behavioral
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

entity tb_MUX2to1 is
end tb_MUX2to1;

architecture Behavioral of tb_MUX2to1 is
    -- Testbench Signals
    signal in0 : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal in1 : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal sel : STD_LOGIC := '0';
    signal mux_out : STD_LOGIC_VECTOR(31 downto 0);

    -- Instantiate the MUX
    component MUX2to1
        Port (
            in0 : in STD_LOGIC_VECTOR(31 downto 0);
            in1 : in STD_LOGIC_VECTOR(31 downto 0);
            sel : in STD_LOGIC;
            mux_out : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

begin
    -- Connect the DUT (Device Under Test)
    uut: MUX2to1 port map(
        in0 => in0,
        in1 => in1,
        sel => sel,
        mux_out => mux_out
    );

    -- Test Sequence
    process
    begin
        -- Test sel = 0 (Select in0)
        in0 <= X"AAAAAAAA"; in1 <= X"55555555"; sel <= '0';
        wait for 10 ns;

        -- Test sel = 1 (Select in1)
        sel <= '1';
        wait for 10 ns;

        -- Test Different Inputs
        in0 <= X"12345678"; in1 <= X"87654321"; sel <= '0';
        wait for 10 ns;

        sel <= '1';
        wait for 10 ns;

        -- End Simulation
        wait;
    end process;
end Behavioral;
