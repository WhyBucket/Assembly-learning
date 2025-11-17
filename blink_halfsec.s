.equ SREG ,0x3f
.equ PORTB ,0x05
.equ DDRB ,0x04

.org 0

main : 	ldi r16 ,0
	out SREG , r16
	
	ldi r16, 0x0f
	out DDRB, r16
	
	ldi r16, 0x01
	out PORTB, r16


	call halfsec
	
	ldi r16, 0x00
	out PORTB, r16
	
	call halfsec
	
	rjmp main

halfsec:
	ldi r19, 40
	loop1:	ldi r18, 200
		loop2:	ldi r17, 200
			loop3:	nop
				dec r17
				cpi r17, 0
				brne loop3
			dec r18
			cpi r18, 0
			brne loop2
		dec r19
		cpi r19, 0
		brne loop1
		ret
