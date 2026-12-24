----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/05/2024 12:11:19 AM
-- Design Name: 
-- Module Name: tb_Data_Memory - Behavioral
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

entity tb_Data_Memory is
end tb_Data_Memory;

architecture Behavioral of tb_Data_Memory is
    -- Testbench Signals
    signal clk : STD_LOGIC := '0';
    signal MemWrite : STD_LOGIC := '0';
    signal MemRead : STD_LOGIC := '0';
    signal address : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal write_data : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal read_data : STD_LOGIC_VECTOR(31 downto 0);

    -- Instantiate the Data Memory
    component Data_Memory
        Port (
            clk : in STD_LOGIC;
            MemWrite : in STD_LOGIC;
            MemRead : in STD_LOGIC;
            address : in STD_LOGIC_VECTOR(31 downto 0);
            write_data : in STD_LOGIC_VECTOR(31 downto 0);
            read_data : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

begin
    -- Connect the DUT (Device Under Test)
    uut: Data_Memory port map(
        clk => clk,
        MemWrite => MemWrite,
        MemRead => MemRead,
        address => address,
        write_data => write_data,
        read_data => read_data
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
    process
    begin
        -- Write Data to Address 0x04
        address <= X"00000004";
        write_data <= X"DEADBEEF";
        MemWrite <= '1';
        wait for 10 ns;
        MemWrite <= '0';

        -- Read Data from Address 0x04
        address <= X"00000004";
        MemRead <= '1';
        wait for 10 ns;
        MemRead <= '0';

        -- Write Data to Address 0x08
        address <= X"00000008";
        write_data <= X"12345678";
        MemWrite <= '1';
        wait for 10 ns;
        MemWrite <= '0';

        -- Read Data from Address 0x08
        address <= X"00000008";
        MemRead <= '1';
        wait for 10 ns;
        MemRead <= '0';

        -- End Simulation
        wait;
    end process;
end Behavioral;
