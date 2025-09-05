LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
use ieee.std_logic_unsigned.all;
USE work.cond_compilation_package.all;
USE work.aux_package.all;

ENTITY MIPS IS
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
			rst_i		 			: IN STD_LOGIC;
			BPADDR_i 			: IN STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0); -- helper input for SignalTap trigger
			clk_i					: IN STD_LOGIC;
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
END MIPS;
-------------------------------------------------------------------------------------
ARCHITECTURE structure OF MIPS IS

	SIGNAL rst_i_t 					: STD_LOGIC;
	
	-- MIPS top signals
	SIGNAL MCLK_w 				: STD_LOGIC;
	SIGNAL mclk_cnt_q				: STD_LOGIC_VECTOR(CLK_CNT_WIDTH-1 DOWNTO 0);
	SIGNAL inst_cnt_w				: STD_LOGIC_VECTOR(INST_CNT_WIDTH-1 DOWNTO 0);
	
	-- signals that originated in IF
	SIGNAL pc_IF_w 					: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL pc_ID_w 					: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL pc_EX_w 				: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL pc_MEM_w 				: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL pc_WB_w 				: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL pc_plus4_IF_w 			: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL pc_plus4_ID_w 			: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL pc_plus4_EX_w 			: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL pc_plus4_MEM_w 			: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL pc_plus4_WB_w 			: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
	SIGNAL instruction_IF_w			: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL instruction_ID_w			: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL instruction_EX_w			: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL instruction_MEM_w		: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL instruction_WB_w			: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	
	-- Signals that originated from Memory
	SIGNAL dtcm_data_rd_MEM_w 	: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL dtcm_data_rd_WB_w 		: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	
	-- Signals that originated from ID
	SIGNAL read_data1_ID_w 			: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL read_data1_EX_w 			: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL read_data2_ID_w 			: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL read_data2_EX_w 			: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL sign_extend_w 			: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL sign_extend_ID_w 		: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL sign_extend_EX_w 		: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL zero_w 					: STD_LOGIC;
	
	SIGNAL reg_Rs_addr_EX_w 			: STD_LOGIC_VECTOR(4 DOWNTO 0);
	SIGNAL reg_Rt_addr_EX_w 			: STD_LOGIC_VECTOR(4 DOWNTO 0);
	SIGNAL reg_Rd_addr_EX_preMUX_w 	: STD_LOGIC_VECTOR(4 DOWNTO 0);
	SIGNAL branch_module_res_w 		: STD_LOGIC_VECTOR(7 DOWNTO 0);
	SIGNAL branch_cond_hold_from_ID_w 	: STD_LOGIC;
	SIGNAL jmp_addr_from_ID_w 			: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	
	-- Signals that originated from Execute
	SIGNAL alu_result_EX_w 				: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL alu_result_MEM_w 			: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL DMEM_addr_input_w 			: STD_LOGIC_VECTOR(DTCM_ADDR_WIDTH-1 DOWNTO 0);
	SIGNAL alu_result_WB_w 				: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL reg_Rd_addr_EX_postMUX_w 	: STD_LOGIC_VECTOR(4 DOWNTO 0);
	SIGNAL reg_Rd_addr_MEM_w 			: STD_LOGIC_VECTOR(4 DOWNTO 0);
	SIGNAL reg_Rd_addr_WB_w 			: STD_LOGIC_VECTOR(4 DOWNTO 0);
	SIGNAL mem_write_data_EX_w 		: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL mem_write_data_MEM_w 		: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	
	-- Signals that originated from Control
	SIGNAL branch_w 					: STD_LOGIC_VECTOR(1 DOWNTO 0);
	SIGNAL jump_w 						: STD_LOGIC_VECTOR(1 DOWNTO 0);
	
	SIGNAL alu_src_ctrlToEX_ID_w 			: STD_LOGIC;
	SIGNAL alu_src_ctrlToEX_EX_w 			: STD_LOGIC;
	SIGNAL alu_op_ctrlToEx_ID_w 			: STD_LOGIC_VECTOR(3 DOWNTO 0);
	SIGNAL alu_op_ctrlToEx_EX_w 			: STD_LOGIC_VECTOR(3 DOWNTO 0);
	
	SIGNAL mem_read_ctrlToMEM_ID_w 	: STD_LOGIC;
	SIGNAL mem_read_ctrlToMEM_EX_w 	: STD_LOGIC;
	SIGNAL mem_read_ctrlToMEM_MEM_w 	: STD_LOGIC;
	SIGNAL mem_write_ctrlToMEM_ID_w 	: STD_LOGIC;
	SIGNAL mem_write_ctrlToMEM_EX_w 	: STD_LOGIC;
	SIGNAL mem_write_ctrlToMEM_MEM_w : STD_LOGIC;
	
	SIGNAL reg_dst_ctrlToWB_ID_w 		: STD_LOGIC_VECTOR(1 DOWNTO 0);
	SIGNAL reg_dst_ctrlToWB_EX_w 		: STD_LOGIC_VECTOR(1 DOWNTO 0);
	SIGNAL reg_dst_ctrlToWB_MEM_w 		: STD_LOGIC_VECTOR(1 DOWNTO 0);
	SIGNAL reg_dst_ctrlToWB_WB_w 		: STD_LOGIC_VECTOR(1 DOWNTO 0);
	SIGNAL MemtoReg_ctrlToWB_ID_w 	: STD_LOGIC;
	SIGNAL MemtoReg_ctrlToWB_EX_w 	: STD_LOGIC;
	SIGNAL MemtoReg_ctrlToWB_MEM_w 	: STD_LOGIC;
	SIGNAL MemtoReg_ctrlToWB_WB_w 	: STD_LOGIC;
	SIGNAL reg_write_ctrlToWB_ID_w 		: STD_LOGIC;
	SIGNAL reg_write_ctrlToWB_EX_w 		: STD_LOGIC;
	SIGNAL reg_write_ctrlToWB_MEM_w 	: STD_LOGIC;
	SIGNAL reg_write_ctrlToWB_WB_w 		: STD_LOGIC;
	
	-- forwarding unit signals
	SIGNAL forward_AE_w 				: STD_LOGIC_VECTOR(1 DOWNTO 0);
	SIGNAL forward_BE_w 				: STD_LOGIC_VECTOR(1 DOWNTO 0);
	SIGNAL forward_AD_w 				: STD_LOGIC;
	SIGNAL forward_BD_w 				: STD_LOGIC;
	
	-- hazard detection unit signals
	SIGNAL write_reg_data_fromWB_w 		: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
	SIGNAL IF_ID_BarrierWriteDisable_w 	: STD_LOGIC;
	SIGNAL PCWriteDisable_w 			: STD_LOGIC;
	SIGNAL stall_w 						: STD_LOGIC;
	SIGNAL flush_w 						: STD_LOGIC;
	SIGNAL stall_cnt_w 					: STD_LOGIC_VECTOR(STALL_CNT_WIDTH-1 DOWNTO 0);
	SIGNAL flush_cnt_w 					: STD_LOGIC_VECTOR(FLUSH_CNT_WIDTH-1 DOWNTO 0);

