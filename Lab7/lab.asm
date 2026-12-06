option casemap:none
.data
	a real8 15.0
	b real8 4.0
	c real8 150.0
	tt real8 33.0
	f real8 4.0
	result real8 ?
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
	fstp result
	ret
main ENDP
END