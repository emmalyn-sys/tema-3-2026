section .note.GNU-stack

section .text

global new_vector
global set_element
global get_element
global push_element
global pop_element
global print_vector
global free_vector

;	struct vector {
;		int *arr;
;		int len;
;		int cap;
;	}

new_vector:
	push rbp
	mov rbp, rsp
	xor rax, rax
	; TODO - write the new_vector function
	leave
	ret

set_element:
	push rbp
	mov rbp, rsp
	xor rax, rax
	; TODO - write the set_element function
	leave
	ret

get_element:
	push rbp
	mov rbp, rsp
	xor rax, rax
	; TODO - write the get_element function
	leave
	ret

push_element:
	push rbp
	mov rbp, rsp
	xor rax, rax
	; TODO - write the push_element function
	leave
	ret

pop_element:
	push rbp
	mov rbp, rsp
	xor rax, rax
	; TODO - write the pop_element function
	leave
	ret

print_vector:
	push rbp
	mov rbp, rsp
	xor rax, rax
	; TODO - write the print_vector function
	leave
	ret

free_vector:
	push rbp
	mov rbp, rsp
	xor rax, rax
	; TODO - write the free_vector function
	leave
	ret
