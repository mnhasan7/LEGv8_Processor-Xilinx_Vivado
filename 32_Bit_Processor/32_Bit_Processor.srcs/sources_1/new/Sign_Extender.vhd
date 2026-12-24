----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/05/2024 12:40:31 AM
-- Design Name: 
-- Module Name: Sign_Extender - Behavioral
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

entity Sign_Extender is
    Port (
        SEx_in : in STD_LOGIC_VECTOR(11 downto 0);  -- 12-bit input
        SEx_out : out STD_LOGIC_VECTOR(31 downto 0) -- 32-bit sign-extended output
    );
end Sign_Extender;

architecture Behavioral of Sign_Extender is
begin
    process(SEx_in)
    begin
        if SEx_in(11) = '0' then
            -- Zero-extend: Fill upper 20 bits with zeros and keep lower 12 bits
            SEx_out <= (X"00000" & SEx_in); -- Use hexadecimal constant for upper 20 bits
        else
            -- Sign-extend: Fill upper 20 bits with ones and keep lower 12 bits
            SEx_out <= (X"FFFFF" & SEx_in); -- Use hexadecimal constant for upper 20 bits
        end if;
    end process;
end Behavioral;

