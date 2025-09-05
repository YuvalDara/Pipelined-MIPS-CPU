--  Hazard Detection Unit module (implements the hazard detection logic to prevent load-use and branch/jump hazards in Multicycle MIPS)
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;


ENTITY HazardDetectionUnit IS
	GENERIC(
		STALL_CNT_WIDTH : integer := 8;
		FLUSH_CNT_WIDTH : integer := 8
	);
	PORT(
		clk_i 						: IN STD_LOGIC;
		rst_i 						: IN STD_LOGIC;
		ID_EX_MemRead_i 			: IN STD_LOGIC;
		ID_EX_reg_Rt_i 				: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
		IF_ID_reg_Rs_i 				: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
		IF_ID_reg_Rt_i 				: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
		
		EX_MEM_ctrl_MemRead_i 		: IN STD_LOGIC;
		EX_MEM_reg_Rd_i 			: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
		ID_EX_RegWrite_i 			: IN STD_LOGIC;
		ID_EX_reg_Rd_i 				: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
		ID_EX_ctrl_MemRead_i 		: IN STD_LOGIC;
		branch_ctrl_i 				: IN STD_LOGIC_VECTOR(1 DOWNTO 0);
		jump_ctrl_i 					: IN STD_LOGIC_VECTOR(1 DOWNTO 0);
		take_branch_i 				: IN STD_LOGIC;
		
		PCWriteDisable_o 			: OUT STD_LOGIC;
		IF_ID_BarrierWriteDisable_o 	: OUT STD_LOGIC;
		stall_o 						: OUT STD_LOGIC;
		flush_o 						: OUT STD_LOGIC;
		stall_cnt_o 					: OUT STD_LOGIC_VECTOR(STALL_CNT_WIDTH-1 DOWNTO 0);
		flush_cnt_o 					: OUT STD_LOGIC_VECTOR(FLUSH_CNT_WIDTH-1 DOWNTO 0)
	);
END HazardDetectionUnit;


ARCHITECTURE behavior OF HazardDetectionUnit IS
	SIGNAL stall_w 			: STD_LOGIC;
	SIGNAL flush_w 			: STD_LOGIC;
	SIGNAL LoadUse_stall_w 	: STD_LOGIC;
	SIGNAL Br_single_stall_w 	: STD_LOGIC;
	SIGNAL Br_double_stall_w : STD_LOGIC;
	SIGNAL stall_cnt_q 		: STD_LOGIC_VECTOR(STALL_CNT_WIDTH-1 DOWNTO 0);
	SIGNAL flush_cnt_q 		: STD_LOGIC_VECTOR(FLUSH_CNT_WIDTH-1 DOWNTO 0);
	
	SIGNAL ZERO_VEC		: STD_LOGIC_VECTOR(4 DOWNTO 0) := (others => '0');
	
BEGIN
	
	-- Load use Hazard
	LoadUse_stall_w <= '1' WHEN (ID_EX_MemRead_i = '1' and ((ID_EX_reg_Rt_i = IF_ID_reg_Rs_i) or (ID_EX_reg_Rt_i = IF_ID_reg_Rt_i)))
			ELSE '0';
	-- Branch single stall
	Br_single_stall_w <= '1' WHEN (branch_ctrl_i /= "00")
								and
								((EX_MEM_ctrl_MemRead_i = '1' and (EX_MEM_reg_Rd_i /= ZERO_VEC) and ((EX_MEM_reg_Rd_i = IF_ID_reg_Rs_i) or (EX_MEM_reg_Rd_i = IF_ID_reg_Rt_i))) -- load 2 commands behind
								or
								(ID_EX_RegWrite_i = '1' and (ID_EX_reg_Rd_i /= ZERO_VEC) and ((ID_EX_reg_Rd_i = IF_ID_reg_Rs_i) or (ID_EX_reg_Rd_i = IF_ID_reg_Rt_i)))) -- destination of an ALU instruction 1 behind
						ELSE '0';
	-- Branch 2 stalls - in practice we put 1 stall here and the next is added in the next cycle detected in Br_single_stall_w
	Br_double_stall_w <= '1' WHEN (branch_ctrl_i /= "00") and (ID_EX_ctrl_MemRead_i = '1' and (ID_EX_reg_Rd_i /= ZERO_VEC) and ((ID_EX_reg_Rd_i = IF_ID_reg_Rs_i) or (ID_EX_reg_Rd_i = IF_ID_reg_Rt_i))) -- load 2 commands behind
						ELSE '0';
	
	-- Output:
	stall_w 						<= LoadUse_stall_w or Br_single_stall_w or Br_double_stall_w;
	stall_o 						<= stall_w;
	PCWriteDisable_o 			<= stall_w;
	IF_ID_BarrierWriteDisable_o 	<= stall_w;
	
	-- flush logic: jump or (branch without stall)
	-- (stall and jump can happen at the same time, branch can only occur without a stall, since a stall means we're waiting for operand values, in which case we cant evaluate the branch condition yet)
	flush_w 						<= '1' WHEN ((take_branch_i = '1' and stall_w = '0') or jump_ctrl_i /= "00")
									ELSE '0';
	flush_o 						<= flush_w;

---------------------------------------------------------------------------------------
--						Stall and Flush Counters
---------------------------------------------------------------------------------------
	process (clk_i, rst_i)
	begin
		if rst_i = '1' then
			stall_cnt_q <= (others => '0');
		elsif rising_edge(clk_i) then
			if (stall_w = '1') then
				stall_cnt_q <= stall_cnt_q + '1';
			end if;
		end if;
	end process;
---------------------------------------------------------------------------------------
	process (clk_i, rst_i)
	begin
		if rst_i = '1' then
			flush_cnt_q <= (others => '0');
		elsif rising_edge(clk_i) then
			if (flush_w = '1') then
				flush_cnt_q <= flush_cnt_q + '1';
			end if;
		end if;
	end process;
---------------------------------------------------------------------------------------
	stall_cnt_o 	<= 	stall_cnt_q;
	flush_cnt_o 	<= 	flush_cnt_q;

END behavior;


