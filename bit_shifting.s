.equ SREG ,0x3f

.equ PORTB ,0x05
.equ PORTD ,0x0b

.equ DDRB ,0x04
.equ DDRD ,0x0a

.org 0

main : 	ldi r16 ,0
	out SREG , r16

	ldi r16, 0x0f
	out DDRB, r16
	
	ldi r16, 0xf0
	out DDRD, r16
	
	ldi r16, 0x55

loop:
	call LED
	call halfsec
	
	lsl r16
	call LED
	call halfsec
	
	lsr r16
	
	rjmp loop
	

	
mainloop: rjmp mainloop

LED: 
	out PORTB, r16
	out PORTD, r16
	ret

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
