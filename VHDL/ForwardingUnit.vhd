--  Forwarding Unit module (implements the data forwarding logic and control signals)
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;

ENTITY ForwardingUnit IS
	PORT(
		IF_ID_reg_Rs_i 			: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
		IF_ID_reg_Rt_i 			: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
		ID_EX_reg_Rs_i 			: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
		ID_EX_reg_Rt_i 			: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
		EX_MEM_reg_Rd_i 		: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
		MEM_WB_reg_Rd_i 		: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
		EX_MEM_ctrl_RegWrite_i 	: IN STD_LOGIC;
		MEM_WB_ctrl_RegWrite_i 	: IN STD_LOGIC;
		forward_AE_o 			: OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
		forward_BE_o 			: OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
		forward_AD_o 			: OUT STD_LOGIC;
		forward_BD_o 			: OUT STD_LOGIC
	);
END ForwardingUnit;


ARCHITECTURE behavior OF ForwardingUnit IS
	SIGNAL EX_MEM_Rs_forward_w 	: STD_LOGIC;
	SIGNAL MEM_WB_Rs_forward_w 	: STD_LOGIC;
	SIGNAL EX_MEM_Rt_forward_w 	: STD_LOGIC;
	SIGNAL MEM_WB_Rt_forward_w 	: STD_LOGIC;
	SIGNAL forward_AE_w 			: STD_LOGIC_VECTOR(1 DOWNTO 0);
	SIGNAL forward_BE_w 			: STD_LOGIC_VECTOR(1 DOWNTO 0);
	SIGNAL forward_AD_w 			: STD_LOGIC;
	SIGNAL forward_BD_w 			: STD_LOGIC;
	SIGNAL ZERO_VEC				: STD_LOGIC_VECTOR(4 DOWNTO 0) := (others => '0');
BEGIN

	-- Forwarding to Execute
	EX_MEM_Rs_forward_w <= '1' WHEN ((EX_MEM_ctrl_RegWrite_i = '1') and (EX_MEM_reg_Rd_i /= ZERO_VEC) and (EX_MEM_reg_Rd_i = ID_EX_reg_Rs_i)) ELSE '0';
	MEM_WB_Rs_forward_w <= '1' WHEN ((MEM_WB_ctrl_RegWrite_i = '1') and (MEM_WB_reg_Rd_i /= ZERO_VEC) and (MEM_WB_reg_Rd_i = ID_EX_reg_Rs_i)) ELSE '0';
	EX_MEM_Rt_forward_w <= '1' WHEN ((EX_MEM_ctrl_RegWrite_i = '1') and (EX_MEM_reg_Rd_i /= ZERO_VEC) and (EX_MEM_reg_Rd_i = ID_EX_reg_Rt_i)) ELSE '0';
	MEM_WB_Rt_forward_w <= '1' WHEN ((MEM_WB_ctrl_RegWrite_i = '1') and (MEM_WB_reg_Rd_i /= ZERO_VEC) and (MEM_WB_reg_Rd_i = ID_EX_reg_Rt_i)) ELSE '0';
	
	forward_AE_w <= 	"10" WHEN EX_MEM_Rs_forward_w = '1' ELSE
					"01" WHEN MEM_WB_Rs_forward_w = '1' and EX_MEM_Rs_forward_w = '0' ELSE
					"00";
	
	forward_BE_w <= 	"10" WHEN EX_MEM_Rt_forward_w = '1' ELSE
					"01" WHEN MEM_WB_Rt_forward_w = '1' and EX_MEM_Rt_forward_w = '0' ELSE
					"00";
	
	forward_AE_o <= forward_AE_w;
	forward_BE_o <= forward_BE_w;
	
	-- Forwarding to IDecode (For Branches)
	forward_AD_w <= '1' WHEN (EX_MEM_ctrl_RegWrite_i = '1' and (EX_MEM_reg_Rd_i /= ZERO_VEC) and (EX_MEM_reg_Rd_i = IF_ID_reg_Rs_i))
						ELSE '0';
	
	forward_BD_w <= '1' WHEN (EX_MEM_ctrl_RegWrite_i = '1' and (EX_MEM_reg_Rd_i /= ZERO_VEC) and (EX_MEM_reg_Rd_i = IF_ID_reg_Rt_i))
						ELSE '0';
	
	forward_AD_o <= forward_AD_w;
	forward_BD_o <= forward_BD_w;
	

END behavior;


