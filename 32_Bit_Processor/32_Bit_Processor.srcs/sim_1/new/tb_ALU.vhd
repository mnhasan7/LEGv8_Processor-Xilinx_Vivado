----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/03/2024 12:04:32 AM
-- Design Name: 
-- Module Name: tb_ALU - Behavioral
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

entity tb_ALU is
end tb_ALU;

architecture Behavioral of tb_ALU is
    -- Testbench Signals
    signal A : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal B : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal Opcode : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal Result : STD_LOGIC_VECTOR(31 downto 0);
    signal Zero : STD_LOGIC;

    -- Instantiate the ALU
    component ALU
        Port (
            A : in STD_LOGIC_VECTOR(31 downto 0);
            B : in STD_LOGIC_VECTOR(31 downto 0);
            Opcode : in STD_LOGIC_VECTOR(3 downto 0);
            Result : out STD_LOGIC_VECTOR(31 downto 0);
            Zero : out STD_LOGIC
        );
    end component;

begin
    -- Connect the DUT (Device Under Test)
    uut: ALU port map(
        A => A,
        B => B,
        Opcode => Opcode,
        Result => Result,
        Zero => Zero
    );

    -- Test Sequence
    process
    begin
        -- Test ADD
        A <= X"00000005"; B <= X"00000003"; Opcode <= "0000";
        wait for 10 ns;

        -- Test SUB
        A <= X"00000008"; B <= X"00000002"; Opcode <= "0001";
        wait for 10 ns;

        -- Test AND
        A <= X"0000000F"; B <= X"00000003"; Opcode <= "0010";
        wait for 10 ns;

        -- Test OR
        A <= X"0000000F"; B <= X"00000003"; Opcode <= "0011";
        wait for 10 ns;

        -- Test LSL
        A <= X"00000001"; B <= X"00000002"; Opcode <= "0100";
        wait for 10 ns;

        -- Test LSR
        A <= X"00000004"; B <= X"00000001"; Opcode <= "0101";
        wait for 10 ns;

        -- Test ADDI
        A <= X"00000005"; B <= X"00000002"; Opcode <= "0110";
        wait for 10 ns;

        -- Test CMP
        A <= X"00000005"; B <= X"00000005"; Opcode <= "0111";
        wait for 10 ns;

        -- Test MOV
        A <= (others => '0'); B <= X"0000000A"; Opcode <= "1000";
        wait for 10 ns;

        -- End Simulation
        wait;
    end process;
end Behavioral;
