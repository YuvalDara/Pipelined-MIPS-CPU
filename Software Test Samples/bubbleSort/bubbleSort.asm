.data
input:   .word 9,4,7,2,6,1,8,3,5,0,14,11,13,10,12, 15
output:  .space 60         # 15 * 4 bytes
n:       .word 15

.text
.globl main
main:
    # Copy input to output
    la $t0, input
    la $t1, output
    li $t2, 15          # n
    li $t3, 0           # i

copy_loop:
    slt $t4, $t3, $t2   # if i < 15
    beq $t4, $zero, sort_loop

    sll $t5, $t3, 2     # offset = i * 4
    add $t6, $t0, $t5   # input addr
    lw  $t7, 0($t6)
    add $t6, $t1, $t5   # output addr
    sw  $t7, 0($t6)

    addi $t3, $t3, 1
    j copy_loop

# Bubble Sort
sort_loop:
    li $t8, 0           # outer i

outer:
    li $t9, 0           # inner j

inner:
    li $s0, 15
    sub $s1, $s0, 1     # 14
    sub $s2, $s1, $t8   # limit = 14 - i
    slt $s3, $t9, $s2
    beq $s3, $zero, next_i

    la $t0, output
    sll $s4, $t9, 2
    add $s5, $t0, $s4
    lw  $s6, 0($s5)
    lw  $s7, 4($s5)

    slt $t4, $s6, $s7   # if a < b
    bne $t4, $zero, skip_swap

    # swap
    sw $s7, 0($s5)
    sw $s6, 4($s5)

skip_swap:
    addi $t9, $t9, 1
    j inner

next_i:
    addi $t8, $t8, 1
    li $s0, 15
    slt $s1, $t8, $s0
    bne $s1, $zero, outer

done:
    nop
