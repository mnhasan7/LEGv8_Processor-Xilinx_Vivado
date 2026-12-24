library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Control_Unit is
    Port (
        Opcode : in STD_LOGIC_VECTOR (10 downto 0); -- Instruction Opcode
        ALUControl : out STD_LOGIC_VECTOR (3 downto 0); -- ALU Operation Control
        RegWrite : out STD_LOGIC;               -- Register Write Enable
        MemRead : out STD_LOGIC;                -- Memory Read Enable
        MemWrite : out STD_LOGIC;               -- Memory Write Enable
        ALUSrc : out STD_LOGIC;                 -- ALU Source (Register/Immediate)
        MemToReg : out STD_LOGIC;               -- Memory to Register
        Branch : out STD_LOGIC                  -- Branch Control Signal
    );
end Control_Unit;

architecture Behavioral of Control_Unit is
begin
    process(Opcode)
    begin
        -- Default control signal values (NOP)
        ALUControl <= "0000";
        RegWrite <= '0';
        MemRead <= '0';
        MemWrite <= '0';
        ALUSrc <= '0';
        MemToReg <= '0';
        Branch <= '0';

        case Opcode is
            -- R-Type Instructions (ADD, SUB, AND, OR)
            when "10001011000" => -- ADD
                ALUControl <= "0000"; -- ALU performs ADD
                RegWrite <= '1';

            when "11001011000" => -- SUB
                ALUControl <= "0001"; -- ALU performs SUB
                RegWrite <= '1';

            when "10001010000" => -- AND
                ALUControl <= "0010"; -- ALU performs AND
                RegWrite <= '1';

            when "10101010000" => -- OR
                ALUControl <= "0011"; -- ALU performs OR
                RegWrite <= '1';

            -- I-Type Instructions (ADDI)
            when "10010001000" => -- ADDI
                ALUControl <= "0000"; -- ALU performs ADD
                RegWrite <= '1';
                ALUSrc <= '1'; -- Use immediate value

            -- D-Type Instructions (LDUR, STUR)
            when "11111000010" => -- LDUR (Load)
                ALUControl <= "0000"; -- ALU performs ADD to calculate address
                RegWrite <= '1';
                MemRead <= '1';
                MemToReg <= '1'; -- Load result to register

            when "11111000000" => -- STUR (Store)
                ALUControl <= "0000"; -- ALU performs ADD to calculate address
                MemWrite <= '1';

            -- B-Type Instructions (Branch)
            when "01010100000" => -- B (Unconditional Branch)
                ALUControl <= "1111";
                Branch <= '1';

            -- CB-Type Instructions (Compare and Branch)
            when "10110100000" => -- CBZ (Compare and Branch on Zero)
                ALUControl <= "0001"; -- ALU performs SUB for comparison
                Branch <= '1';

            when others =>
                -- Default case (NOP)
                ALUControl <= "0000";
                RegWrite <= '0';
                MemRead <= '0';
                MemWrite <= '0';
                ALUSrc <= '0';
                MemToReg <= '0';
                Branch <= '0';
        end case;
    end process;
end Behavioral;
