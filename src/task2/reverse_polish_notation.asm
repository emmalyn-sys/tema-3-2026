section .note.GNU-stack

section .text

global reverse_polish_notation

reverse_polish_notation:
	push rbp
	mov rbp, rsp
	xor rax, rax
	; TODO - write the reverse_polish_notation function
	leave
	ret
