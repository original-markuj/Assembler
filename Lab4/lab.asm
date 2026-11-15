.data
	a dd 15
	b dd 4
	c dd 3
.data?
	t dd ?
.code
main PROC
	xor eax,eax
	xor ebx,ebx
	mov eax,c
	sub eax,33
	mov t,eax
	mov eax,b
	mov edx,0
	mov ebx,4
	idiv ebx
	add eax,t
	mov t,eax
	mov eax,a
	mov ebx,c
	imul ebx
	mov ebx,b
	idiv ebx
	sub eax,1
	mov ebx,eax
	mov eax,t
	cdq
	mov ebx,ebx
	idiv ebx
ret
main ENDP
END