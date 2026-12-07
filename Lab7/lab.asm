option casemap:none
.data
	a real8 15.8
	b real8 4.5
	c real8 2.5
	tt real8 33.0
	f real8 4.0
	result dword ?
.code
main PROC
	fld c
	fld tt
	fsubp
	fld b
	fld f
	fdivp
	faddp
	fld a
	fld b
	fdivp
	fld c
	fsubp
	fld1
	fsubp
	fdivp
	fistp result
	mov eax, result
	ret
main ENDP
END