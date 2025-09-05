LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
use ieee.std_logic_unsigned.all;
USE work.cond_compilation_package.all;
USE work.aux_package.all;

ENTITY MIPS_mc_tb IS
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
END MIPS_mc_tb ;


ARCHITECTURE struct OF MIPS_mc_tb IS
   SIGNAL rst_tb_i 				: STD_LOGIC;
   SIGNAL BPADDR_tb_i 			: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
   SIGNAL clk_tb_i           	: STD_LOGIC;
   
   SIGNAL IFpc_tb_o  			: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
   SIGNAL IDpc_tb_o      		: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
   SIGNAL EXpc_tb_o 			: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
   SIGNAL MEMpc_tb_o 			: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
   SIGNAL WBpc_tb_o 			: STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
   SIGNAL IFinstruction_tb_o 		: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
   SIGNAL IDinstruction_tb_o 		: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
   SIGNAL EXinstruction_tb_o 	: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
   SIGNAL MEMinstruction_tb_o 	: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0 );
   SIGNAL WBinstruction_tb_o  	: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0 );
   SIGNAL signal_tap_trigger_tb_o : STD_LOGIC;
   SIGNAL flush_cnt_tb_o 		: STD_LOGIC_VECTOR(FLUSH_CNT_WIDTH-1 DOWNTO 0);
   SIGNAL stall_cnt_tb_o 			: STD_LOGIC_VECTOR(STALL_CNT_WIDTH-1 DOWNTO 0);
   SIGNAL mclk_cnt_tb_o			: STD_LOGIC_VECTOR(CLK_CNT_WIDTH-1 DOWNTO 0);
   SIGNAL inst_cnt_tb_o 			: STD_LOGIC_VECTOR(INST_CNT_WIDTH-1 DOWNTO 0);
   
BEGIN
	CORE : MIPS
	generic map(
		WORD_GRANULARITY 	=> WORD_GRANULARITY,
	    MODELSIM 				=> MODELSIM,
		DATA_BUS_WIDTH		=> DATA_BUS_WIDTH,
		ITCM_ADDR_WIDTH		=> ITCM_ADDR_WIDTH,
		DTCM_ADDR_WIDTH		=> DTCM_ADDR_WIDTH,
		PC_WIDTH				=> PC_WIDTH,
		FUNCT_WIDTH			=> FUNCT_WIDTH,
		DATA_WORDS_NUM		=> DATA_WORDS_NUM,
		CLK_CNT_WIDTH			=> CLK_CNT_WIDTH,
		INST_CNT_WIDTH			=> INST_CNT_WIDTH,
		STALL_CNT_WIDTH 		=> STALL_CNT_WIDTH,
		FLUSH_CNT_WIDTH 		=> FLUSH_CNT_WIDTH
	)
	PORT MAP (
		rst_i	          		=> rst_tb_i,
		BPADDR_i 			=> BPADDR_tb_i,
		clk_i           		=> clk_tb_i,
		IFpc_o          		=> IFpc_tb_o,
		IDpc_o  			=> IDpc_tb_o,
		EXpc_o 				=> EXpc_tb_o,
		MEMpc_o 			=> MEMpc_tb_o,
		WBpc_o  			=> WBpc_tb_o,
		IFinstruction_o 		=> IFinstruction_tb_o,
		IDinstruction_o 		=> IDinstruction_tb_o,
		EXinstruction_o 		=> EXinstruction_tb_o,
		MEMinstruction_o 	=> MEMinstruction_tb_o,
		WBinstruction_o    	=> WBinstruction_tb_o,
		signal_tap_trigger_o	=> signal_tap_trigger_tb_o,
		flush_cnt_o 			=> flush_cnt_tb_o,
		stall_cnt_o 			=> stall_cnt_tb_o,
		mclk_cnt_o		   	=> mclk_cnt_tb_o,
		inst_cnt_o			=> inst_cnt_tb_o
	);	
--------------------------------------------------------------------
	gen_clk :
	process
        begin
			clk_tb_i <= '1';
			wait for 50 ns;
			clk_tb_i <= not clk_tb_i;
			wait for 50 ns;
    end process;
	
	gen_rst :
	process
        begin
			rst_tb_i <= '0', '1' after 80 ns; -- is reversed because the reset button on the FPGA board (KEY 0) is pull down
		wait;
    end process;
--------------------------------------------------------------------	
END struct;
