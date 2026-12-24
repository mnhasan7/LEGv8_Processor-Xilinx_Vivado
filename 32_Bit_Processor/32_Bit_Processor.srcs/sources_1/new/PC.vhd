----------------------------------------------------------------------------------
-- Company: UNC Charlotte
-- Engineer: Mohammad Hasan
-- 
-- Create Date: 12/02/2024 10:20:20 PM
-- Design Name: 
-- Module Name: PC - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 32 Bit Processor: Project ECGR 3183
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


-- Program Counter (PC) Module
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity PC is
    Port (
        clk : in STD_LOGIC;          -- Clock signal
        reset : in STD_LOGIC;        -- Reset signal
        pc_in : in STD_LOGIC_VECTOR(31 downto 0);  -- New PC value for branch/jump
        pc_write : in STD_LOGIC;     -- Control signal to update PC
        pc_out : out STD_LOGIC_VECTOR(31 downto 0) -- Current PC value
    );
end PC;

architecture Behavioral of PC is
    signal current_pc : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
begin
    process(clk, reset)
    begin
        if reset = '1' then
            current_pc <= (others => '0');  -- Reset PC to 0
        elsif rising_edge(clk) then
            if pc_write = '1' then
                current_pc <= pc_in;       -- Update PC with new value
            else
                current_pc <= current_pc + 1;  -- Increment PC
            end if;
        end if;
        
    end process;

    pc_out <= current_pc;  -- Output the current PC value
end Behavioral;
