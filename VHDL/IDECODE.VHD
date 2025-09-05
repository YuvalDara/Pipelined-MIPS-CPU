--  Idecode module (implements the register file for the MIPS computer
LIBRARY IEEE; 		
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;


ENTITY Idecode IS
	generic(
		DATA_BUS_WIDTH 		: integer := 32;
		PC_WIDTH 				: integer := 10
	);
	PORT(	clk_i, rst_i			: IN STD_LOGIC;
			instruction_i 			: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			dtcm_data_rd_i 		: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			alu_result_i			: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			RegWrite_ctrl_i 		: IN STD_LOGIC;
			MemtoReg_ctrl_WB_i 	: IN STD_LOGIC;
			RegDst_ctrl_WB_i 	: IN STD_LOGIC_VECTOR(1 DOWNTO 0);
			pc_plus_4_ID_i 		: IN STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			Branch_ctrl_EX_i 		: IN STD_LOGIC_VECTOR(1 DOWNTO 0);
			
			forwarded_ALU_res_i 	: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			forward_AD_i			: IN STD_LOGIC;
			forward_BD_i			: IN STD_LOGIC;
			pc_plus4_WB_i 		: IN STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			write_reg_addr_i 		: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
			
			read_data1_o			: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			read_data2_o			: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			sign_extend_o 		: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			write_reg_data_o 		: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			branch_module_res_o : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
			branch_cond_hold_o 	: OUT STD_LOGIC;
			address_shifted2_o 	: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0)
	);
END Idecode;


ARCHITECTURE behavior OF Idecode IS
	TYPE register_file IS ARRAY (0 TO 31) OF STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);

	SIGNAL RF_q						: register_file;
	SIGNAL write_reg_data_w 			: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL rs_register_w				: STD_LOGIC_VECTOR( 4 DOWNTO 0);
	SIGNAL rt_register_w				: STD_LOGIC_VECTOR( 4 DOWNTO 0);
	SIGNAL rd_register_w				: STD_LOGIC_VECTOR( 4 DOWNTO 0);
	SIGNAL imm_value_w				: STD_LOGIC_VECTOR( 15 DOWNTO 0);
	SIGNAL branch_adder_res_mid_w 	: STD_LOGIC_VECTOR(7 DOWNTO 0);
	SIGNAL zero_w 					: STD_LOGIC;
	
	SIGNAL read_data1_mid_w 		: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL read_data2_mid_w 		: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL comparatorA_in_w 		: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL comparatorB_in_w 		: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL zeros_helper				: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0) := (others => '0');
	
BEGIN

	rs_register_w 		<= instruction_i(25 DOWNTO 21);
   	rt_register_w 		<= instruction_i(20 DOWNTO 16);
   	rd_register_w			<= instruction_i(15 DOWNTO 11);
   	imm_value_w 		<= instruction_i(15 DOWNTO 0);
	
	-- Read Register 1 Operation
	read_data1_mid_w 	<= RF_q(CONV_INTEGER(rs_register_w));
	read_data1_o 		<= read_data1_mid_w;
	
	-- Read Register 2 Operation	
	read_data2_mid_w 	<= RF_q(CONV_INTEGER(rt_register_w));
	read_data2_o 		<= read_data2_mid_w;
	
	address_shifted2_o 	<= instruction_i(DATA_BUS_WIDTH-3 DOWNTO 0) & b"00"; -- jump address
	
	-- In Writeback: Mux to choose writeback data (JAL/Memory read/ALU operation result)
	write_reg_data_w <= 	(zeros_helper(DATA_BUS_WIDTH-1 DOWNTO PC_WIDTH) & pc_plus4_WB_i) WHEN (RegDst_ctrl_WB_i = "10") ELSE -- Jal
						dtcm_data_rd_i WHEN (MemtoReg_ctrl_WB_i = '1') ELSE -- Memory Read
						alu_result_i(DATA_BUS_WIDTH-1 DOWNTO 0); -- ALU operation result
	write_reg_data_o <= 	write_reg_data_w;
	
	-- in IDecode:
	-- Sign Extend 16-bits to 32-bits
    sign_extend_o <= 	X"0000" & imm_value_w WHEN imm_value_w(15) = '0' ELSE
						X"FFFF" & imm_value_w;
	-- Branch:
	-- Zero Flag
	comparatorA_in_w 	<= forwarded_ALU_res_i WHEN forward_AD_i = '1' ELSE read_data1_mid_w;
	comparatorB_in_w 	<= forwarded_ALU_res_i WHEN forward_BD_i = '1' ELSE read_data2_mid_w;
	zero_w 				<= '1' WHEN (comparatorA_in_w - comparatorB_in_w = x"00000000") ELSE '0';
	-- Adder to compute Branch Address
	branch_adder_res_mid_w 	<= pc_plus_4_ID_i(PC_WIDTH-1 DOWNTO 2) + sign_extend_o(7 DOWNTO 0);
	branch_module_res_o 	<= branch_adder_res_mid_w(7 DOWNTO 0);
	branch_cond_hold_o 		<= '1' WHEN (((Branch_ctrl_EX_i = "10") AND (zero_w = '1')) OR ((Branch_ctrl_EX_i = "01") AND (zero_w = '0'))) ELSE '0';
	
	process(clk_i,rst_i)
	begin
		if (rst_i='1') then
			FOR i IN 0 TO 31 LOOP
				RF_q(i) <= CONV_STD_LOGIC_VECTOR(0,32);
			END LOOP;
		elsif (clk_i'event and clk_i='0') then
			if (RegWrite_ctrl_i = '1' AND write_reg_addr_i /= 0) then
				RF_q(CONV_INTEGER(write_reg_addr_i)) <= write_reg_data_w;
			end if;
		end if;
	end process;

END behavior;





