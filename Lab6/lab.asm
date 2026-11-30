.data
	i dd 22,24,56,12,2,1
	len dq 6
	l dq 3
	sum dq 0
.code
main proc
    lea rax, i
    mov rbx, len
    mov rdx, l
    sub rbx, rdx
    lea rbx, [rbx*4]
    add rbx, rax
    xor rax, rax
for_loop:
    add eax, [rbx]
    add rbx, 4
    sub rdx, 1
    cmp rdx, 0
    jne for_loop
ret
main endp
end