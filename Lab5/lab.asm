.data
a dd 4
b dd 5
.code
main PROC
	mov eax,a
	cmp eax,b
	jg first_func
	je second_func
	jl third_func
	jmp ending
first_func:
	mov eax,b
	mov ebx,a
	cdq
	idiv ebx
	sub eax,5
	jmp ending
second_func:
	mov eax,22
	jmp ending
third_func:
	mov eax,a
	sub eax,9
	mov ebx,b
	cdq
	idiv ebx
ending:
	ret
main ENDP
END