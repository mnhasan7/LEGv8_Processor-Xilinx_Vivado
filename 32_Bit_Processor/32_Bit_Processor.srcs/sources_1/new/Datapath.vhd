library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Datapath is
    Port (
        clk : in STD_LOGIC;                       -- Clock signal
        reset : in STD_LOGIC;                     -- Reset signal
        instruction : in STD_LOGIC_VECTOR(31 downto 0); -- Instruction from memory
        zero : out STD_LOGIC                      -- Zero flag for branches
    );
end Datapath;

architecture Behavioral of Datapath is
    -- Internal Signals
    signal pc : STD_LOGIC_VECTOR(31 downto 0) := (others => '0'); -- Program Counter
    signal next_pc : STD_LOGIC_VECTOR(31 downto 0);
    signal alu_result : STD_LOGIC_VECTOR(31 downto 0);
    signal reg_data1, reg_data2, write_data : STD_LOGIC_VECTOR(31 downto 0);
    signal alu_src : STD_LOGIC_VECTOR(31 downto 0);
    signal mem_data : STD_LOGIC_VECTOR(31 downto 0);
    signal imm_extended : STD_LOGIC_VECTOR(31 downto 0);
    signal alu_control : STD_LOGIC_VECTOR(3 downto 0); --(3 downto 0)
    signal reg_write, mem_read, mem_write, alu_src_sel, mem_to_reg, branch : STD_LOGIC;

begin
    -- Program Counter
    PC_inst: entity work.PC
        Port map (
            clk => clk,
            reset => reset,
            pc_in => next_pc,
            pc_write => '1', -- Always update the PC
            pc_out => pc
        );

    -- Instruction Memory
    -- The `instruction` input simulates the instruction memory.

    -- Control Unit
    CU_inst: entity work.Control_Unit
        Port map (
            Opcode => instruction(31 downto 21), -- Extract opcode
            ALUControl => alu_control,
            RegWrite => reg_write,
            MemRead => mem_read,
            MemWrite => mem_write,
            ALUSrc => alu_src_sel,
            MemToReg => mem_to_reg,
            Branch => branch
        );

    -- Register File
    RF_inst: entity work.Register_File
        Port map (
            clk => clk,
            reset => reset,
            reg_write => reg_write,
            write_reg => instruction(4 downto 0), -- Destination register
            write_data => write_data,
            read_reg1 => instruction(20 downto 16), -- First operand
            read_reg2 => instruction(9 downto 5), -- Second operand
            read_data1 => reg_data1,
            read_data2 => reg_data2
        );

    -- Sign Extender
    SEx_inst: entity work.Sign_Extender
        Port map (
            SEx_in => instruction(11 downto 0), -- Immediate value
            SEx_out => imm_extended
        );

    -- Multiplexer for ALU Source
    MUX_ALUSrc_inst: entity work.MUX2to1
        Port map (
            in0 => reg_data2,             -- Register value
            in1 => imm_extended,          -- Immediate value
            sel => alu_src_sel,           -- ALU Source selector
            mux_out => alu_src
        );

    -- ALU
    ALU_inst: entity work.ALU
        Port map (
            A => reg_data1,
            B => alu_src,
            Opcode => alu_control,
            Result => alu_result,
            Zero => zero
        );

    -- Data Memory
    DM_inst: entity work.Data_Memory
        Port map (
            clk => clk,
            MemWrite => mem_write,
            MemRead => mem_read,
            address => alu_result,
            write_data => reg_data2,
            read_data => mem_data
        );

    -- Multiplexer for Write Data
    MUX_WriteData_inst: entity work.MUX2to1
        Port map (
            in0 => alu_result,            -- ALU result
            in1 => mem_data,              -- Data from memory
            sel => mem_to_reg,            -- MemToReg selector
            mux_out => write_data
        );

    -- Next PC Logic
    next_pc <= std_logic_vector(unsigned(pc) + 4); -- Convert pc to unsigned, add 4, and convert back
end Behavioral;
