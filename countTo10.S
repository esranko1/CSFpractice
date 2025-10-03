/* countTo10.S */


.section .text
	.globl main
main:
	subq $8, %rsp
	movq $1, %r12           /* initialize counter */
.Ltop:
	movl $0, %eax
	cmpl $10, %r12
	jge .Ldone
	call printf
	incq %r12
.Ldone:
	movl $0, %eax
	call printf
	addq $8, %rsp 
