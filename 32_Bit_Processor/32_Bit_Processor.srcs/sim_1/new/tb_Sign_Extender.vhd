----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/05/2024 12:42:00 AM
-- Design Name: 
-- Module Name: tb_Sign_Extender - Behavioral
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

entity tb_Sign_Extender is
end tb_Sign_Extender;

architecture Behavioral of tb_Sign_Extender is
    -- Testbench Signals
    signal SEx_in : STD_LOGIC_VECTOR(11 downto 0) := (others => '0');
    signal SEx_out : STD_LOGIC_VECTOR(31 downto 0);

    -- Instantiate the Sign Extender
    component Sign_Extender
        Port (
            SEx_in : in STD_LOGIC_VECTOR(11 downto 0);
            SEx_out : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

begin
    -- Connect the DUT (Device Under Test)
    uut: Sign_Extender port map(
        SEx_in => SEx_in,
        SEx_out => SEx_out
    );

    -- Test Sequence
    process
    begin
        -- Test Zero Extension (MSB = 0)
        SEx_in <= "000000000101"; -- 12-bit positive number
        wait for 10 ns;

        -- Test Sign Extension (MSB = 1)
        SEx_in <= "111111110101"; -- 12-bit negative number
        wait for 10 ns;

        -- Test Zero Value
        SEx_in <= "000000000000"; -- Zero
        wait for 10 ns;

        -- Test All Ones
        SEx_in <= "111111111111"; -- -1
        wait for 10 ns;

        -- End Simulation
        wait;
    end process;
end Behavioral;
