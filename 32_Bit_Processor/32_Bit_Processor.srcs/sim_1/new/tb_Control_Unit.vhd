

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_Control_Unit is
end tb_Control_Unit;

architecture Behavioral of tb_Control_Unit is
    -- Testbench Signals
    signal Opcode : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal ALUControl : STD_LOGIC_VECTOR(3 downto 0);
    signal RegWrite : STD_LOGIC;
    signal MemRead : STD_LOGIC;
    signal MemWrite : STD_LOGIC;
    signal ALUSrc : STD_LOGIC;
    signal MemToReg : STD_LOGIC;
    signal Branch : STD_LOGIC;

    -- Instantiate the Control Unit
    component Control_Unit
        Port (
            Opcode : in STD_LOGIC_VECTOR(3 downto 0);
            ALUControl : out STD_LOGIC_VECTOR(3 downto 0);
            RegWrite : out STD_LOGIC;
            MemRead : out STD_LOGIC;
            MemWrite : out STD_LOGIC;
            ALUSrc : out STD_LOGIC;
            MemToReg : out STD_LOGIC;
            Branch : out STD_LOGIC
        );
    end component;

begin
    -- Connect the DUT (Device Under Test)
    uut: Control_Unit port map(
        Opcode => Opcode,
        ALUControl => ALUControl,
        RegWrite => RegWrite,
        MemRead => MemRead,
        MemWrite => MemWrite,
        ALUSrc => ALUSrc,
        MemToReg => MemToReg,
        Branch => Branch
    );

    -- Test Sequence
    process
    begin
        -- Test ADD
        Opcode <= "0000";
        wait for 10 ns;

        -- Test SUB
        Opcode <= "0001";
        wait for 10 ns;

        -- Test AND
        Opcode <= "0010";
        wait for 10 ns;

        -- Test OR
        Opcode <= "0011";
        wait for 10 ns;

        -- Test ADDI
        Opcode <= "0100";
        wait for 10 ns;

        -- Test LDUR
        Opcode <= "0101";
        wait for 10 ns;

        -- Test STUR
        Opcode <= "0110";
        wait for 10 ns;

        -- Test B
        Opcode <= "0111";
        wait for 10 ns;

        -- Test CBZ
        Opcode <= "1000";
        wait for 10 ns;

        -- End Simulation
        wait;
    end process;
end Behavioral;
