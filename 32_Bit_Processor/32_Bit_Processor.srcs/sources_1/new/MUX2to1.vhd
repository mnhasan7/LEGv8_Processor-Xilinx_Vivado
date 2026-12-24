----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/05/2024 12:30:36 AM
-- Design Name: 
-- Module Name: MUX2to1 - Behavioral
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

entity MUX2to1 is
    Port (
        in0 : in STD_LOGIC_VECTOR(31 downto 0);  -- Input 0
        in1 : in STD_LOGIC_VECTOR(31 downto 0);  -- Input 1
        sel : in STD_LOGIC;                      -- Selector
        mux_out : out STD_LOGIC_VECTOR(31 downto 0) -- MUX Output
    );
end MUX2to1;

architecture Behavioral of MUX2to1 is
begin
    process(in0, in1, sel)
    begin
        if sel = '0' then
            mux_out <= in0;
        else
            mux_out <= in1;
        end if;
    end process;
end Behavioral;
