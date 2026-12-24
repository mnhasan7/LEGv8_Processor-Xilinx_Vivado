----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/02/2024 11:02:44 PM
-- Design Name: 
-- Module Name: tb_Register_File - Behavioral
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

entity tb_Register_File is
end tb_Register_File;

architecture Behavioral of tb_Register_File is
    -- Testbench Signals
    signal clk : STD_LOGIC := '0';
    signal reset : STD_LOGIC := '0';
    signal reg_write : STD_LOGIC := '0';
    signal write_reg : STD_LOGIC_VECTOR(4 downto 0) := (others => '0');
    signal write_data : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal read_reg1 : STD_LOGIC_VECTOR(4 downto 0) := (others => '0');
    signal read_reg2 : STD_LOGIC_VECTOR(4 downto 0) := (others => '0');
    signal read_data1 : STD_LOGIC_VECTOR(31 downto 0);
    signal read_data2 : STD_LOGIC_VECTOR(31 downto 0);

    -- Instantiate the Register File
    component Register_File
        Port (
            clk : in STD_LOGIC;
            reset : in STD_LOGIC;
            reg_write : in STD_LOGIC;
            write_reg : in STD_LOGIC_VECTOR(4 downto 0);
            write_data : in STD_LOGIC_VECTOR(31 downto 0);
            read_reg1 : in STD_LOGIC_VECTOR(4 downto 0);
            read_reg2 : in STD_LOGIC_VECTOR(4 downto 0);
            read_data1 : out STD_LOGIC_VECTOR(31 downto 0);
            read_data2 : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

begin
    -- Connect the DUT (Device Under Test)
    uut: Register_File port map(
        clk => clk,
        reset => reset,
        reg_write => reg_write,
        write_reg => write_reg,
        write_data => write_data,
        read_reg1 => read_reg1,
        read_reg2 => read_reg2,
        read_data1 => read_data1,
        read_data2 => read_data2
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
        -- Reset Registers
        reset <= '1';
        wait for 10 ns;
        reset <= '0';

        -- Write Data to Register 5
        reg_write <= '1';
        write_reg <= "00101"; -- Register 5
        write_data <= X"0000000A"; -- Value 10
        wait for 10 ns;
        
        -- Write Data to Register 7
        reg_write <= '1';
        write_reg <= "00111"; -- Register 7
        write_data <= X"0000000A"; -- Value 10
        wait for 10 ns;

        -- Disable Write
        reg_write <= '0';
        wait for 10 ns;

        -- Read Data from Register 5 and Register 7
        read_reg1 <= "00101"; -- Register 5
        read_reg2 <= "00111"; -- Register 7
        wait for 10 ns;

        -- End Simulation
        wait;
    end process;
end Behavioral;
