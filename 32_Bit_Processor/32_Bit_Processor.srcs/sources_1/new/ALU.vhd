
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU is
    Port (
        A : in STD_LOGIC_VECTOR(31 downto 0);       -- Operand A
        B : in STD_LOGIC_VECTOR(31 downto 0);       -- Operand B / Shift amount / Immediate
        Opcode : in STD_LOGIC_VECTOR(3 downto 0); -- ALU Operation (11-bit)
        Result : out STD_LOGIC_VECTOR(31 downto 0); -- ALU Result
        Zero : out STD_LOGIC                         -- Zero flag
    );
end ALU;

architecture Behavioral of ALU is
    signal internal_result : STD_LOGIC_VECTOR(31 downto 0);
begin
    process(A, B, Opcode)
    begin
        case Opcode is
        when "1111" =>
            if (unsigned(A) > 0) then
                Zero <= '1';
            else
                Zero <= '0';
            end if;
            when "0000" => -- ADD
                internal_result <= std_logic_vector(unsigned(A) + unsigned(B));
            when "0001" => -- SUB
                internal_result <= std_logic_vector(unsigned(A) - unsigned(B));
            when "0010" => -- AND
                internal_result <= A and B;
            when "0011" => -- OR
                internal_result <= A or B;
            when "0100" => -- LSL
                internal_result <= std_logic_vector(shift_left(unsigned(A), to_integer(unsigned(B(4 downto 0)))));
            when "0101" => -- LSR
                internal_result <= std_logic_vector(shift_right(unsigned(A), to_integer(unsigned(B(4 downto 0)))));
            when "0110" => -- ADDI (Add Immediate)
                internal_result <= std_logic_vector(unsigned(A) + unsigned(B));
            when "0111" => -- CMP (Compare A and B)
                if A = B then
                    internal_result <= (others => '0'); -- Result is 0 for equality
                else
                    internal_result <= std_logic_vector(unsigned(A) - unsigned(B));
                end if;
            when "1000" => -- MOV (Move B to Result)
                internal_result <= B;
            when others => -- Default case
                internal_result <= (others => '0');
        end case;

        -- Set Zero flag if Result is zero
        if internal_result = X"00000000" then -- Fixed comparison
            Zero <= '1';
        else
            Zero <= '0';
        end if;

        Result <= internal_result; -- Assign the internal signal to the output
    end process;
end Behavioral;
