.data 
	var1: .word 170
	var2: .word 240
	var3: .word 150

.text
	# test double stall and flush
	lw $t1, var1
	lw $t2, var2
	bne $t1, $t2, JMP1
	add $t3, $t2, $t1
JMP1:	bne $0, $0, JMP1
	bne $0, $0, JMP1
	bne $0, $0, JMP1
	bne $0, $0, JMP1
	bne $0, $0, JMP1
	
	lw $t1, var3
	lw $t2, var3
	beq $t1, $t2, JMP2
	add $t3, $t2, $t1
JMP2:	bne $0, $0, JMP2
	bne $0, $0, JMP2
	bne $0, $0, JMP2
	bne $0, $0, JMP2
	bne $0, $0, JMP2
finish:	beq $0, $0, finish
	
	#t3 should have value '0' at the end and 2 stalls on each beq
