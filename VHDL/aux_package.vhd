library IEEE;

use ieee.std_logic_1164.all;
USE work.cond_compilation_package.all;

package aux_package is

COMPONENT MIPS IS
	generic( 
			WORD_GRANULARITY 	: boolean := G_WORD_GRANULARITY;
	        MODELSIM 				: integer := G_MODELSIM;
			DATA_BUS_WIDTH 		: integer := 32;
			ITCM_ADDR_WIDTH 		: integer := G_ADDRWIDTH;
			DTCM_ADDR_WIDTH 		: integer := G_ADDRWIDTH;
			PC_WIDTH 				: integer := 10;
			FUNCT_WIDTH 			: integer := 6;
			DATA_WORDS_NUM 		: integer := G_DATA_WORDS_NUM;
			CLK_CNT_WIDTH 		: integer := 16;
			INST_CNT_WIDTH 		: integer := 16;
			STALL_CNT_WIDTH 		: integer := 8;
			FLUSH_CNT_WIDTH 		: integer := 8
	);
	PORT(
			rst_i 	 			: IN STD_LOGIC;
			BPADDR_i 			: IN STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0); -- helper input for SignalTap trigger
			clk_i 				: IN STD_LOGIC;
			IFpc_o 				: OUT STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			IDpc_o 				: OUT STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			EXpc_o 				: OUT STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			MEMpc_o 			: OUT STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			WBpc_o 			: OUT STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			IFinstruction_o 		: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			IDinstruction_o 		: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			EXinstruction_o 		: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			MEMinstruction_o 	: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			WBinstruction_o 		: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			signal_tap_trigger_o 	: OUT STD_LOGIC;
			flush_cnt_o 			: OUT STD_LOGIC_VECTOR(FLUSH_CNT_WIDTH-1 DOWNTO 0);
			stall_cnt_o 			: OUT STD_LOGIC_VECTOR(STALL_CNT_WIDTH-1 DOWNTO 0);
			mclk_cnt_o			: OUT STD_LOGIC_VECTOR(CLK_CNT_WIDTH-1 DOWNTO 0);
			inst_cnt_o 			: OUT STD_LOGIC_VECTOR(INST_CNT_WIDTH-1 DOWNTO 0)
	);
END COMPONENT;
---------------------------------------------------------
COMPONENT Ifetch IS
	generic(
		WORD_GRANULARITY 	: boolean := False;
		DATA_BUS_WIDTH 		: integer := 32;
		PC_WIDTH 				: integer := 10;
		NEXT_PC_WIDTH 		: integer := 8; -- NEXT_PC_WIDTH = PC_WIDTH-2
		ITCM_ADDR_WIDTH 		: integer := 8;
		WORDS_NUM 			: integer := 256;
		INST_CNT_WIDTH 		: integer := 16
	);
	PORT(
		clk_i, rst_i 				: IN STD_LOGIC;
		Jump_ctrl_i 				: IN STD_LOGIC_VECTOR(1 DOWNTO 0);
		branch_module_addr_i 	: IN STD_LOGIC_VECTOR(7 DOWNTO 0);
		branch_cond_i 			: IN STD_LOGIC;
		jr_addr_i					: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		PCWriteDisable_i 		: IN STD_LOGIC;
		jmp_full_addr_shifted2_i	: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		pc_o 					: OUT STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		pc_plus4_o 				: OUT STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		instruction_o 			: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		inst_cnt_o 				: OUT STD_LOGIC_VECTOR(INST_CNT_WIDTH-1 DOWNTO 0)
	);
