################################################################################
#Program Name		: HW2 EPL221
#Programmer		: Nicolas Constantinou	ID:1135533
#Date Last Modif.	: 12 Oct 2024
################################################################################
	.data 0x10000000

table:		.word	11, 22, 33, 44, 55, 66, 77, 88, 99, 110
size:		.word	10				# 0x10000028
newLine:	.asciiz	"\n"				# 0x1000002C
space:		.asciiz " "				# 0x1000002E
string: 	.asciiz "The Sum of the Table is "	# 0x10000030
	
################################################################################
	.text
	.globl main
main:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	
	addi $a0, $0, 0x10000000	# $a0->A base
	addi $a1, $0, 10		# $a1->size
	jal printTable			# print the table on console

	addi $a0, $0, 0x10000000	# $a0->A base
	addi $a1, $0, 10		# $a1->size
	jal rSum
	add $a0, $v0, $0		# $a0->rSum
	addi $v0, $0, 1			# set up to print integers
	syscall				# print rSum on console

	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra				# return to caller

################################################################################

rSum:
	addi $t0, $0, 1		# $t0 = 1
	beq $a1, $t0, exitrSum	# if(n == 1),return
	
	addi $sp, $sp, -8	# make space on stack
	sw $ra, 4($sp)		# store return address on stack
	addi $a1, $a1, -1	# make arg1 to n-1
	sw $a1, 0($sp)		# store n-1 on stack

	jal rSum		# recursive call of rSum
	
	lw $a1, 0($sp)		# load n-1 from stack
	add $a1, $a1, $a1	# make n-1 a pointer
	add $a1, $a1, $a1
	add $t1, $a0, $a1	# $t1->Memory[A+((n-1)*4)]
	lw $t2, 0($t1)		# $t1 = A[n-1]
	add $v0, $v0, $t2	# add rSum(A, n-1) + A[n-1]

	lw $ra, 4($sp)		# load return address from stack
	addi $sp, $sp, 8	# free space on stack
	jr $ra			# return to caller

exitrSum:
	lw $v0, 0($a0)		# load A[0] on return register
	jr $ra			# return to caller

################################################################################

printTable:
	addi $t0, $t0, 0	# set i to 0
	addi $sp, $sp, -8	# make space on stack
	sw $ra, 4($sp)		# store return address on stack

loop:	beq $t0, $a1, exitPrint	# if(i == n),return

	sw $a0, 0($sp)		# store a0 on stack to use for syscall
	add $t1, $t0, $t0	# make i a pointer
	add $t1, $t1, $t1
	add $t1, $t1, $a0	# $t1->Memory[A+(i*4)]
	
	addi $v0, $0, 1		# set up syscall to print integers 
	lw $a0, 0($t1)		# load A[i] on $a0
	syscall			# print A[i] on console

	addi $v0, $0, 4		# set up syscall to print strings
	la $a0, space		# print space on console
	syscall
	
	lw $a0, 0($sp)		# retrieve A base from stack
	addi $t0, $t0, 1	# incremeant i by 1
	
	beq $0, $0, loop

exitPrint:
	la $a0, newLine		# print new line on console
	addi $v0, $0, 4
	syscall
	la $a0, string		# print "The Sum of the Table is " on console
	syscall

	lw $ra, 4($sp)		# load return address from stack
	addi $sp, $sp, 8	# free stack
	jr $ra			# return to caller
	
################################################################################
	
