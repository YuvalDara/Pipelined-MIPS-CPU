onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group TB -radix hexadecimal /mips_mc_tb/rst_tb_i
add wave -noupdate -expand -group TB -radix hexadecimal /mips_mc_tb/BPADDR_tb_i
add wave -noupdate -expand -group TB -radix hexadecimal /mips_mc_tb/clk_tb_i
add wave -noupdate -expand -group TB -radix hexadecimal /mips_mc_tb/IFpc_tb_o
add wave -noupdate -expand -group TB -radix hexadecimal /mips_mc_tb/IDpc_tb_o
add wave -noupdate -expand -group TB -radix hexadecimal /mips_mc_tb/EXpc_tb_o
add wave -noupdate -expand -group TB -radix hexadecimal /mips_mc_tb/MEMpc_tb_o
add wave -noupdate -expand -group TB -radix hexadecimal /mips_mc_tb/WBpc_tb_o
add wave -noupdate -expand -group TB -radix hexadecimal /mips_mc_tb/IFinstruction_tb_o
add wave -noupdate -expand -group TB -radix hexadecimal /mips_mc_tb/IDinstruction_tb_o
add wave -noupdate -expand -group TB -radix hexadecimal /mips_mc_tb/EXinstruction_tb_o
add wave -noupdate -expand -group TB -radix hexadecimal /mips_mc_tb/MEMinstruction_tb_o
add wave -noupdate -expand -group TB -radix hexadecimal /mips_mc_tb/WBinstruction_tb_o
add wave -noupdate -expand -group TB -radix hexadecimal /mips_mc_tb/signal_tap_trigger_tb_o
add wave -noupdate -expand -group TB -radix hexadecimal /mips_mc_tb/flush_cnt_tb_o
add wave -noupdate -expand -group TB -radix hexadecimal /mips_mc_tb/stall_cnt_tb_o
add wave -noupdate -expand -group TB -radix hexadecimal /mips_mc_tb/mclk_cnt_tb_o
add wave -noupdate -expand -group TB -radix hexadecimal /mips_mc_tb/inst_cnt_tb_o
add wave -noupdate -color {Medium Slate Blue} -itemcolor {Medium Slate Blue} -radix hexadecimal -childformat {{/mips_mc_tb/CORE/ID/RF_q(0) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(1) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(2) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(3) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(4) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(5) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(6) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(7) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(8) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(9) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(10) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(11) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(12) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(13) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(14) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(15) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(16) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(17) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(18) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(19) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(20) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(21) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(22) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(23) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(24) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(25) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(26) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(27) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(28) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(29) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(30) -radix hexadecimal} {/mips_mc_tb/CORE/ID/RF_q(31) -radix hexadecimal}} -subitemconfig {/mips_mc_tb/CORE/ID/RF_q(0) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(1) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(2) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(3) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(4) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(5) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(6) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(7) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(8) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(9) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(10) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(11) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(12) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(13) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(14) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(15) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(16) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(17) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(18) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(19) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(20) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(21) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(22) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(23) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(24) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(25) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(26) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(27) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(28) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(29) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(30) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal} /mips_mc_tb/CORE/ID/RF_q(31) {-color {Medium Slate Blue} -height 15 -itemcolor {Medium Slate Blue} -radix hexadecimal}} /mips_mc_tb/CORE/ID/RF_q
add wave -noupdate -color Yellow -itemcolor Yellow -radix hexadecimal /mips_mc_tb/CORE/EXE/a_input_w
add wave -noupdate -color Yellow -itemcolor Yellow -radix hexadecimal /mips_mc_tb/CORE/EXE/b_input_w
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/rst_i
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/BPADDR_i
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/clk_i
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/IFpc_o
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/IDpc_o
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/EXpc_o
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/MEMpc_o
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/WBpc_o
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/IFinstruction_o
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/IDinstruction_o
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/EXinstruction_o
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/MEMinstruction_o
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/WBinstruction_o
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/signal_tap_trigger_o
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/flush_cnt_o
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/stall_cnt_o
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/mclk_cnt_o
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/inst_cnt_o
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/rst_i_t
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/MCLK_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/mclk_cnt_q
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/inst_cnt_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/pc_IF_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/pc_ID_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/pc_EX_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/pc_MEM_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/pc_WB_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/pc_plus4_IF_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/pc_plus4_ID_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/pc_plus4_EX_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/pc_plus4_MEM_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/pc_plus4_WB_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/instruction_IF_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/instruction_ID_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/instruction_EX_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/instruction_MEM_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/instruction_WB_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/dtcm_data_rd_MEM_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/dtcm_data_rd_WB_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/read_data1_ID_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/read_data1_EX_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/read_data2_ID_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/read_data2_EX_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/sign_extend_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/sign_extend_ID_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/sign_extend_EX_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/zero_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/reg_Rs_addr_EX_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/reg_Rt_addr_EX_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/reg_Rd_addr_EX_preMUX_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/branch_module_res_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/branch_cond_hold_from_ID_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/jmp_addr_from_ID_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/alu_result_EX_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/alu_result_MEM_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/DMEM_addr_input_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/alu_result_WB_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/reg_Rd_addr_EX_postMUX_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/reg_Rd_addr_MEM_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/reg_Rd_addr_WB_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/mem_write_data_EX_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/mem_write_data_MEM_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/branch_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/jump_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/alu_src_ctrlToEX_ID_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/alu_src_ctrlToEX_EX_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/alu_op_ctrlToEx_ID_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/alu_op_ctrlToEx_EX_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/mem_read_ctrlToMEM_ID_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/mem_read_ctrlToMEM_EX_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/mem_read_ctrlToMEM_MEM_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/mem_write_ctrlToMEM_ID_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/mem_write_ctrlToMEM_EX_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/mem_write_ctrlToMEM_MEM_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/reg_dst_ctrlToWB_ID_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/reg_dst_ctrlToWB_EX_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/reg_dst_ctrlToWB_MEM_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/reg_dst_ctrlToWB_WB_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/MemtoReg_ctrlToWB_ID_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/MemtoReg_ctrlToWB_EX_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/MemtoReg_ctrlToWB_MEM_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/MemtoReg_ctrlToWB_WB_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/reg_write_ctrlToWB_ID_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/reg_write_ctrlToWB_EX_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/reg_write_ctrlToWB_MEM_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/reg_write_ctrlToWB_WB_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/forward_AE_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/forward_BE_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/forward_AD_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/forward_BD_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/write_reg_data_fromWB_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/IF_ID_BarrierWriteDisable_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/PCWriteDisable_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/stall_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/flush_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/stall_cnt_w
add wave -noupdate -group {MIPS CORE Top} -radix hexadecimal /mips_mc_tb/CORE/flush_cnt_w
add wave -noupdate -group {Forwarding Unit} -radix hexadecimal /mips_mc_tb/CORE/FU/IF_ID_reg_Rs_i
add wave -noupdate -group {Forwarding Unit} -radix hexadecimal /mips_mc_tb/CORE/FU/IF_ID_reg_Rt_i
add wave -noupdate -group {Forwarding Unit} -radix hexadecimal /mips_mc_tb/CORE/FU/ID_EX_reg_Rs_i
add wave -noupdate -group {Forwarding Unit} -radix hexadecimal /mips_mc_tb/CORE/FU/ID_EX_reg_Rt_i
add wave -noupdate -group {Forwarding Unit} -radix hexadecimal /mips_mc_tb/CORE/FU/EX_MEM_reg_Rd_i
add wave -noupdate -group {Forwarding Unit} -radix hexadecimal /mips_mc_tb/CORE/FU/MEM_WB_reg_Rd_i
add wave -noupdate -group {Forwarding Unit} -radix hexadecimal /mips_mc_tb/CORE/FU/EX_MEM_ctrl_RegWrite_i
add wave -noupdate -group {Forwarding Unit} -radix hexadecimal /mips_mc_tb/CORE/FU/MEM_WB_ctrl_RegWrite_i
add wave -noupdate -group {Forwarding Unit} -radix hexadecimal /mips_mc_tb/CORE/FU/forward_AE_o
add wave -noupdate -group {Forwarding Unit} -radix hexadecimal /mips_mc_tb/CORE/FU/forward_BE_o
add wave -noupdate -group {Forwarding Unit} -radix hexadecimal /mips_mc_tb/CORE/FU/forward_AD_o
add wave -noupdate -group {Forwarding Unit} -radix hexadecimal /mips_mc_tb/CORE/FU/forward_BD_o
add wave -noupdate -group {Forwarding Unit} -group Wires -radix hexadecimal /mips_mc_tb/CORE/FU/EX_MEM_Rs_forward_w
add wave -noupdate -group {Forwarding Unit} -group Wires -radix hexadecimal /mips_mc_tb/CORE/FU/MEM_WB_Rs_forward_w
add wave -noupdate -group {Forwarding Unit} -group Wires -radix hexadecimal /mips_mc_tb/CORE/FU/EX_MEM_Rt_forward_w
add wave -noupdate -group {Forwarding Unit} -group Wires -radix hexadecimal /mips_mc_tb/CORE/FU/MEM_WB_Rt_forward_w
add wave -noupdate -group {Forwarding Unit} -group Wires -radix hexadecimal /mips_mc_tb/CORE/FU/forward_AE_w
add wave -noupdate -group {Forwarding Unit} -group Wires -radix hexadecimal /mips_mc_tb/CORE/FU/forward_BE_w
add wave -noupdate -group {Forwarding Unit} -group Wires -radix hexadecimal /mips_mc_tb/CORE/FU/forward_AD_w
add wave -noupdate -group {Forwarding Unit} -group Wires -radix hexadecimal /mips_mc_tb/CORE/FU/forward_BD_w
add wave -noupdate -group {Forwarding Unit} -group Wires -radix hexadecimal /mips_mc_tb/CORE/FU/ZERO_VEC
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/clk_i
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/rst_i
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/ID_EX_MemRead_i
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/ID_EX_reg_Rt_i
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/IF_ID_reg_Rs_i
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/IF_ID_reg_Rt_i
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/EX_MEM_ctrl_MemRead_i
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/EX_MEM_reg_Rd_i
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/ID_EX_RegWrite_i
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/ID_EX_reg_Rd_i
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/ID_EX_ctrl_MemRead_i
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/branch_ctrl_i
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/jump_ctrl_i
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/take_branch_i
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/PCWriteDisable_o
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/IF_ID_BarrierWriteDisable_o
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/stall_o
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/flush_o
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/stall_cnt_o
add wave -noupdate -group {Hazard Detection Unit} /mips_mc_tb/CORE/HDU/flush_cnt_o
add wave -noupdate -group {Hazard Detection Unit} -group Wires /mips_mc_tb/CORE/HDU/stall_w
add wave -noupdate -group {Hazard Detection Unit} -group Wires /mips_mc_tb/CORE/HDU/flush_w
add wave -noupdate -group {Hazard Detection Unit} -group Wires /mips_mc_tb/CORE/HDU/LoadUse_stall_w
add wave -noupdate -group {Hazard Detection Unit} -group Wires /mips_mc_tb/CORE/HDU/Br_single_stall_w
add wave -noupdate -group {Hazard Detection Unit} -group Wires /mips_mc_tb/CORE/HDU/Br_double_stall_w
add wave -noupdate -group {Hazard Detection Unit} -group Wires /mips_mc_tb/CORE/HDU/stall_cnt_q
add wave -noupdate -group {Hazard Detection Unit} -group Wires /mips_mc_tb/CORE/HDU/flush_cnt_q
add wave -noupdate -group {Hazard Detection Unit} -group Wires /mips_mc_tb/CORE/HDU/ZERO_VEC
add wave -noupdate -group IFETCH -radix hexadecimal /mips_mc_tb/CORE/IFE/clk_i
add wave -noupdate -group IFETCH -radix hexadecimal /mips_mc_tb/CORE/IFE/rst_i
add wave -noupdate -group IFETCH -radix hexadecimal /mips_mc_tb/CORE/IFE/Jump_ctrl_i
add wave -noupdate -group IFETCH -radix hexadecimal /mips_mc_tb/CORE/IFE/branch_module_addr_i
add wave -noupdate -group IFETCH -radix hexadecimal /mips_mc_tb/CORE/IFE/branch_cond_i
add wave -noupdate -group IFETCH -radix hexadecimal /mips_mc_tb/CORE/IFE/jr_addr_i
add wave -noupdate -group IFETCH -radix hexadecimal /mips_mc_tb/CORE/IFE/PCWriteDisable_i
add wave -noupdate -group IFETCH -radix hexadecimal /mips_mc_tb/CORE/IFE/pc_o
add wave -noupdate -group IFETCH -radix hexadecimal /mips_mc_tb/CORE/IFE/pc_plus4_o
add wave -noupdate -group IFETCH -radix hexadecimal /mips_mc_tb/CORE/IFE/instruction_o
add wave -noupdate -group IFETCH -radix hexadecimal -childformat {{/mips_mc_tb/CORE/IFE/inst_cnt_o(15) -radix hexadecimal} {/mips_mc_tb/CORE/IFE/inst_cnt_o(14) -radix hexadecimal} {/mips_mc_tb/CORE/IFE/inst_cnt_o(13) -radix hexadecimal} {/mips_mc_tb/CORE/IFE/inst_cnt_o(12) -radix hexadecimal} {/mips_mc_tb/CORE/IFE/inst_cnt_o(11) -radix hexadecimal} {/mips_mc_tb/CORE/IFE/inst_cnt_o(10) -radix hexadecimal} {/mips_mc_tb/CORE/IFE/inst_cnt_o(9) -radix hexadecimal} {/mips_mc_tb/CORE/IFE/inst_cnt_o(8) -radix hexadecimal} {/mips_mc_tb/CORE/IFE/inst_cnt_o(7) -radix hexadecimal} {/mips_mc_tb/CORE/IFE/inst_cnt_o(6) -radix hexadecimal} {/mips_mc_tb/CORE/IFE/inst_cnt_o(5) -radix hexadecimal} {/mips_mc_tb/CORE/IFE/inst_cnt_o(4) -radix hexadecimal} {/mips_mc_tb/CORE/IFE/inst_cnt_o(3) -radix hexadecimal} {/mips_mc_tb/CORE/IFE/inst_cnt_o(2) -radix hexadecimal} {/mips_mc_tb/CORE/IFE/inst_cnt_o(1) -radix hexadecimal} {/mips_mc_tb/CORE/IFE/inst_cnt_o(0) -radix hexadecimal}} -subitemconfig {/mips_mc_tb/CORE/IFE/inst_cnt_o(15) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/IFE/inst_cnt_o(14) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/IFE/inst_cnt_o(13) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/IFE/inst_cnt_o(12) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/IFE/inst_cnt_o(11) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/IFE/inst_cnt_o(10) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/IFE/inst_cnt_o(9) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/IFE/inst_cnt_o(8) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/IFE/inst_cnt_o(7) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/IFE/inst_cnt_o(6) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/IFE/inst_cnt_o(5) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/IFE/inst_cnt_o(4) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/IFE/inst_cnt_o(3) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/IFE/inst_cnt_o(2) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/IFE/inst_cnt_o(1) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/IFE/inst_cnt_o(0) {-height 15 -radix hexadecimal}} /mips_mc_tb/CORE/IFE/inst_cnt_o
add wave -noupdate -group IFETCH -group Wires /mips_mc_tb/CORE/IFE/pc_q
add wave -noupdate -group IFETCH -group Wires /mips_mc_tb/CORE/IFE/pc_plus4_r
add wave -noupdate -group IFETCH -group Wires /mips_mc_tb/CORE/IFE/itcm_addr_w
add wave -noupdate -group IFETCH -group Wires /mips_mc_tb/CORE/IFE/next_pc_w
add wave -noupdate -group IFETCH -group Wires /mips_mc_tb/CORE/IFE/rst_flag_q
add wave -noupdate -group IFETCH -group Wires /mips_mc_tb/CORE/IFE/inst_cnt_q
add wave -noupdate -group IFETCH -group Wires /mips_mc_tb/CORE/IFE/pc_prev_q
add wave -noupdate -group IFETCH -group Wires /mips_mc_tb/CORE/IFE/instruction_w
add wave -noupdate -group IFETCH -group Wires /mips_mc_tb/CORE/IFE/zeros_helper
add wave -noupdate -group IFETCH -group Wires -radix hexadecimal /mips_mc_tb/CORE/IFE/ITCM_CLK
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/clk_i
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/rst_i
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/instruction_i
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/dtcm_data_rd_i
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/alu_result_i
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/RegWrite_ctrl_i
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/MemtoReg_ctrl_WB_i
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/RegDst_ctrl_WB_i
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/pc_plus_4_ID_i
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/Branch_ctrl_EX_i
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/forwarded_ALU_res_i
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/forward_AD_i
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/forward_BD_i
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/pc_plus4_WB_i
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/write_reg_addr_i
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/read_data1_o
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/read_data2_o
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/sign_extend_o
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/write_reg_data_o
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/branch_module_res_o
add wave -noupdate -group IDECODE -radix hexadecimal /mips_mc_tb/CORE/ID/branch_cond_hold_o
add wave -noupdate -group IDECODE -group Wires -radix hexadecimal /mips_mc_tb/CORE/ID/RF_q
add wave -noupdate -group IDECODE -group Wires -radix hexadecimal /mips_mc_tb/CORE/ID/write_reg_data_w
add wave -noupdate -group IDECODE -group Wires -radix hexadecimal /mips_mc_tb/CORE/ID/rs_register_w
add wave -noupdate -group IDECODE -group Wires -radix hexadecimal /mips_mc_tb/CORE/ID/rt_register_w
add wave -noupdate -group IDECODE -group Wires -radix hexadecimal /mips_mc_tb/CORE/ID/rd_register_w
add wave -noupdate -group IDECODE -group Wires -radix hexadecimal /mips_mc_tb/CORE/ID/imm_value_w
add wave -noupdate -group IDECODE -group Wires -radix hexadecimal /mips_mc_tb/CORE/ID/branch_adder_res_mid_w
add wave -noupdate -group IDECODE -group Wires -radix hexadecimal /mips_mc_tb/CORE/ID/zero_w
add wave -noupdate -group IDECODE -group Wires -radix hexadecimal /mips_mc_tb/CORE/ID/read_data1_mid_w
add wave -noupdate -group IDECODE -group Wires -radix hexadecimal /mips_mc_tb/CORE/ID/read_data2_mid_w
add wave -noupdate -group IDECODE -group Wires -radix hexadecimal /mips_mc_tb/CORE/ID/comparatorA_in_w
add wave -noupdate -group IDECODE -group Wires -radix hexadecimal /mips_mc_tb/CORE/ID/comparatorB_in_w
add wave -noupdate -group IDECODE -group Wires -radix hexadecimal /mips_mc_tb/CORE/ID/zeros_helper
add wave -noupdate -group CONTROL -radix hexadecimal /mips_mc_tb/CORE/CTL/opcode_i
add wave -noupdate -group CONTROL -radix hexadecimal /mips_mc_tb/CORE/CTL/funct_i
add wave -noupdate -group CONTROL -radix hexadecimal /mips_mc_tb/CORE/CTL/stall_i
add wave -noupdate -group CONTROL -radix hexadecimal /mips_mc_tb/CORE/CTL/RegDst_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /mips_mc_tb/CORE/CTL/Jump_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /mips_mc_tb/CORE/CTL/ALUSrc_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /mips_mc_tb/CORE/CTL/MemtoReg_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /mips_mc_tb/CORE/CTL/RegWrite_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /mips_mc_tb/CORE/CTL/MemRead_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /mips_mc_tb/CORE/CTL/MemWrite_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /mips_mc_tb/CORE/CTL/Branch_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /mips_mc_tb/CORE/CTL/ALUOp_ctrl_o
add wave -noupdate -group CONTROL -group Wires -radix hexadecimal /mips_mc_tb/CORE/CTL/rtype_w
add wave -noupdate -group CONTROL -group Wires -radix hexadecimal /mips_mc_tb/CORE/CTL/lw_w
add wave -noupdate -group CONTROL -group Wires -radix hexadecimal /mips_mc_tb/CORE/CTL/sw_w
add wave -noupdate -group CONTROL -group Wires -radix hexadecimal /mips_mc_tb/CORE/CTL/beq_w
add wave -noupdate -group CONTROL -group Wires -radix hexadecimal /mips_mc_tb/CORE/CTL/itype_imm_w
add wave -noupdate -group CONTROL -group Wires -radix hexadecimal /mips_mc_tb/CORE/CTL/jal_w
add wave -noupdate -group CONTROL -group Wires -radix hexadecimal /mips_mc_tb/CORE/CTL/jr_w
add wave -noupdate -group CONTROL -group Wires -radix hexadecimal /mips_mc_tb/CORE/CTL/mul_w
add wave -noupdate -group EXECUTE -radix hexadecimal /mips_mc_tb/CORE/EXE/read_data1_i
add wave -noupdate -group EXECUTE -radix hexadecimal /mips_mc_tb/CORE/EXE/read_data2_i
add wave -noupdate -group EXECUTE -radix hexadecimal /mips_mc_tb/CORE/EXE/sign_extend_i
add wave -noupdate -group EXECUTE -radix hexadecimal /mips_mc_tb/CORE/EXE/funct_i
add wave -noupdate -group EXECUTE -radix hexadecimal /mips_mc_tb/CORE/EXE/shamt_i
add wave -noupdate -group EXECUTE -radix hexadecimal /mips_mc_tb/CORE/EXE/ALUOp_ctrl_i
add wave -noupdate -group EXECUTE -radix hexadecimal /mips_mc_tb/CORE/EXE/ALUSrc_ctrl_i
add wave -noupdate -group EXECUTE -radix hexadecimal /mips_mc_tb/CORE/EXE/pc_plus4_i
add wave -noupdate -group EXECUTE -radix hexadecimal /mips_mc_tb/CORE/EXE/forwarded_ALU_res_i
add wave -noupdate -group EXECUTE -radix hexadecimal /mips_mc_tb/CORE/EXE/forwarded_write_reg_data_i
add wave -noupdate -group EXECUTE -radix hexadecimal /mips_mc_tb/CORE/EXE/forward_AE_i
add wave -noupdate -group EXECUTE -radix hexadecimal /mips_mc_tb/CORE/EXE/forward_BE_i
add wave -noupdate -group EXECUTE -radix hexadecimal /mips_mc_tb/CORE/EXE/reg_Rt_i
add wave -noupdate -group EXECUTE -radix hexadecimal /mips_mc_tb/CORE/EXE/reg_Rd_preMUX_i
add wave -noupdate -group EXECUTE -radix hexadecimal /mips_mc_tb/CORE/EXE/RegDst_ctrl_EX_i
add wave -noupdate -group EXECUTE -radix hexadecimal /mips_mc_tb/CORE/EXE/reg_Rd_postMUX_o
add wave -noupdate -group EXECUTE -radix hexadecimal /mips_mc_tb/CORE/EXE/alu_res_o
add wave -noupdate -group EXECUTE -group Wires -radix hexadecimal -childformat {{/mips_mc_tb/CORE/EXE/a_input_w(31) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(30) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(29) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(28) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(27) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(26) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(25) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(24) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(23) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(22) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(21) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(20) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(19) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(18) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(17) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(16) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(15) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(14) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(13) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(12) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(11) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(10) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(9) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(8) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(7) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(6) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(5) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(4) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(3) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(2) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(1) -radix hexadecimal} {/mips_mc_tb/CORE/EXE/a_input_w(0) -radix hexadecimal}} -subitemconfig {/mips_mc_tb/CORE/EXE/a_input_w(31) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(30) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(29) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(28) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(27) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(26) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(25) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(24) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(23) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(22) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(21) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(20) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(19) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(18) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(17) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(16) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(15) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(14) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(13) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(12) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(11) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(10) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(9) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(8) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(7) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(6) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(5) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(4) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(3) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(2) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(1) {-height 15 -radix hexadecimal} /mips_mc_tb/CORE/EXE/a_input_w(0) {-height 15 -radix hexadecimal}} /mips_mc_tb/CORE/EXE/a_input_w
add wave -noupdate -group EXECUTE -group Wires -radix hexadecimal /mips_mc_tb/CORE/EXE/b_input_w
add wave -noupdate -group EXECUTE -group Wires -radix hexadecimal /mips_mc_tb/CORE/EXE/b_input_mid_w
add wave -noupdate -group EXECUTE -group Wires -radix hexadecimal /mips_mc_tb/CORE/EXE/alu_out_mux_w
add wave -noupdate -group EXECUTE -group Wires -radix hexadecimal /mips_mc_tb/CORE/EXE/shift_res_w
add wave -noupdate -group EXECUTE -group Wires -radix hexadecimal /mips_mc_tb/CORE/EXE/branch_addr_r
add wave -noupdate -group EXECUTE -group Wires -radix hexadecimal /mips_mc_tb/CORE/EXE/alu_ctl_w
add wave -noupdate -group EXECUTE -group Wires -radix hexadecimal /mips_mc_tb/CORE/EXE/shift_dir_w
add wave -noupdate -group EXECUTE -group Wires -radix hexadecimal /mips_mc_tb/CORE/EXE/shift_flag_w
add wave -noupdate -group DMEMORY -radix hexadecimal /mips_mc_tb/CORE/MEM/clk_i
add wave -noupdate -group DMEMORY -radix hexadecimal /mips_mc_tb/CORE/MEM/rst_i
add wave -noupdate -group DMEMORY -radix hexadecimal /mips_mc_tb/CORE/MEM/dtcm_addr_i
add wave -noupdate -group DMEMORY -radix hexadecimal /mips_mc_tb/CORE/MEM/dtcm_data_wr_i
add wave -noupdate -group DMEMORY -radix hexadecimal /mips_mc_tb/CORE/MEM/MemRead_ctrl_i
add wave -noupdate -group DMEMORY -radix hexadecimal /mips_mc_tb/CORE/MEM/MemWrite_ctrl_i
add wave -noupdate -group DMEMORY -radix hexadecimal /mips_mc_tb/CORE/MEM/dtcm_data_rd_o
add wave -noupdate -group DMEMORY -radix hexadecimal /mips_mc_tb/CORE/MEM/wrclk_w
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {67396 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 305
configure wave -valuecolwidth 94
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {1485555 ps}