BEGIN
	-- the reset button on the FPGA board is Pull Down
	rst_i_t <= not(rst_i);
	
	-- connect the PLL component if not simulating
	G0:
	if (MODELSIM = 0) generate
	  MCLK: PLL
		PORT MAP (
			inclk0 	=> clk_i,
			c0 		=> MCLK_w
		);
	else generate
		MCLK_w <= clk_i;
	end generate;
	

	-- copy important signals to output pins for easy display in Simulator
	IFpc_o 				<= pc_IF_w;
	IDpc_o 				<= pc_ID_w;
	EXpc_o 				<= pc_EX_w;
	MEMpc_o 			<= pc_MEM_w;
	WBpc_o 			<= pc_WB_w;
	IFinstruction_o 		<= instruction_IF_w;
	IDinstruction_o 		<= instruction_ID_w;
	EXinstruction_o 		<= instruction_EX_w;
	MEMinstruction_o 	<= instruction_MEM_w;
	WBinstruction_o 		<= instruction_WB_w;
	signal_tap_trigger_o 	<= '1' WHEN ((BPADDR_i = pc_IF_w(9 DOWNTO 2)) AND (BPADDR_i /= x"00")) ELSE '0';
	flush_cnt_o 			<= flush_cnt_w;
	stall_cnt_o 			<= stall_cnt_w;
	
	-- Barrier IF/ID
	process (MCLK_w, rst_i_t)
	begin
		if (rst_i_t = '1') then
			pc_ID_w 			<= (others => '0');
			instruction_ID_w 		<= (others => '0');
			pc_plus4_ID_w 		<= (others => '0');
			
		elsif rising_edge(MCLK_w) then -- flush overwrites stall: if flush -> flush registers, otherwise: no stall -> update, stall -> don't update
				if (flush_w = '1') then
					pc_ID_w 			<= (others => '0');
					instruction_ID_w 		<= (others => '0');
					pc_plus4_ID_w 		<= (others => '0');
				elsif(IF_ID_BarrierWriteDisable_w = '0') then
					pc_ID_w 			<= pc_IF_w;
					instruction_ID_w		<= instruction_IF_w;
					pc_plus4_ID_w 		<= pc_plus4_IF_w;
					
				end if;
		end if;
	end process;
	
	-- Barrier ID/EX
	process (MCLK_w, rst_i_t)
	begin
		if (rst_i_t = '1') then
			pc_EX_w 					<= (others => '0');
			instruction_EX_w 				<= (others => '0');
			pc_plus4_EX_w 				<= (others => '0');
			sign_extend_EX_w 			<= (others => '0');
			read_data1_EX_w 				<= (others => '0');
			read_data2_EX_w 				<= (others => '0');
			
			reg_Rs_addr_EX_w 			<= (others => '0');
			reg_Rt_addr_EX_w 			<= (others => '0');
			reg_Rd_addr_EX_preMUX_w	<= (others => '0');
			
			-- control signals
			alu_src_ctrlToEX_EX_w 		<= '0';
			alu_op_ctrlToEx_EX_w 			<= (others => '0');
			mem_read_ctrlToMEM_EX_w 	<= '0';
			mem_write_ctrlToMEM_EX_w 	<= '0';
			reg_dst_ctrlToWB_EX_w 		<= (others => '0');
			MemtoReg_ctrlToWB_EX_w 	<= '0';
			reg_write_ctrlToWB_EX_w 		<= '0';
			
		elsif rising_edge(MCLK_w) then
			pc_EX_w 					<= pc_ID_w;
			sign_extend_EX_w 			<= sign_extend_ID_w;
			read_data1_EX_w 				<= read_data1_ID_w;
			read_data2_EX_w 				<= read_data2_ID_w;
			reg_Rs_addr_EX_w 			<= instruction_ID_w(25 DOWNTO 21);
			reg_Rt_addr_EX_w 			<= instruction_ID_w(20 DOWNTO 16);
			reg_Rd_addr_EX_preMUX_w 	<= instruction_ID_w(15 DOWNTO 11);
			
			if (stall_w = '1') then
				instruction_EX_w				<= (others => '0');
				pc_plus4_EX_w 				<= (others => '0');
				-- control signals
				reg_dst_ctrlToWB_EX_w 		<= (others => '0');
				alu_src_ctrlToEX_EX_w 		<= '0';
				MemtoReg_ctrlToWB_EX_w 	<= '0';
				reg_write_ctrlToWB_EX_w 		<= '0';
				mem_read_ctrlToMEM_EX_w 	<= '0';
				mem_write_ctrlToMEM_EX_w 	<= '0';
				alu_op_ctrlToEx_EX_w 			<= (others => '0');
			else
				instruction_EX_w				<= instruction_ID_w;
				pc_plus4_EX_w 				<= pc_plus4_ID_w;
				-- control signals
				alu_src_ctrlToEX_EX_w 		<= alu_src_ctrlToEX_ID_w;
				alu_op_ctrlToEx_EX_w 			<= alu_op_ctrlToEx_ID_w;
				mem_read_ctrlToMEM_EX_w 	<= mem_read_ctrlToMEM_ID_w;
				mem_write_ctrlToMEM_EX_w 	<= mem_write_ctrlToMEM_ID_w;
				reg_dst_ctrlToWB_EX_w 		<= reg_dst_ctrlToWB_ID_w;
				MemtoReg_ctrlToWB_EX_w 	<= MemtoReg_ctrlToWB_ID_w;
				reg_write_ctrlToWB_EX_w 		<= reg_write_ctrlToWB_ID_w;
			end if;
		end if;
	end process;
	
	-- Barrier EX/MEM
	process (MCLK_w, rst_i_t)
	begin
		if (rst_i_t = '1') then
			pc_MEM_w					<= (others => '0');
			instruction_MEM_w 			<= (others => '0');
			pc_plus4_MEM_w 			<= (others => '0');
			alu_result_MEM_w 			<= (others => '0');
			mem_write_data_MEM_w 		<= (others => '0');
			reg_Rd_addr_MEM_w 			<= (others => '0');
			
			-- control signals
			mem_read_ctrlToMEM_MEM_w 	<= '0';
			mem_write_ctrlToMEM_MEM_w 	<= '0';
			reg_dst_ctrlToWB_MEM_w 			<= (others => '0');
			MemtoReg_ctrlToWB_MEM_w 		<= '0';
			reg_write_ctrlToWB_MEM_w 		<= '0';
			
		elsif rising_edge(MCLK_w) then
			pc_MEM_w 						<= pc_EX_w;
			pc_plus4_MEM_w 				<= pc_plus4_EX_w;
			instruction_MEM_w 				<= instruction_EX_w;
			alu_result_MEM_w 				<= alu_result_EX_w;
			mem_write_data_MEM_w 			<= mem_write_data_EX_w;
			reg_Rd_addr_MEM_w 				<= reg_Rd_addr_EX_postMUX_w;
			
			-- control signals
			mem_read_ctrlToMEM_MEM_w 	<= mem_read_ctrlToMEM_EX_w;
			mem_write_ctrlToMEM_MEM_w 	<= mem_write_ctrlToMEM_EX_w;
			reg_dst_ctrlToWB_MEM_w 			<= reg_dst_ctrlToWB_EX_w;
			MemtoReg_ctrlToWB_MEM_w 		<= MemtoReg_ctrlToWB_EX_w;
			reg_write_ctrlToWB_MEM_w 		<= reg_write_ctrlToWB_EX_w;
		end if;
	end process;
	
	-- Barrier MEM/WB
	process (MCLK_w, rst_i_t)
	begin
		if (rst_i_t = '1') then
			pc_WB_w 					<= (others => '0');
			instruction_WB_w 			<= (others => '0');
			pc_plus4_WB_w 				<= (others => '0');
			dtcm_data_rd_WB_w 			<= (others => '0');
			alu_result_WB_w 				<= (others => '0');
			reg_Rd_addr_WB_w 			<= (others => '0');
			-- control signals
			reg_dst_ctrlToWB_WB_w 		<= (others => '0');
			MemtoReg_ctrlToWB_WB_w 	<= '0';
			reg_write_ctrlToWB_WB_w 		<= '0';
			
		elsif rising_edge(MCLK_w) then
			pc_WB_w 					<= pc_MEM_w;
			instruction_WB_w 			<= instruction_MEM_w;
			pc_plus4_WB_w 				<= pc_plus4_MEM_w;
			dtcm_data_rd_WB_w 			<= dtcm_data_rd_MEM_w;
			alu_result_WB_w 				<= alu_result_MEM_w;
			reg_Rd_addr_WB_w 			<= reg_Rd_addr_MEM_w;

			-- control signals
			reg_dst_ctrlToWB_WB_w 		<= reg_dst_ctrlToWB_MEM_w;
			MemtoReg_ctrlToWB_WB_w 	<= MemtoReg_ctrlToWB_MEM_w;
			reg_write_ctrlToWB_WB_w 		<= reg_write_ctrlToWB_MEM_w;
		end if;
	end process;
	
	
	-- connect Forwarding Unit
	FU : ForwardingUnit
	PORT MAP(
		IF_ID_reg_Rs_i 			=> instruction_ID_w(25 DOWNTO 21),
		IF_ID_reg_Rt_i 			=> instruction_ID_w(20 DOWNTO 16),
		ID_EX_reg_Rs_i 			=> reg_Rs_addr_EX_w,
		ID_EX_reg_Rt_i 			=> reg_Rt_addr_EX_w,
		EX_MEM_reg_Rd_i 		=> reg_Rd_addr_MEM_w,
		MEM_WB_reg_Rd_i 		=> reg_Rd_addr_WB_w,
		EX_MEM_ctrl_RegWrite_i 	=> reg_write_ctrlToWB_MEM_w,
		MEM_WB_ctrl_RegWrite_i 	=> reg_write_ctrlToWB_WB_w,
		forward_AE_o 			=> forward_AE_w,
		forward_BE_o 			=> forward_BE_w,
		forward_AD_o 			=> forward_AD_w,
		forward_BD_o 			=> forward_BD_w
	);
	
	-- connect Hazard Detection unit
	HDU : HazardDetectionUnit
	PORT MAP(
		clk_i 						=> MCLK_w,
		rst_i 						=> rst_i_t,
		ID_EX_MemRead_i 			=> mem_read_ctrlToMEM_EX_w,
		ID_EX_reg_Rt_i 				=> reg_Rt_addr_EX_w,
		IF_ID_reg_Rs_i 				=> instruction_ID_w(25 DOWNTO 21),
		IF_ID_reg_Rt_i 				=> instruction_ID_w(20 DOWNTO 16),
		
		EX_MEM_ctrl_MemRead_i 		=> mem_read_ctrlToMEM_MEM_w,
		EX_MEM_reg_Rd_i 			=> reg_Rd_addr_MEM_w,
		ID_EX_RegWrite_i 			=> reg_write_ctrlToWB_EX_w,
		ID_EX_reg_Rd_i 				=> reg_Rd_addr_EX_postMUX_w,
		ID_EX_ctrl_MemRead_i 		=> mem_read_ctrlToMEM_EX_w,
		branch_ctrl_i 				=> branch_w,
		jump_ctrl_i 					=> jump_w,
		take_branch_i 				=> branch_cond_hold_from_ID_w,
		
		PCWriteDisable_o 			=> PCWriteDisable_w,
		IF_ID_BarrierWriteDisable_o 	=> IF_ID_BarrierWriteDisable_w,
		stall_o 						=> stall_w,
		flush_o 						=> flush_w,
		stall_cnt_o 					=> stall_cnt_w,
		flush_cnt_o 					=> flush_cnt_w
	);
	
	-- connect the 5 main MIPS components
	IFE : Ifetch
	generic map(
		WORD_GRANULARITY	 	=> 	WORD_GRANULARITY,
		DATA_BUS_WIDTH		=> 	DATA_BUS_WIDTH, 
		PC_WIDTH				=>	PC_WIDTH,
		ITCM_ADDR_WIDTH		=>	ITCM_ADDR_WIDTH,
		WORDS_NUM			=>	DATA_WORDS_NUM,
		INST_CNT_WIDTH			=>	INST_CNT_WIDTH
	)
	PORT MAP (	
		clk_i 					=> MCLK_w,
		rst_i 					=> rst_i_t,
		Jump_ctrl_i 				=> jump_w,
		branch_module_addr_i 	=> branch_module_res_w,
		branch_cond_i 			=> branch_cond_hold_from_ID_w,
		jr_addr_i 				=> read_data1_ID_w,
		PCWriteDisable_i 		=> PCWriteDisable_w,
		jmp_full_addr_shifted2_i 	=> jmp_addr_from_ID_w,
		pc_o 					=> pc_IF_w,
		pc_plus4_o	 			=> pc_plus4_IF_w,
		instruction_o 			=> instruction_IF_w,
		inst_cnt_o				=> inst_cnt_w
	);

	ID : Idecode
   	generic map(
		DATA_BUS_WIDTH	=>  DATA_BUS_WIDTH
	)
	PORT MAP (	
		clk_i 				=> MCLK_w,
		rst_i 				=> rst_i_t,
		instruction_i 			=> instruction_ID_w,
		dtcm_data_rd_i 		=> dtcm_data_rd_WB_w,
		alu_result_i 			=> alu_result_WB_w,
		RegWrite_ctrl_i 		=> reg_write_ctrlToWB_WB_w,
		MemtoReg_ctrl_WB_i 	=> MemtoReg_ctrlToWB_WB_w,
		RegDst_ctrl_WB_i 	=> reg_dst_ctrlToWB_WB_w,
		pc_plus_4_ID_i 		=> pc_plus4_ID_w,
		Branch_ctrl_EX_i 		=> branch_w,
		
		forwarded_ALU_res_i 	=> alu_result_MEM_w,
		forward_AD_i			=> forward_AD_w,
		forward_BD_i			=> forward_BD_w,
		pc_plus4_WB_i 		=> pc_plus4_WB_w,
		write_reg_addr_i 		=> reg_Rd_addr_WB_w,
		
		read_data1_o 		=> read_data1_ID_w,
		read_data2_o 		=> read_data2_ID_w,
		sign_extend_o 		=> sign_extend_ID_w,
		write_reg_data_o 		=> write_reg_data_fromWB_w,
		branch_module_res_o => branch_module_res_w,
		branch_cond_hold_o 	=> branch_cond_hold_from_ID_w,
		address_shifted2_o 	=> jmp_addr_from_ID_w
	);

	CTL : control
	generic map(
		FUNCT_WIDTH 		=>	FUNCT_WIDTH
	)
	PORT MAP (
		opcode_i 			=> instruction_ID_w(DATA_BUS_WIDTH-1 DOWNTO 26),
		funct_i 				=> instruction_ID_w(5 DOWNTO 0),
		stall_i 				=> stall_w,
		RegDst_ctrl_o 		=> reg_dst_ctrlToWB_ID_w,
		Jump_ctrl_o			=> jump_w,
		ALUSrc_ctrl_o 		=> alu_src_ctrlToEX_ID_w,
		MemtoReg_ctrl_o 	=> MemtoReg_ctrlToWB_ID_w,
		RegWrite_ctrl_o 		=> reg_write_ctrlToWB_ID_w,
		MemRead_ctrl_o 		=> mem_read_ctrlToMEM_ID_w,
		MemWrite_ctrl_o 	=> mem_write_ctrlToMEM_ID_w,
		Branch_ctrl_o 		=> branch_w,
		ALUOp_ctrl_o 		=> alu_op_ctrlToEx_ID_w
	);

	EXE : Execute
   	generic map(
		DATA_BUS_WIDTH 	=> 	DATA_BUS_WIDTH,
		FUNCT_WIDTH 		=>	FUNCT_WIDTH,
		PC_WIDTH 			=>	PC_WIDTH
	)
	PORT MAP (	
		pc_plus4_i					=> pc_plus4_EX_w,
		read_data1_i 					=> read_data1_EX_w,
        read_data2_i 					=> read_data2_EX_w,
		sign_extend_i 				=> sign_extend_EX_w,
        funct_i						=> instruction_EX_w(5 DOWNTO 0),
		shamt_i 						=> instruction_EX_w(10 DOWNTO 6),
		ALUOp_ctrl_i 				=> alu_op_ctrlToEx_EX_w,
		ALUSrc_ctrl_i 				=> alu_src_ctrlToEX_EX_w,
		
		forwarded_ALU_res_i 			=> alu_result_MEM_w,
		forwarded_write_reg_data_i 	=> write_reg_data_fromWB_w,
		forward_AE_i					=> forward_AE_w,
		forward_BE_i					=> forward_BE_w,
		reg_Rt_i 					=> reg_Rt_addr_EX_w,
		reg_Rd_preMUX_i 			=> reg_Rd_addr_EX_preMUX_w,
		RegDst_ctrl_EX_i 				=> reg_dst_ctrlToWB_EX_w,
		reg_Rd_postMUX_o 			=> reg_Rd_addr_EX_postMUX_w,
		
        alu_res_o					=> alu_result_EX_w,
		mem_read_data_o 			=> mem_write_data_EX_w
	);

	G1:
	if (WORD_GRANULARITY = True) generate -- i.e. each WORD has a unique address
		DMEM_addr_input_w <= alu_result_MEM_w((DTCM_ADDR_WIDTH+2)-1 DOWNTO 2); -- increment memory address by 4
	elsif (WORD_GRANULARITY = False) generate -- i.e. each BYTE has a unique address
		DMEM_addr_input_w <= alu_result_MEM_w(DTCM_ADDR_WIDTH-1 DOWNTO 2) & "00";
	end generate;
	
	MEM : dmemory
	generic map(
		DATA_BUS_WIDTH	=> 	DATA_BUS_WIDTH,
		DTCM_ADDR_WIDTH	=> 	DTCM_ADDR_WIDTH,
		WORDS_NUM		=>	DATA_WORDS_NUM
	)
	PORT MAP (	
		clk_i 				=> MCLK_w,
		rst_i 				=> rst_i_t,
		dtcm_addr_i 			=> DMEM_addr_input_w,
		dtcm_data_wr_i 		=> mem_write_data_MEM_w,
		MemRead_ctrl_i 		=> mem_read_ctrlToMEM_MEM_w,
		MemWrite_ctrl_i 		=> mem_write_ctrlToMEM_MEM_w,
		dtcm_data_rd_o 		=> dtcm_data_rd_MEM_w
	);
---------------------------------------------------------------------------------------
--									IPC - MCLK counter register
---------------------------------------------------------------------------------------
process (MCLK_w , rst_i_t)
begin
	if rst_i_t = '1' then
		mclk_cnt_q <= (others => '0');
	elsif rising_edge(MCLK_w) then
		mclk_cnt_q <= mclk_cnt_q + '1';
	end if;
end process;

mclk_cnt_o 	<= mclk_cnt_q;
inst_cnt_o 	<= inst_cnt_w;
---------------------------------------------------------------------------------------
END structure;

