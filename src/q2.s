################################################################################
#Program Name		: Quiz2 EPL221
#Programmer		: Nicolas Constantinou	ID:1135533
#Date Last Modif.	: 10 Oct 2024
################################################################################
	.data

	table:	.word	0x10000000
	size:	.word	100
################################################################################
	.text
	.globl main

main:
	addi $s0, $0, 100	# i = 100			0x20100064
		
	addi $s1, $0, 0x10000000	# load table base on $s1	0x3C011001
	addi $t0, $0, 0		# set finishing condition to 0	0x20080000
	addi $t1, $0, 100	# decreamenting temporary	0x20090064

loop:	beq $s0, $t0, exit	#	0x00400010		0x12080004

	sub $t2, $t1, $s0	# t2->100-i			0x01305022
	add $t3, $t2, $t2	# t3->(100-i)+(100-i)		0x014A5820

	add $t2, $t2, $t2	#				0x014A5020
	add $t2, $t2, $t2	# make $t2 an index		0x014A5020
	add $t2, $t2, $s1	# t2->memory[A[index]]		0x01515020


	sw $t3, 0($t2)		# A[i] = i + i			0xAD4B0000
	addi $s0, $s0, -1	#decreament i by  1		0x2210FFFF
	
	beq $0, $0, loop	#				0x1000FFF8
	
exit:   addi $v0, $0, 10	#0x00400034			0x2002000A	
	syscall			#				0x0000000C
################################################################################