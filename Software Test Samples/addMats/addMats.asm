.data
	mat1:  	.word 1,2,3,4, 5,6,7,8, 9,10,11,12, 13,14,15,16
	mat2:	.word 13,14,15,16, 9,10,11,12, 5,6,7,8, 1,2,3,4
	resMat: .space 64 # 16 integers = 64 bytes
	N:	.word 4
.text
main:
	la $a0, mat1
	la $a1, mat2
	la $a2, resMat
	lw $a3, N
	jal addMats

	j finish
addMats:
	addi 	$s1, $0, 0	# initial offset
	addi 	$t2, $0, 4
	mul 	$s3, $a3, $a3
	mul 	$s3, $s3, $t2	# num of elements = 4*M*M

additionLoop:
	beq	$s1, $s3, done	# while element pointer != num of elements
	add	$t2, $a0, $s1
	add	$t3, $a1, $s1
	add	$t4, $a2, $s1
	lw	$t2, 0($t2)
	lw	$t3, 0($t3)
	add	$t5, $t3, $t2
	sw	$t5, 0($t4)

	addi	$s1, $s1, 4	# next value
	j	additionLoop

done:	jr	$ra

finish: beq $0, $0, finish