END COMPONENT;
---------------------------------------------------------
COMPONENT Idecode IS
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
END COMPONENT;
---------------------------------------------------------
COMPONENT control IS
	generic(
		FUNCT_WIDTH 		: integer := 6
	);
   PORT(
		opcode_i 			: IN STD_LOGIC_VECTOR(5 DOWNTO 0);
		funct_i				: IN STD_LOGIC_VECTOR(FUNCT_WIDTH-1 DOWNTO 0);
		stall_i 				: IN STD_LOGIC;
		RegDst_ctrl_o 		: OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
		Jump_ctrl_o			: OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
		ALUSrc_ctrl_o 		: OUT STD_LOGIC;
		MemtoReg_ctrl_o 	: OUT STD_LOGIC;
		RegWrite_ctrl_o 		: OUT STD_LOGIC;
		MemRead_ctrl_o 		: OUT STD_LOGIC;
		MemWrite_ctrl_o	 	: OUT STD_LOGIC;
		Branch_ctrl_o 		: OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
		ALUOp_ctrl_o	 		: OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
	);
END COMPONENT;
---------------------------------------------------------
COMPONENT Execute IS
	generic(
		DATA_BUS_WIDTH 		: integer := 32;
		FUNCT_WIDTH 			: integer := 6;
		PC_WIDTH 				: integer := 10
	);
	PORT(	read_data1_i 					: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			read_data2_i 					: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			sign_extend_i 				: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			funct_i 						: IN STD_LOGIC_VECTOR(FUNCT_WIDTH-1 DOWNTO 0);
			shamt_i						: IN STD_LOGIC_VECTOR(10 DOWNTO 6);
			ALUOp_ctrl_i 				: IN STD_LOGIC_VECTOR(3 DOWNTO 0);
			ALUSrc_ctrl_i 				: IN STD_LOGIC;
			pc_plus4_i 					: IN STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			
			forwarded_ALU_res_i 			: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			forwarded_write_reg_data_i 	: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			forward_AE_i 				: IN STD_LOGIC_VECTOR(1 DOWNTO 0);
			forward_BE_i 				: IN STD_LOGIC_VECTOR(1 DOWNTO 0);
			reg_Rt_i 					: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
			reg_Rd_preMUX_i 			: IN STD_LOGIC_VECTOR(4 DOWNTO 0);
			RegDst_ctrl_EX_i 				: IN STD_LOGIC_VECTOR(1 DOWNTO 0);
			reg_Rd_postMUX_o 			: OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
			
			alu_res_o 					: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			mem_read_data_o 			: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0)
	);
END COMPONENT;
---------------------------------------------------------
COMPONENT dmemory IS
	generic(
		DATA_BUS_WIDTH 	: integer := 32;
		DTCM_ADDR_WIDTH 	: integer := 8;
		WORDS_NUM 		: integer := 256
	);
	PORT(
		clk_i,rst_i			: IN STD_LOGIC;
		dtcm_addr_i 			: IN STD_LOGIC_VECTOR(DTCM_ADDR_WIDTH-1 DOWNTO 0);
		dtcm_data_wr_i 		: IN STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		MemRead_ctrl_i  		: IN STD_LOGIC;
		MemWrite_ctrl_i 		: IN STD_LOGIC;
		dtcm_data_rd_o 		: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0)
	);
END COMPONENT;
---------------------------------------------------------
COMPONENT ForwardingUnit IS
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
END COMPONENT;
---------------------------------------------------------
COMPONENT HazardDetectionUnit IS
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
END COMPONENT;
---------------------------------------------------------
COMPONENT PLL IS
	PORT
	(
		areset		: IN STD_LOGIC  := '0';
		inclk0		: IN STD_LOGIC  := '0';
		c0			: OUT STD_LOGIC ;
		locked		: OUT STD_LOGIC 
	);
END COMPONENT;
---------------------------------------------------------		
COMPONENT Shifter IS
	GENERIC (
			n : INTEGER := 32;
			k : INTEGER := 5  --log2(n)
	);
	PORT (
		y 		: IN STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		x 		: IN STD_LOGIC_VECTOR (n-1 DOWNTO 0);
		shift_dir : IN STD_LOGIC; -- '1' for left, '0' for right
		outp 	: OUT STD_LOGIC_VECTOR (n-1 DOWNTO 0));
END COMPONENT;
---------------------------------------------------------		
end aux_package;
