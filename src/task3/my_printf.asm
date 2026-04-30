section .note.GNU-stack

section .text

global my_printf

my_printf:
	enter 0,0
	xor rax, rax
	; TODO - write the my_printf function
	leave
	ret
