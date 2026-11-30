.data
	numbers dword 24,12,2,6,84
	i dword 0
	a dword 23
	b dword 50
.code
main proc
	lea rbx, numbers
	mov i, 0
	mov eax,0
for_start:
	cmp i,6
	jnl for_end
	movzx rsi,i
	mov edx,{rbx+rsi*4}
	cmp edx,a
	jge if_2
	jmp inc_i
if_2:
	cmp edx,b
	jle sum
	jmp inc_i
sum:
	add eax,edx
inc_i:
	inc i
	jmp for_start
for_end:
	ret
main endp
end