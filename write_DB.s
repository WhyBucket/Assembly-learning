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
	
	ldi r16, 0xdb
	out PORTB, r16
	out PORTD, r16

	
mainloop: rjmp mainloop

