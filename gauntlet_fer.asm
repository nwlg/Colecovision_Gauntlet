;gauntlet intro and character selection relocatable code

		output	"gauntlet_selection.bin"
		
		;DB 0FEh
		;DW Start, End, Begin


		include "gauntlet.inc"		
		include "gauntlet_macros.asm"

		;org		#85f0
		
		org		#0144
;Start:
Begin:
		;di
		;ld	b, 0FFh

loc_85F3:				; CODE XREF: RAM:85F8j
		;push	bc
		;call	unk_FD9F
		;pop	bc
		;djnz	loc_85F3
		;ei
		;nop
		;nop
		;nop
		;nop
		;nop
		/*
		ld	hl, 1800h
		ld	(word_F3C7), hl
		ld	hl, 2000h
		ld	(word_F3C9), hl
		ld	hl, 0
		ld	(word_F3CB), hl
		ld	hl, 1B00h
		ld	(word_F3CD), hl
		ld	hl, 3800h
		ld	(word_F3CF), hl
		*/
		call	unk_72		; Set screen2
		
		call	screen2_helper
		
		LD      A,#e2 ;%00100000
		ld		[RG1SAV],a
		OUT     (#BF),A
		LD      A,#80 + 1
		OUT     (#BF),A      
		
		;reset int flags
		xor		a
		ld		[int_flags],a
		
		ld	a, 1
		call	sub_90AE	; Set background color 1
		call	sub_90B5	; just halt
		call	unk_41		; display off
		ld	c, 1
		ld	b, 10100010b
		call	unk_47		; 16x16	sprites, interrupts and	16KB VRAM
		call	unk_69		; Init all sprites
		ld	hl, unk_DB00
		ld	bc, 100h
		ld	de, 3800h
		call	unk_5C		; send #100 bytes to vram sprite SPRTBL	(Definitions) HAND sprite
		ld	hl, 6E56h	; for the gauntlet sprite coords
		ld	(word_9407), hl
		ld	hl, unk_A500
		call	sub_92AA	; paint	Gauntlet initial screen
		call	sub_90B5	; halt
		call	unk_44		; display screen
		DI_M
		ld	hl, unk_91BF
		call	sub_8D9D	; set up PSG and realted vars
		ld	hl, loc_8C9E	; set interrupt	vector
		ld	a, 0C3h
		;ld	(byte_FD9A), a
		;ld	(word_FD9B), hl	; set interrupt	vector
		ld	(#66), a
		ld	(#67), hl	; set interrupt	vector
		EI_M
		call	sub_8CE7
		call	sub_90B5	; halt

loc_866D:				; CODE XREF: RAM:867Bj
		ld	a, (byte_8D96)	; timer	to jump	to next	screen
		and	a
		jr	z, loc_867D
		ld	ix, unk_8D5E
		bit	0, (ix+8)
		jr	nz, loc_866D	; waiting for space keypress ..	row 8 bit 0

loc_867D:				; CODE XREF: RAM:8671j
		sub	a
		ld	(byte_8D68), a
		call	sub_90B5	; halt
		call	unk_41		; display off
		ld	a, 0F1h		; value	to fill	vram
		call	sub_8D41	; clear	screen (with halt included)
		ld	ix, unk_943B
		call	sub_8CB9	; display next screen and wait for keypress
		call	unk_41		; display off
		ld	ix, unk_9753
		call	sub_8CB9	; display next screen and wait keypress
		call	unk_41		; display off
		ld	a, 0Fh
		ld	(byte_9346), a
		ld	hl, unk_C000
		call	sub_92AA	; render next screen
		call	unk_44		; display on
		call	sub_8A5A	; VRAM pointer
		ld	b, 32h		; delay	time
		call	sub_8BC0	; delay	with halts and shows selection screen at this point
		call	sub_89E5
		call	sub_8AC5
		sub	a
		ld	(byte_8C79), a

loc_86C0:				; CODE XREF: RAM:86D2j	RAM:86DAj
		call	sub_90B5	; halt
		call	sub_8803	; reading joystick
		call	sub_87A6
		ld	a, (byte_8C79)
		and	a
		jr	nz, loc_86D4
		call	sub_87CB	; to fill vram with these values
		jr	loc_86C0	; slowly paints	one or two players
; ---------------------------------------------------------------------------

loc_86D4:				; CODE XREF: RAM:86CDj
		ld	a, 1
		call	sub_88B7
		and	a
		jr	z, loc_86C0	; repeat until player one or two is selected
		call	sub_8785	; set sprite attributes	(remove	sprites	from screen setting D1)
		call	sub_8AA4	; set patterns(	remove menu)
		call	sub_88FB	; plenty of internal jp	(ix)
		call	sub_8AC5	; player one choose fx
		ld	b, 4Bh
		call	sub_8BC0	; delay	with halts
		call	sub_8AA4	; removes menu
		call	sub_8798	; show gauntlet	sprites	... updates sprites attribs

loc_86F3:				; CODE XREF: RAM:86FFj
		call	sub_90B5	; halt
		call	sub_8803	; reading joystick
		ld	a, 1
		call	sub_88B7	; reading joystick
		and	a
		jr	z, loc_86F3	; repeat until fire pressed
		call	sub_8763
		ld	(byte_FFFD), a
		ld	a, (byte_8C79)
		cp	1
		jr	nz, loc_8720
		ld	a, r
		and	3
		ld	c, a
		ld	a, (byte_FFFD)
		cp	c
		jr	nz, loc_871A
		inc	c

loc_871A:				; CODE XREF: RAM:8717j
		ld	a, c
		ld	(byte_FFFE), a
		jr	loc_8753
; ---------------------------------------------------------------------------

loc_8720:				; CODE XREF: RAM:870Cj
		call	sub_8785
		call	sub_8AA4
		call	sub_8970
		call	sub_8AC5
		ld	b, 4Bh
		call	sub_8BC0	; delay	with halts
		call	sub_8AA4
		call	sub_8798

loc_8737:				; CODE XREF: RAM:8743j	RAM:874Dj
		call	sub_90B5
		call	sub_8807
		ld	a, 2
		call	sub_88B7
		and	a
		jr	z, loc_8737
		call	sub_8763
		ld	d, a
		ld	a, (byte_FFFD)
		cp	d
		jr	z, loc_8737
		ld	a, d
		ld	(byte_FFFE), a

loc_8753:				; CODE XREF: RAM:871Ej
		call	sub_8785
		ld	a, 0C9h		; setting RET on the interrupt service routine
		ld	(byte_FD9A), a
		ld	hl, unk_91BF
		call	sub_8D9D
		EI_M
		ret			; show scores etc ... ready to start game . Jumps to #6cf3



screen2_helper:
			ld		b,3
			ld		hl,#1800
.loop:
			xor		a
.loop2:
			call	#4d
			inc		hl
			inc		a
			jr		nz,.loop2
			djnz	.loop

			ret


			
EI_routine:			
			push	af
			;lockout flag
			ld		a,[int_flags]
			res		0,a
			ld		[int_flags],a
			in 		a, ($bf)
			pop		af
			ret
			
			
DI_routine:
			push	af
			;lockout flag
			ld		a,[int_flags]
			set		0,a
			ld		[int_flags],a
			;nmi flag
			;bit		7,a
			;jr		z,.end
			in 		a, ($bf)
.end:			
			pop		af
			ret
			
			
			
			
			
; ---------------------------------------------------------------------------

loc_8C9E:				; DATA XREF: RAM:865Bo
		ex	af, af'         ; INTERRUPT SERVICE ROUTINE
		push	af
		ex	af, af'
		push	af
		push	bc
		push	de
		push	hl
		push	ix
		
		ld		a,[int_flags]
		bit		0,a
		jr		nz,.cont
		
		/*
		ld		a,[int_flags]
		bit		7,a
		jr		nz,.cont
		IN      A,(#BF)
.cont:		
		set		7,a
		ld		[int_flags],a
		*/
		IN      A,(#BF)
		call	sub_8D4E	; scan all keyboard rows and save status on mem
		call	sub_8DF6	; music	replayer

.cont:		
		pop	ix
		pop	hl
		pop	de
		pop	bc
		pop	af
		ex	af, af'
		pop	af
		ex	af, af'
		ret
			
			


; =============== S U B	R O U T	I N E =======================================


sub_8763:				; CODE XREF: RAM:8701p	RAM:8745p
		ld	ix, word_9407
		ld	a, (ix+0)
		cp	60h
		jr	c, loc_877A
		ld	a, (ix+1)
		rlca
		jr	nc, loc_8777
		ld	a, 2
		ret
; ---------------------------------------------------------------------------

loc_8777:				; CODE XREF: sub_8763+Fj
		ld	a, 1
		ret
; ---------------------------------------------------------------------------

loc_877A:				; CODE XREF: sub_8763+9j
		ld	a, (ix+1)
		rlca
		jr	nc, loc_8783
		ld	a, 3
		ret
; ---------------------------------------------------------------------------

loc_8783:				; CODE XREF: sub_8763+1Bj
		sub	a
		ret
; End of function sub_8763


; =============== S U B	R O U T	I N E =======================================


sub_8785:				; CODE XREF: RAM:86DCp	RAM:loc_8720p ...
		ld	a, (word_9407)
		ld	(byte_9A6D), a
		ld	a, 0D1h
		ld	(word_9407), a
		ld	ix, word_9407
		call	sub_885A
		ret
; End of function sub_8785


; =============== S U B	R O U T	I N E =======================================


sub_8798:				; CODE XREF: RAM:86F0p	RAM:8734p
		ld	a, (byte_9A6D)
		ld	(word_9407), a
		ld	ix, word_9407
		call	sub_885A
		ret
; End of function sub_8798


; =============== S U B	R O U T	I N E =======================================


sub_87A6:				; CODE XREF: RAM:86C6p
		sub	a
		ld	(byte_8C79), a
		ld	a, (word_9407)
		cp	50h
		ret	c
		cp	57h
		ret	nc
		ld	a, (word_9407+1)
		cp	58h
		ret	c
		cp	0A8h
		ret	nc
		cp	70h
		jr	nc, loc_87C4
		call	sub_87D6	; fill vram with these values
		ret
; ---------------------------------------------------------------------------

loc_87C4:				; CODE XREF: sub_87A6+18j
		cp	91h
		ret	c
		call	sub_87E2
		ret
; End of function sub_87A6


; =============== S U B	R O U T	I N E =======================================

; to fill vram with these values

sub_87CB:				; CODE XREF: RAM:86CFp
		ld	de, 0E0E0h
		call	sub_87EE
		sub	a
		ld	(byte_8C79), a
		ret
; End of function sub_87CB


; =============== S U B	R O U T	I N E =======================================

; fill vram with these values

sub_87D6:				; CODE XREF: sub_87A6+1Ap
		ld	de, 0EE0h
		call	sub_87EE
		ld	a, 1
		ld	(byte_8C79), a
		ret
; End of function sub_87D6


; =============== S U B	R O U T	I N E =======================================


sub_87E2:				; CODE XREF: sub_87A6+21p
		ld	de, 0E00Eh	; fill vram with these values
		call	sub_87EE
		ld	a, 2
		ld	(byte_8C79), a
		ret
; End of function sub_87E2


; =============== S U B	R O U T	I N E =======================================


sub_87EE:				; CODE XREF: sub_87CB+3p sub_87D6+3p ...
		ld	hl, 2A58h	; VRAM start address
		ld	bc, 18h
		ld	a, d
		call	unk_56
		ld	hl, 2A90h	; VRAM start address
		ld	bc, 18h
		ld	a, e
		call	unk_56
		ret
; End of function sub_87EE


; =============== S U B	R O U T	I N E =======================================


sub_8803:				; CODE XREF: RAM:86C3p	RAM:86F6p
		ld	a, 1
		jr	loc_8809
; End of function sub_8803


; =============== S U B	R O U T	I N E =======================================


sub_8807:				; CODE XREF: RAM:873Ap
		ld	a, 2

loc_8809:				; CODE XREF: sub_8803+2j
		ex	af, af'
		ld	ix, word_9407
		call	sub_885A
		ex	af, af'
		call	sub_889B
		and	a
		ret	z
		ld	hl, unk_9427
		add	a, a
		add	a, l
		ld	l, a
		jr	nc, loc_8820
		inc	h

loc_8820:				; CODE XREF: sub_8807+16j
		ld	a, (hl)
		inc	hl
		ld	h, (hl)
		ld	l, a
		ld	a, (ix+0)
		add	a, h
		cp	0FFh
		jr	nz, loc_8832
		ld	(ix+0),	0
		jr	loc_883F
; ---------------------------------------------------------------------------

loc_8832:				; CODE XREF: sub_8807+23j
		cp	0A2h
		jr	c, loc_883C
		ld	(ix+0),	0A1h
		jr	loc_883F
; ---------------------------------------------------------------------------

loc_883C:				; CODE XREF: sub_8807+2Dj
		ld	(ix+0),	a

loc_883F:				; CODE XREF: sub_8807+29j sub_8807+33j
		ld	a, (ix+1)
		add	a, l
		cp	0FFh
		jr	nz, loc_884D
		ld	(ix+1),	0
		jr	sub_885A
; ---------------------------------------------------------------------------

loc_884D:				; CODE XREF: sub_8807+3Ej
		cp	0E1h
		jr	c, loc_8857
		ld	(ix+1),	0E0h
		jr	sub_885A
; ---------------------------------------------------------------------------

loc_8857:				; CODE XREF: sub_8807+48j
		ld	(ix+1),	a
; End of function sub_8807


; =============== S U B	R O U T	I N E =======================================


sub_885A:				; CODE XREF: sub_8785+Fp sub_8798+Ap ...
		ld	a, (ix+0)
		ld	(ix+4),	a
		ld	(ix+10h), a
		ld	(ix+14h), a
		add	a, 10h
		ld	(ix+8),	a
		ld	(ix+0Ch), a
		ld	(ix+18h), a
		ld	(ix+1Ch), a
		ld	a, (ix+1)
		ld	(ix+9),	a
		ld	(ix+11h), a
		ld	(ix+19h), a
		add	a, 10h
		ld	(ix+5),	a
		ld	(ix+0Dh), a
		ld	(ix+15h), a
		ld	(ix+1Dh), a
		ld	hl, word_9407
		ld	de, 1B00h
		ld	bc, 20h
		call	unk_5C
		ret
; End of function sub_885A


; =============== S U B	R O U T	I N E =======================================


sub_889B:				; CODE XREF: sub_8807+Bp
		ex	af, af'
		call	sub_88CD
		ex	af, af'
		dec	a
		jr	nz, loc_88A8
		ld	a, (byte_9439)
		jr	loc_88AB
; ---------------------------------------------------------------------------

loc_88A8:				; CODE XREF: sub_889B+6j
		ld	a, (byte_943A)

loc_88AB:				; CODE XREF: sub_889B+Bj
		and	0Fh
		ld	hl, byte_88EC
		add	a, l
		ld	l, a
		jr	nc, loc_88B5
		inc	h

loc_88B5:				; CODE XREF: sub_889B+17j
		ld	a, (hl)
		ret
; End of function sub_889B


; =============== S U B	R O U T	I N E =======================================


sub_88B7:				; CODE XREF: RAM:86D6p	RAM:86FBp ...
		ex	af, af'
		call	sub_88CD
		ex	af, af'
		dec	a
		jr	nz, loc_88C4
		ld	a, (byte_9439)
		jr	loc_88C7
; ---------------------------------------------------------------------------

loc_88C4:				; CODE XREF: sub_88B7+6j
		ld	a, (byte_943A)

loc_88C7:				; CODE XREF: sub_88B7+Bj
		and	10h
		ret	z
		ld	a, 0FFh
		ret
; End of function sub_88B7


; =============== S U B	R O U T	I N E =======================================


sub_88CD:				; CODE XREF: sub_889B+1p sub_88B7+1p
		ld	e, 0AFh
		call	sub_88DE
		ld	(byte_9439), a
		ld	e, 0DFh
		call	sub_88DE
		ld	(byte_943A), a
		ret
; End of function sub_88CD


; =============== S U B	R O U T	I N E =======================================


sub_88DE:				; CODE XREF: sub_88CD+2p sub_88CD+Ap
		ld	a, 0Fh
		call	unk_93
		ld	a, 0Eh
		call	unk_96
		cpl
		and	1Fh
		ret
; End of function sub_88DE

; ---------------------------------------------------------------------------
byte_88EC:	db 0			; DATA XREF: sub_889B+12o
		db    1
		db    5
		db    0
		db    7
		db    8
		db    6
		db    0
		db    3
		db    2
		db    4
		db    0
		db    0
		db    0
		db    0

; =============== S U B	R O U T	I N E =======================================


sub_88FB:				; CODE XREF: RAM:86E2p
		ld	hl, unk_9EEE
		ld	c, 1
		call	sub_8D08
; ---------------------------------------------------------------------------
		db 20h
		db  20h
		db 20h
		db  20h
		db 20h
		db  20h
		db 20h
		db  20h
		db 20h
		db  20h
		db 20h
		db  20h
; ---------------------------------------------------------------------------
		nop
		ld	hl, unk_9F4E
		call	sub_8D08
; ---------------------------------------------------------------------------
		db  20h
		db  50h	; P
		db  4Ch	; L
		db  41h	; A
		db  59h	; Y
		db  45h	; E
		db  52h	; R
		db  20h
		db  4Fh	; O
		db  4Eh	; N
		db  45h	; E
		db  20h
		db    0
; ---------------------------------------------------------------------------

loc_8923:
		ld	hl, unk_9FAE

loc_8926:
		call	sub_8D08
; ---------------------------------------------------------------------------
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db    0
; ---------------------------------------------------------------------------
		ld	hl, unk_A00E
		call	sub_8D08
; ---------------------------------------------------------------------------
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db    0
; ---------------------------------------------------------------------------

loc_8949:
		ld	hl, unk_A06E

loc_894C:
		call	sub_8D08
; ---------------------------------------------------------------------------
		db  20h
		db  20h
		db  20h
		db  43h	; C
		db  48h	; H
		db  4Fh	; O
		db  4Fh	; O
		db  53h	; S
		db  45h	; E
		db  20h
		db  20h
		db  20h
		db    0
; ---------------------------------------------------------------------------

loc_895C:
		ld	hl, unk_A0CE

loc_895F:
		call	sub_8D08
; ---------------------------------------------------------------------------
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db    0
; ---------------------------------------------------------------------------
		ret
; End of function sub_88FB


; =============== S U B	R O U T	I N E =======================================


sub_8970:				; CODE XREF: RAM:8726p
		ld	hl, unk_9EEE
		ld	c, 1
		call	sub_8D08
; ---------------------------------------------------------------------------
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db    0
; ---------------------------------------------------------------------------

loc_8985:
		ld	hl, unk_9F4E
		call	sub_8D08
; ---------------------------------------------------------------------------
		db  20h
		db  50h	; P
		db  4Ch	; L
		db  41h	; A
		db  59h	; Y
		db  45h	; E
		db  52h	; R
		db  20h
		db  54h	; T
		db  57h	; W
		db  4Fh	; O
		db  20h
		db    0
; ---------------------------------------------------------------------------

loc_8998:
		ld	hl, unk_9FAE

loc_899B:
		call	sub_8D08
; ---------------------------------------------------------------------------
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db    0
; ---------------------------------------------------------------------------
		ld	hl, unk_A00E
		call	sub_8D08
; ---------------------------------------------------------------------------
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db    0
; ---------------------------------------------------------------------------

loc_89BE:
		ld	hl, unk_A06E

loc_89C1:
		call	sub_8D08
; ---------------------------------------------------------------------------
		db  20h
		db  20h
		db  20h
		db  43h	; C
		db  48h	; H
		db  4Fh	; O
		db  4Fh	; O
		db  53h	; S
		db  45h	; E
		db  20h
		db  20h
		db  20h
		db    0
; ---------------------------------------------------------------------------

loc_89D1:
		ld	hl, unk_A0CE

loc_89D4:
		call	sub_8D08
; ---------------------------------------------------------------------------
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db    0
; ---------------------------------------------------------------------------
		ret
; End of function sub_8970


; =============== S U B	R O U T	I N E =======================================


sub_89E5:				; CODE XREF: RAM:86B6p
		ld	hl, unk_9EEE
		ld	c, 1
		call	sub_8D08
; ---------------------------------------------------------------------------
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db    0
; ---------------------------------------------------------------------------

loc_89FA:
		ld	hl, unk_9F4E
		call	sub_8D08
; ---------------------------------------------------------------------------
		db  20h
		db  4Fh	; O
		db  4Eh	; N
		db  45h	; E
		db  20h
		db  4Fh	; O
		db  52h	; R
		db  20h
		db  54h	; T
		db  57h	; W
		db  4Fh	; O
		db  20h
		db    0
; ---------------------------------------------------------------------------

loc_8A0D:
		ld	hl, unk_9FAE

loc_8A10:
		call	sub_8D08
; ---------------------------------------------------------------------------
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db    0
; ---------------------------------------------------------------------------
		ld	hl, unk_A00E
		call	sub_8D08
; ---------------------------------------------------------------------------
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db    0
; ---------------------------------------------------------------------------

loc_8A33:
		ld	hl, unk_A06E

loc_8A36:
		call	sub_8D08
; ---------------------------------------------------------------------------
		db  20h
		db  20h
		db  50h	; P
		db  4Ch	; L
		db  41h	; A
		db  59h	; Y
		db  45h	; E
		db  52h	; R
		db  53h	; S
		db  20h
		db  20h
		db  20h
		db    0
; ---------------------------------------------------------------------------

loc_8A46:
		ld	hl, unk_A0CE

loc_8A49:
		call	sub_8D08
; ---------------------------------------------------------------------------
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db    0
; ---------------------------------------------------------------------------
		ret
; End of function sub_89E5


; =============== S U B	R O U T	I N E =======================================

; VRAM pointer

sub_8A5A:				; CODE XREF: RAM:86AEp
		ld	hl, 950h
		ld	de, unk_9A6E	; RAM pointer
		call	sub_8A66

loc_8A63:				; VRAM pointer ... pattern color table
		ld	hl, 2950h
; End of function sub_8A5A


; =============== S U B	R O U T	I N E =======================================


sub_8A66:				; CODE XREF: sub_8A5A+6p
		ld	b, 6

loc_8A68:				; CODE XREF: sub_8A66+16j
		push	bc
		push	de
		push	hl
		ld	bc, 60h
		call	unk_59
		pop	hl
		inc	h
		pop	de
		ld	a, e

loc_8A75:
		add	a, 60h
		ld	e, a
		jr	nc, loc_8A7B
		inc	d

loc_8A7B:				; CODE XREF: sub_8A66+12j
		pop	bc
		djnz	loc_8A68
		ret
; End of function sub_8A66

; ---------------------------------------------------------------------------
		ld	de, 950h	; Don't know about this code!!!!!!
		ld	hl, unk_9A6E
		call	sub_8A8B
		ld	de, 2950h

; =============== S U B	R O U T	I N E =======================================


sub_8A8B:				; CODE XREF: RAM:8A85p
		ld	b, 6

loc_8A8D:				; CODE XREF: sub_8A8B+16j
		push	bc
		push	de
		push	hl
		ld	bc, 60h
		call	unk_5C
		pop	hl
		ld	a, l
		add	a, 60h
		ld	l, a
		jr	nc, loc_8A9E
		inc	h

loc_8A9E:				; CODE XREF: sub_8A8B+10j
		pop	de
		inc	d
		pop	bc
		djnz	loc_8A8D
		ret			; Don't know about this code up here !!!
; End of function sub_8A8B


; =============== S U B	R O U T	I N E =======================================


sub_8AA4:				; CODE XREF: RAM:86DFp	RAM:86EDp ...
		ld	b, 1

loc_8AA6:				; CODE XREF: sub_8AA4+1Ej
		call	sub_8AD8
		ld	de, unk_FB80
		add	ix, de
		call	sub_8B2A
		call	sub_8AE4
		ld	de, unk_FB80
		add	ix, de
		call	sub_8B2A
		halt
		halt
		inc	b
		ld	a, b
		cp	19h
		jr	nz, loc_8AA6
		ret
; End of function sub_8AA4


; =============== S U B	R O U T	I N E =======================================


sub_8AC5:				; CODE XREF: RAM:86B9p	RAM:86E5p ...
		ld	b, 18h

loc_8AC7:				; CODE XREF: sub_8AC5+10j
		call	sub_8AD8
		call	sub_8B07
		call	sub_8AE4
		call	sub_8B07
		halt
		halt
		djnz	loc_8AC7
		ret
; End of function sub_8AC5


; =============== S U B	R O U T	I N E =======================================


sub_8AD8:				; CODE XREF: sub_8AA4:loc_8AA6p
					; sub_8AC5:loc_8AC7p
		ld	hl, unk_9347
		ld	ix, off_93A7
		ld	a, b
		dec	a
		jr	loc_8AEE
; End of function sub_8AD8

; ---------------------------------------------------------------------------
		db 0C9h	; …

; =============== S U B	R O U T	I N E =======================================


sub_8AE4:				; CODE XREF: sub_8AA4+Dp sub_8AC5+8p
		ld	hl, unk_9377
		ld	ix, off_93D7
		ld	a, 18h
		sub	b

loc_8AEE:				; CODE XREF: sub_8AD8+9j
		add	a, a
		ld	e, a
		add	a, l
		ld	l, a
		jr	nc, loc_8AF5
		inc	h

loc_8AF5:				; CODE XREF: sub_8AE4+Ej
		ld	a, (hl)
		inc	hl
		ld	h, (hl)
		ld	l, a
		ld	d, 0
		add	ix, de
		ld	e, (ix+0)
		ld	d, (ix+1)
		push	de
		pop	ix
		ret
; End of function sub_8AE4


; =============== S U B	R O U T	I N E =======================================


sub_8B07:				; CODE XREF: sub_8AC5+5p sub_8AC5+Bp
		push	bc
		push	hl
		ld	b, 0Ch
		ld	de, 8

loc_8B0E:				; CODE XREF: sub_8B07+10j
		ld	a, (ix+0)
		call	unk_4D
		add	hl, de
		add	ix, de
		djnz	loc_8B0E
		pop	hl
		ld	a, h
		add	a, 20h
		ld	h, a
		ld	b, 0Ch
		ld	a, 0E0h

loc_8B22:				; CODE XREF: sub_8B07+1Fj
		call	unk_4D
		add	hl, de
		djnz	loc_8B22
		pop	bc
		ret
; End of function sub_8B07


; =============== S U B	R O U T	I N E =======================================


sub_8B2A:				; CODE XREF: sub_8AA4+Ap sub_8AA4+15p
		push	bc
		push	hl
		push	ix
		ld	b, 0Ch
		ld	de, 8

loc_8B33:				; CODE XREF: sub_8B2A+12j
		ld	a, (ix+0)
		call	unk_4D
		add	hl, de
		add	ix, de
		djnz	loc_8B33
		pop	ix
		ld	de, 240h
		add	ix, de
		pop	hl
		ld	a, h
		add	a, 20h
		ld	h, a
		ld	de, 8
		ld	b, 0Ch

loc_8B4F:				; CODE XREF: sub_8B2A+2Ej
		ld	a, (ix+0)
		call	unk_4D
		add	hl, de
		add	ix, de
		djnz	loc_8B4F
		pop	bc
		ret
; End of function sub_8B2A

; ---------------------------------------------------------------------------
		call	sub_8B99

loc_8B5F:				; CODE XREF: RAM:8B79j	RAM:8B90j ...
		ld	b, 0Ah
		call	sub_8BC0
		bit	4, (ix+4)
		jr	nz, loc_8B7B
		call	sub_8B99
		ld	a, (byte_8C82)
		inc	a
		and	3
		ld	(byte_8C82), a
		call	sub_8B99
		jr	loc_8B5F
; ---------------------------------------------------------------------------

loc_8B7B:				; CODE XREF: RAM:8B68j
		bit	3, (ix+4)
		jr	nz, loc_8B92
		call	sub_8B99
		ld	a, (byte_8C82)
		dec	a
		and	3
		ld	(byte_8C82), a
		call	sub_8B99
		jr	loc_8B5F
; ---------------------------------------------------------------------------

loc_8B92:				; CODE XREF: RAM:8B7Fj
		bit	0, (ix+7)
		jr	nz, loc_8B5F
		ret

; =============== S U B	R O U T	I N E =======================================


sub_8B99:				; CODE XREF: RAM:8B5Cp	RAM:8B6Ap ...
		ld	a, (byte_8C82)
		add	a, a
		ld	hl, unk_8C96
		add	a, l
		ld	l, a
		jr	nc, loc_8BA5
		inc	h

loc_8BA5:				; CODE XREF: sub_8B99+9j
		ld	a, (hl)
		inc	hl
		ld	h, (hl)
		ld	l, a
		ld	a, e
		cp	1
		jr	z, loc_8BB5
		ld	a, 0Fh
		add	a, l
		ld	l, a
		jr	nc, loc_8BB5
		inc	h

loc_8BB5:				; CODE XREF: sub_8B99+13j sub_8B99+19j
		ld	b, 8
		ld	c, 3Fh

loc_8BB9:				; CODE XREF: sub_8B99+24j
		ld	a, (hl)
		xor	c
		ld	(hl), a
		inc	hl
		djnz	loc_8BB9
		ret
; End of function sub_8B99


; =============== S U B	R O U T	I N E =======================================


sub_8BC0:				; CODE XREF: RAM:86B3p	RAM:86EAp ...
		call	sub_90B5
		djnz	sub_8BC0
		ret
; End of function sub_8BC0

; ---------------------------------------------------------------------------

loc_8BC6:				; CODE XREF: RAM:8C0Ej	RAM:8C48j ...
		ld	a, (byte_8C83)
		inc	a
		cp	0Eh
		jr	nz, loc_8BCF
		sub	a

loc_8BCF:				; CODE XREF: RAM:8BCCj
		ld	(byte_8C83), a
		ld	hl, unk_8C84
		add	a, l
		ld	l, a
		jr	nc, loc_8BDA
		inc	h

loc_8BDA:				; CODE XREF: RAM:8BD7j
		ld	c, (hl)
		ld	hl, unk_8C92
		ld	a, (byte_8C77)
		add	a, l
		ld	l, a
		jr	nc, loc_8BE6
		inc	h

loc_8BE6:				; CODE XREF: RAM:8BE3j
		ld	a, (hl)
		ld	b, a
		or	c
		ld	c, a
		ld	hl, unk_8C7A
		ld	a, (byte_8C77)
		add	a, a
		add	a, l
		ld	l, a
		jr	nc, loc_8BF6
		inc	h

loc_8BF6:				; CODE XREF: RAM:8BF3j
		ld	a, (hl)
		inc	hl
		ld	h, (hl)
		ld	l, a
		ld	(hl), c
		inc	hl
		ld	(hl), c
		ld	a, l
		add	a, 1Fh
		ld	l, a
		jr	nc, loc_8C04
		inc	h

loc_8C04:				; CODE XREF: RAM:8C01j
		ld	(hl), c
		inc	hl
		ld	(hl), c
		call	sub_90B5
		ld	a, (byte_8C83)
		and	a
		jr	nz, loc_8BC6
		ld	a, b
		srl	a
		srl	a
		srl	a
		or	b
		ld	(hl), a
		dec	hl
		ld	(hl), a
		ld	c, a
		ld	a, l
		sub	1Fh
		ld	l, a
		jr	nc, loc_8C23
		dec	h

loc_8C23:				; CODE XREF: RAM:8C20j
		ld	(hl), c
		dec	hl
		ld	(hl), c
		ld	ix, unk_8D5E
		bit	0, (ix+7)
		ret	z
		bit	4, (ix+3)
		jr	nz, loc_8C4B
		ld	a, (byte_8C78)
		ld	c, a
		ld	a, (byte_8C77)
		inc	a
		and	3
		cp	c
		jr	nz, loc_8C45
		inc	a
		and	3

loc_8C45:				; CODE XREF: RAM:8C40j
		ld	(byte_8C77), a
		jp	loc_8BC6
; ---------------------------------------------------------------------------

loc_8C4B:				; CODE XREF: RAM:8C33j
		bit	2, (ix+4)
		jp	nz, loc_8BC6
		ld	a, (byte_8C78)
		ld	c, a
		ld	a, (byte_8C77)
		dec	a
		and	3
		cp	c
		jr	nz, loc_8C62
		dec	a
		and	3

loc_8C62:				; CODE XREF: RAM:8C5Dj
		ld	(byte_8C77), a
		jp	loc_8BC6

; =============== S U B	R O U T	I N E =======================================


sub_8C68:				; CODE XREF: sub_932F+9p
		inc	h
		ld	a, h
		and	7
		ret	nz
		ld	a, l
		add	a, 20h
		ld	l, a
		ret	c
		ld	a, h
		sub	8
		ld	h, a
		ret
; End of function sub_8C68

; ---------------------------------------------------------------------------
byte_8C77:	db 0			; DATA XREF: RAM:8BDEr	RAM:8BEDr ...
byte_8C78:	db 0FFh			; DATA XREF: RAM:8C35r	RAM:8C52r
byte_8C79:	db 0			; DATA XREF: RAM:86BDw	RAM:86C9r ...
unk_8C7A:	db  28h	; (		; DATA XREF: RAM:8BEAo
		db  59h	; Y
		db 0A8h	; ®
		db  59h	; Y
		db 0B5h	; µ
		db  59h	; Y
		db  36h	; 6
		db  59h	; Y
byte_8C82:	db 0			; DATA XREF: RAM:8B6Dr	RAM:8B73w ...
byte_8C83:	db 0			; DATA XREF: RAM:loc_8BC6r
					; RAM:loc_8BCFw ...
unk_8C84:	db    0			; DATA XREF: RAM:8BD2o
		db    1
		db    2
		db    3
		db    4
		db    5
		db    6
		db    7
		db    6
		db    5
		db    4
		db    3
		db    2
		db    1
unk_8C92:	db  10h			; DATA XREF: RAM:8BDBo
		db  28h	; (
		db  30h	; 0
		db  20h
unk_8C96:	db    4			; DATA XREF: sub_8B99+4o
		db  59h	; Y
		db  24h	; $
		db  59h	; Y
		db  44h	; D
		db  59h	; Y
		db 64h
		db 59h

; =============== S U B	R O U T	I N E =======================================


sub_8CB9:				; CODE XREF: RAM:8690p	RAM:869Ap
		ld	d, 18h
		ld	hl, 0

loc_8CBE:				; CODE XREF: sub_8CB9+16j
		ld	b, 20h
		ld	c, 0

loc_8CC2:				; CODE XREF: sub_8CB9+10j
		push	bc
		push	de
		call	sub_8D17
		pop	de
		pop	bc
		djnz	loc_8CC2
		call	sub_8CF2
		dec	d
		jr	nz, loc_8CBE
		call	unk_44
		ld	a, (byte_8D68)
		and	a
		ret	nz
		call	sub_8CE7
		ld	ix, unk_8D5E

loc_8CE0:				; CODE XREF: sub_8CB9+2Bj
		bit	0, (ix+8)
		jr	nz, loc_8CE0
		ret
; End of function sub_8CB9


; =============== S U B	R O U T	I N E =======================================


sub_8CE7:				; CODE XREF: RAM:8667p	sub_8CB9+20p
		ld	ix, unk_8D5E

loc_8CEB:				; CODE XREF: sub_8CE7+8j
		bit	0, (ix+8)
		jr	z, loc_8CEB
		ret
; End of function sub_8CE7


; =============== S U B	R O U T	I N E =======================================


sub_8CF2:				; CODE XREF: sub_8CB9+12p
		push	de
		ld	a, h
		add	a, 1Fh
		ld	h, a
		ld	a, (ix+0)
		inc	ix
		ld	bc, 100h
		call	unk_56
		ld	a, h
		sub	1Fh
		ld	h, a
		pop	de
		ret
; End of function sub_8CF2


; =============== S U B	R O U T	I N E =======================================


sub_8D08:				; CODE XREF: sub_88FB+5p sub_88FB+18p	...
		pop	ix

loc_8D0A:				; CODE XREF: sub_8D08+9j
		call	sub_8D17
		ld	a, (ix+0)
		and	a
		jr	nz, loc_8D0A
		inc	ix
		jp	(ix)
; End of function sub_8D08


; =============== S U B	R O U T	I N E =======================================


sub_8D17:				; CODE XREF: sub_8CB9+Bp
					; sub_8D08:loc_8D0Ap
		push	hl
		ld	a, (ix+0)
		inc	ix
		sub	20h
		ld	hl, unk_A100
		ld	e, a
		ld	d, 0
		add	hl, de
		add	hl, de
		add	hl, de
		add	hl, de
		add	hl, de
		add	hl, de
		add	hl, de
		add	hl, de
		ex	de, hl
		pop	hl
		ld	b, 8

loc_8D31:				; CODE XREF: sub_8D17+27j
		ld	a, (de)
		bit	0, c
		jr	nz, loc_8D3B
		call	unk_4D
		jr	loc_8D3C
; ---------------------------------------------------------------------------

loc_8D3B:				; CODE XREF: sub_8D17+1Dj
		ld	(hl), a

loc_8D3C:				; CODE XREF: sub_8D17+22j
		inc	hl
		inc	de
		djnz	loc_8D31
		ret
; End of function sub_8D17


; =============== S U B	R O U T	I N E =======================================


sub_8D41:				; CODE XREF: RAM:8689p
		call	sub_90B5
		ld	hl, 2000h	; VRAM pointer
		ld	bc, 1800h
		call	unk_56
		ret
; End of function sub_8D41


; =============== S U B	R O U T	I N E =======================================

; where	to leave keyboard status on mem

sub_8D4E:				; CODE XREF: RAM:8CA9p
		ld	hl, unk_8D5E
		ld	bc, 900h	; counter and first row

loc_8D54:				; CODE XREF: sub_8D4E+Dj
		ld	a, c
		call	unk_141
		ld	(hl), a
		inc	c
		inc	hl
		djnz	loc_8D54
		ret
; End of function sub_8D4E

; ---------------------------------------------------------------------------
unk_8D5E:	db 0FFh			; DATA XREF: RAM:8673o	RAM:8C26o ...
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
byte_8D68:	db 0			; DATA XREF: RAM:867Ew	sub_8CB9+1Br
word_8D69:	dw 0			; DATA XREF: sub_8D9D+32w sub_8DF6+5o	...
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
byte_8D73:	db 0			; DATA XREF: sub_8D9D+37w
		db    0
		db    0
		db    0
byte_8D77:	db 0			; DATA XREF: RAM:8ED9w
word_8D78:	dw 0			; DATA XREF: sub_8D9D+13w sub_8DF6+Co	...
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
byte_8D82:	db 0			; DATA XREF: sub_8D9D+3Aw
		db    0
		db    0
		db    0
byte_8D86:	db 0			; DATA XREF: RAM:8EDCw
word_8D87:	dw 0			; DATA XREF: sub_8D9D+2Cw sub_8DF6+13o ...
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
byte_8D91:	db 0			; DATA XREF: sub_8D9D+3Dw
		db    0
		db    0
		db    0
byte_8D95:	db 0			; DATA XREF: RAM:8EDFw
byte_8D96:	db 0			; DATA XREF: RAM:loc_866Dr
					; sub_8D9D+40w	...
byte_8D97:	db 0			; DATA XREF: RAM:8F22w	sub_8FE3+5r
word_8D98:	dw 0			; DATA XREF: sub_8E67r	sub_8E86+E5w ...
byte_8D9A:	db 0			; DATA XREF: RAM:8F38w	sub_8FE3+1Dr ...
byte_8D9B:	db 0			; DATA XREF: RAM:8F3Bw	sub_8FE3+2Ar
byte_8D9C:	db 0			; DATA XREF: RAM:8F42w	sub_8FE3+39r

; =============== S U B	R O U T	I N E =======================================


sub_8D9D:				; CODE XREF: RAM:8658p	RAM:875Ep
		push	hl
		pop	ix
		ld	e, (ix+0)
		ld	d, (ix+1)
		add	ix, de
		inc	ix
		inc	ix
		inc	ix
		inc	ix
		ld	(word_8D78), ix
		inc	hl
		inc	hl
		push	hl
		pop	ix
		ld	e, (ix+0)
		ld	d, (ix+1)
		add	ix, de
		inc	ix
		inc	ix
		inc	ix
		inc	ix
		ld	(word_8D87), ix
		inc	hl
		inc	hl
		ld	(word_8D69), hl
		ld	a, 1
		ld	(byte_8D73), a
		ld	(byte_8D82), a
		ld	(byte_8D91), a
		ld	(byte_8D96), a
		ld	a, 7
		ld	c, 0B8h		; PSG data
		call	sub_90B8
		ld	c, 0
		inc	a
		call	sub_90B8
		inc	a
		call	sub_90B8
		inc	a
		call	sub_90B8
		ret
; End of function sub_8D9D


; =============== S U B	R O U T	I N E =======================================


sub_8DF6:				; CODE XREF: RAM:8CACp
		ld	a, (byte_8D96)
		and	a
		ret	z
		ld	ix, word_8D69
		call	sub_8E86
		ld	ix, word_8D78
		call	sub_8E86
		ld	ix, word_8D87
		call	sub_8E86
		call	sub_8FCB
		ld	ix, word_8D69
		sub	a
		bit	2, (ix+9)
		jr	z, loc_8E23
		call	sub_8E67
		jr	loc_8E26
; ---------------------------------------------------------------------------

loc_8E23:				; CODE XREF: sub_8DF6+26j
		call	sub_8E78

loc_8E26:				; CODE XREF: sub_8DF6+2Bj
		ld	a, 8
		ld	c, (ix+0Eh)
		call	sub_90B8
		ld	ix, word_8D78
		ld	a, 2
		bit	2, (ix+9)
		jr	z, loc_8E3F
		call	sub_8E67
		jr	loc_8E42
; ---------------------------------------------------------------------------

loc_8E3F:				; CODE XREF: sub_8DF6+42j
		call	sub_8E78

loc_8E42:				; CODE XREF: sub_8DF6+47j
		ld	a, 9
		ld	c, (ix+0Eh)
		call	sub_90B8
		ld	ix, word_8D87
		ld	a, 4
		bit	2, (ix+9)
		jr	z, loc_8E5B
		call	sub_8E67
		jr	loc_8E5E
; ---------------------------------------------------------------------------

loc_8E5B:				; CODE XREF: sub_8DF6+5Ej
		call	sub_8E78

loc_8E5E:				; CODE XREF: sub_8DF6+63j
		ld	a, 0Ah
		ld	c, (ix+0Eh)
		call	sub_90B8
		ret
; End of function sub_8DF6


; =============== S U B	R O U T	I N E =======================================


sub_8E67:				; CODE XREF: sub_8DF6+28p sub_8DF6+44p ...
		ld	hl, (word_8D98)
		ld	c, l
		call	sub_90B8
		inc	a
		ld	c, h
		call	sub_90B8
		res	2, (ix+9)
		ret
; End of function sub_8E67


; =============== S U B	R O U T	I N E =======================================


sub_8E78:				; CODE XREF: sub_8DF6:loc_8E23p
					; sub_8DF6:loc_8E3Fp ...
		ld	c, (ix+0Bh)
		call	sub_90B8
		inc	a
		ld	c, (ix+0Ch)
		call	sub_90B8
		ret
; End of function sub_8E78


; =============== S U B	R O U T	I N E =======================================


sub_8E86:				; CODE XREF: sub_8DF6+9p sub_8DF6+10p	...

; FUNCTION CHUNK AT 8F57 SIZE 00000031 BYTES

		dec	(ix+0Ah)
		ret	nz
		ld	a, (ix+3)
		and	a
		jr	z, loc_8E98
		dec	(ix+3)
		ld	(ix+0Ah), 0FFh
		ret
; ---------------------------------------------------------------------------

loc_8E98:				; CODE XREF: sub_8E86+8j
		ld	l, (ix+0)
		ld	h, (ix+1)

loc_8E9E:				; CODE XREF: RAM:8EEFj	RAM:loc_8F09j ...
		ld	a, (hl)
		inc	hl
		ld	c, (hl)
		inc	hl
		and	a
		jp	m, loc_8F57
		push	hl
		ld	hl, off_8F8D
		add	a, a
		call	sub_8F88
		ld	a, (hl)
		inc	hl
		ld	h, (hl)
		ld	l, a
		ex	(sp), hl
		ret
; End of function sub_8E86

; ---------------------------------------------------------------------------

loc_8EB4:				; DATA XREF: RAM:off_8F8Do
		ld	(ix+0Ah), c
		ld	(ix+0Eh), 0
		ld	(ix+2),	8
		jp	sub_8F18
; ---------------------------------------------------------------------------

loc_8EC2:				; DATA XREF: RAM:8FBFo
		dec	c
		ld	(ix+3),	c
		ld	(ix+0Eh), 0
		ld	(ix+0Ah), 0FFh
		ld	(ix+2),	8
		jp	sub_8F18
; ---------------------------------------------------------------------------

loc_8ED5:				; DATA XREF: RAM:8FC9o
		sub	a
		ld	(byte_8D96), a
		ld	(byte_8D77), a
		ld	(byte_8D86), a
		ld	(byte_8D95), a
		jp	sub_8F18
; ---------------------------------------------------------------------------

loc_8EE5:				; DATA XREF: RAM:8FAFo
		ld	(ix+4),	l
		ld	(ix+5),	h
		set	7, (ix+9)
		jr	loc_8E9E
; ---------------------------------------------------------------------------

loc_8EF1:				; DATA XREF: RAM:8FADo
		bit	7, (ix+9)
		jr	z, loc_8EFE
		res	7, (ix+9)
		ld	(ix+6),	c

loc_8EFE:				; CODE XREF: RAM:8EF5j
		dec	(ix+6)
		jr	z, loc_8F09
		ld	l, (ix+4)
		ld	h, (ix+5)

loc_8F09:				; CODE XREF: RAM:8F01j
		jp	loc_8E9E
; ---------------------------------------------------------------------------

loc_8F0C:				; DATA XREF: RAM:8F91o
		ld	(ix+7),	c
		jp	loc_8E9E
; ---------------------------------------------------------------------------

loc_8F12:				; DATA XREF: RAM:8FA1o
		ld	(ix+8),	c
		jp	loc_8E9E

; =============== S U B	R O U T	I N E =======================================


sub_8F18:				; CODE XREF: RAM:8EBFj	RAM:8ED2j ...
		ld	(ix+0),	l
		ld	(ix+1),	h
		ret
; End of function sub_8F18

; ---------------------------------------------------------------------------

loc_8F1F:				; DATA XREF: RAM:8F97o
		ld	a, c
		sub	64h
		ld	(byte_8D97), a
		jp	loc_8E9E
; ---------------------------------------------------------------------------

loc_8F28:				; DATA XREF: RAM:8F9Do
		ld	a, c
		and	a
		res	0, (ix+9)
		jr	z, loc_8F34
		set	0, (ix+9)

loc_8F34:				; CODE XREF: RAM:8F2Ej
		jp	loc_8E9E
; ---------------------------------------------------------------------------

loc_8F37:				; DATA XREF: RAM:8F99o
		ld	a, c
		ld	(byte_8D9A), a
		ld	(byte_8D9B), a
		jp	loc_8E9E
; ---------------------------------------------------------------------------

loc_8F41:				; DATA XREF: RAM:8FA7o
		ld	a, c
		ld	(byte_8D9C), a
		jp	loc_8E9E
; ---------------------------------------------------------------------------

loc_8F48:				; DATA XREF: RAM:8FABo
		ld	a, c
		and	a
		res	1, (ix+9)
		jr	z, loc_8F54
		set	1, (ix+9)

loc_8F54:				; CODE XREF: RAM:8F4Ej
		jp	loc_8E9E
; ---------------------------------------------------------------------------
; START	OF FUNCTION CHUNK FOR sub_8E86

loc_8F57:				; CODE XREF: sub_8E86+1Dj
		call	sub_8F18
		add	a, a
		push	hl
		ld	hl, unk_90FF
		call	sub_8F88
		ld	e, (hl)
		inc	hl
		ld	d, (hl)
		pop	hl
		ld	a, c
		cp	0FFh
		jr	nz, loc_8F72
		ld	(word_8D98), de
		jp	loc_8E9E
; ---------------------------------------------------------------------------

loc_8F72:				; CODE XREF: sub_8E86+E3j
		ld	(ix+0Ch), d
		ld	(ix+0Bh), e
		ld	(ix+2),	7
		ld	(ix+0Ah), c
		ld	(ix+0Dh), 0
		ld	(ix+0Eh), 0
		ret
; END OF FUNCTION CHUNK	FOR sub_8E86

; =============== S U B	R O U T	I N E =======================================


sub_8F88:				; CODE XREF: sub_8E86+25p sub_8E86+D9p ...
		add	a, l
		ld	l, a
		ret	nc
		inc	h
		ret
; End of function sub_8F88

; ---------------------------------------------------------------------------
off_8F8D:	dw loc_8EB4		; DATA XREF: sub_8E86+21o
		dw loc_8E9E
		dw loc_8F0C
		dw loc_8E9E
		dw loc_8E9E
		dw loc_8F1F
		dw loc_8F37
		dw loc_8E9E
		dw loc_8F28
		dw loc_8E9E
		dw loc_8F12
		dw loc_8E9E
		dw loc_8E9E
		dw loc_8F41
		dw loc_8E9E
		dw loc_8F48
		dw loc_8EF1
		dw loc_8EE5
		dw loc_8E9E
		dw loc_8E9E
		dw loc_8E9E
		dw loc_8E9E
		dw loc_8E9E
		dw loc_8E9E
		dw loc_8E9E
		dw loc_8EC2
		dw loc_8E9E
		dw loc_8E9E
		dw loc_8E9E
		dw loc_8E9E
		dw loc_8ED5

; =============== S U B	R O U T	I N E =======================================


sub_8FCB:				; CODE XREF: sub_8DF6+1Ap
		ld	d, 0
		ld	ix, word_8D69
		call	sub_8FE3
		ld	ix, word_8D78
		call	sub_8FE3
		ld	ix, word_8D87
		call	sub_8FE3
		ret
; End of function sub_8FCB


; =============== S U B	R O U T	I N E =======================================


sub_8FE3:				; CODE XREF: sub_8FCB+6p sub_8FCB+Dp ...
		bit	3, (ix+2)
		ret	nz
		ld	a, (byte_8D97)
		and	a
		jr	z, loc_8FFA
		cp	(ix+0Ah)
		jr	nz, loc_8FFA
		ld	(ix+2),	0
		jp	loc_907C
; ---------------------------------------------------------------------------

loc_8FFA:				; CODE XREF: sub_8FE3+9j sub_8FE3+Ej
		bit	0, (ix+9)
		jr	z, loc_9013
		ld	a, (byte_8D9A)
		dec	a
		ld	(byte_8D9A), a
		jr	nz, loc_9013
		set	2, (ix+9)
		ld	a, (byte_8D9B)
		ld	(byte_8D9A), a

loc_9013:				; CODE XREF: sub_8FE3+1Bj sub_8FE3+24j
		bit	1, (ix+9)
		jr	z, loc_9025
		ld	hl, (word_8D98)
		ld	a, (byte_8D9C)
		call	sub_8F88
		ld	(word_8D98), hl

loc_9025:				; CODE XREF: sub_8FE3+34j
		bit	2, (ix+2)
		jr	z, loc_904D
		ld	a, (ix+7)
		rra
		rra
		rra
		and	1Eh
		ld	hl, unk_90BF
		call	sub_90A0
		add	hl, de
		ld	a, h
		cp	10h
		jr	nc, loc_9046
		ld	hl, 0F00h
		res	2, (ix+2)

loc_9046:				; CODE XREF: sub_8FE3+5Aj
		ld	(ix+0Eh), h
		ld	(ix+0Dh), l
		ret	nc

loc_904D:				; CODE XREF: sub_8FE3+46j
		bit	1, (ix+2)
		jr	z, loc_907C
		ld	a, (ix+7)
		add	a, a
		and	1Eh
		ld	hl, unk_90DF
		call	sub_90A0
		and	a
		sbc	hl, de
		ld	a, (ix+8)
		rra
		rra
		rra
		rra
		and	0Fh
		cp	h
		jr	nc, loc_9075
		ld	h, a
		ld	l, 0
		res	1, (ix+2)

loc_9075:				; CODE XREF: sub_8FE3+89j
		ld	(ix+0Eh), h
		ld	(ix+0Dh), l
		ret	nc

loc_907C:				; CODE XREF: sub_8FE3+14j sub_8FE3+6Ej
		bit	0, (ix+2)
		ret	nz
		ld	a, (ix+8)
		add	a, a
		and	1Eh
		ld	hl, unk_90DF
		call	sub_90A0
		and	a
		sbc	hl, de
		jr	nc, loc_9099
		ld	hl, 0
		set	3, (ix+2)

loc_9099:				; CODE XREF: sub_8FE3+ADj
		ld	(ix+0Eh), h
		ld	(ix+0Dh), l
		ret
; End of function sub_8FE3


; =============== S U B	R O U T	I N E =======================================


sub_90A0:				; CODE XREF: sub_8FE3+53p sub_8FE3+79p ...
		call	sub_8F88
		ld	a, (hl)
		inc	hl
		ld	h, (hl)
		ld	l, a
		ld	d, (ix+0Eh)
		ld	e, (ix+0Dh)
		ret
; End of function sub_90A0


; =============== S U B	R O U T	I N E =======================================


sub_90AE:				; CODE XREF: RAM:8623p
		ld	b, a
		ld	c, 7
		call	unk_47
		ret
; End of function sub_90AE


; =============== S U B	R O U T	I N E =======================================


sub_90B5:				; CODE XREF: RAM:8626p	RAM:864Ep ...
		EI_M		
		halt
		ret
; End of function sub_90B5


; =============== S U B	R O U T	I N E =======================================


sub_90B8:				; CODE XREF: sub_8D9D+47p sub_8D9D+4Dp ...
		push	de
		ld	e, c
		call	unk_93
		pop	de
		ret
; End of function sub_90B8

; ---------------------------------------------------------------------------
unk_90BF:	db    0			; DATA XREF: sub_8FE3+50o
		db  0Fh
		db    0
		db  0Fh
		db    0
		db  0Fh
		db    0
		db  0Fh
		db    0
		db  0Fh
		db  80h	; Ä
		db    7
		db    0
		db    5
		db 0C0h	; ¿
		db    3
		db    0
		db    3
		db  40h	; @
		db    1
		db  99h	; ô
		db    0
		db  60h	; `
		db    0
		db  4Ch	; L
		db    0
		db  19h
		db    0
		db  0Fh
		db    0
		db    9
		db    0
unk_90DF:	db    0			; DATA XREF: sub_8FE3+76o sub_8FE3+A4o
		db    5
		db    0
		db    5
		db    0
		db    5
		db    0
		db    5
		db    0
		db    5
		db  80h	; Ä
		db    2
		db 0AAh	; ™
		db    1
		db  40h	; @
		db    1
		db    0
		db    1
		db  6Ah	; j
		db    0
		db  33h	; 3
		db    0
		db  20h
		db    0
		db  19h
		db    0
		db    8
		db    0
		db    5
		db    0
		db    3
		db    0
unk_90FF:	db  61h	; a		; DATA XREF: sub_8E86+D6o
		db  19h
		db 0F5h	; ı
		db  17h
		db  9Ch	; ú
		db  16h
		db  57h	; W
		db  15h
		db  25h	; %
		db  14h
		db    3
		db  13h
		db 0F3h	; Û
		db  11h
		db 0F1h	; Ò
		db  10h
		db 0FEh	; ˛
		db  0Fh
		db  18h
		db  0Fh
		db  3Fh	; ?
		db  0Eh
		db  73h	; s
		db  0Dh
		db  39h	; 9
		db  0Dh
		db 0FBh	; ˚
		db  0Bh
		db  4Fh	; O
		db  0Bh
		db 0ACh	; ¨
		db  0Ah
		db  13h
		db  0Ah
		db  82h	; Ç
		db    9
		db 0F9h	; ˘
		db    8
		db  79h	; y
		db    8
		db 0FFh
		db    7
		db  8Bh	; ã
		db    7
		db  20h
		db    7
		db 0B8h	; ∏
		db    6
		db  59h	; Y
		db    6
		db 0FDh	; ˝
		db    5
		db 0A7h	; ß
		db    5
		db  57h	; W
		db    5
		db    9
		db    5
		db 0C1h	; ¡
		db    4
		db  7Dh	; }
		db    4
		db  3Dh	; =
		db    4
		db 0FFh
		db    3
		db 0C6h	; ∆
		db    3
		db  8Fh	; è
		db    3
		db  5Ch	; \
		db    3
		db  2Ch	; ,
		db    3
		db 0FFh
		db    2
		db 0D4h	; ‘
		db    2
		db 0ABh	; ´
		db    2
		db  84h	; Ñ
		db    2
		db  61h	; a
		db    2
		db  3Fh	; ?
		db    2
		db  1Eh
		db    2
		db    0
		db    2
		db 0E3h	; „
		db    1
		db 0C8h	; »
		db    1
		db 0AEh	; Æ
		db    1
		db  96h	; ñ
		db    1
		db  7Eh	; ~
		db    1
		db  6Ah	; j
		db    1
		db  56h	; V
		db    1
		db  43h	; C
		db    1
		db  30h	; 0
		db    1
		db  1Fh
		db    1
		db  0Eh
		db    1
		db 0FFh
		db    0
		db 0F1h	; Ò
		db    0
		db 0E4h	; ‰
		db    0
		db 0D8h	; ÿ
		db    0
		db 0CAh	;  
		db    0
		db 0C0h	; ¿
		db    0
		db 0B4h	; ¥
		db    0
		db 0AAh	; ™
		db    0
		db 0A1h	; °
		db    0
		db  97h	; ó
		db    0
		db  8Fh	; è
		db    0
		db  88h	; à
		db    0
		db  7Fh	; 
		db    0
		db  79h	; y
		db    0
		db  72h	; r
		db    0
		db  6Bh	; k
		db    0
		db  66h	; f
		db    0
		db  5Fh	; _
		db    0
		db  5Ah	; Z
		db    0
		db  55h	; U
		db    0
		db  50h	; P
		db    0
		db  4Ch	; L
		db    0
		db  47h	; G
		db    0
		db  44h	; D
		db    0
		db  41h	; A
		db    0
		db  3Dh	; =
		db    0
		db  3Ah	; :
		db    0
		db  36h	; 6
		db    0
		db  33h	; 3
		db    0
		db  30h	; 0
		db    0
		db  2Eh	; .
		db    0
		db  2Ah	; *
		db    0
		db  29h	; )
		db    0
		db  25h	; %
		db    0
		db  24h	; $
		db    0
		db  22h	; "
		db    0
		db  20h
		db    0
		db  1Eh
		db    0
		db  1Dh
		db    0
		db  1Bh
		db    0
unk_91BF:	db  3Ah	; :		; DATA XREF: RAM:8655o	RAM:875Bo
		db    0
		db  7Ah	; z
		db    0
		db    1
		db  0Fh
		db    0
		db    1
		db    3
		db  41h	; A
		db    2
		db  18h
		db  0Ah
		db 0BCh	; º
		db    5
		db  68h	; h
		db    4
		db    8
		db  11h
		db    0
		db  93h	; ì
		db    8
		db  96h	; ñ
		db    8
		db  98h	; ò
		db    8
		db  98h	; ò
		db    8
		db  96h	; ñ
		db    8
		db  98h	; ò
		db  10h
		db  98h	; ò
		db    8
		db  10h
		db  0Ah
		db  11h
		db    0
		db  93h	; ì
		db    8
		db  96h	; ñ
		db    8
		db  98h	; ò
		db    8
		db  98h	; ò
		db    8
		db  96h	; ñ
		db    8
		db  98h	; ò
		db  10h
		db  98h	; ò
		db    8
		db  1Bh
		db 0FDh	; ˝
		db  10h
		db    4
		db    0
		db    1
		db    0
		db    1
		db  1Eh
		db    1
		db    0
		db    1
		db    3
		db  41h	; A
		db    4
		db    8
		db    2
		db  35h	; 5
		db  0Bh
		db  1Eh
		db  0Ah
		db 0D3h	; ”
		db    0
		db    8
		db  11h
		db    0
		db 0AEh	; Æ
		db    8
		db 0B0h	; ∞
		db    8
		db 0A9h	; ©
		db    8
		db 0ABh	; ´
		db    8
		db 0A4h	; §
		db  10h
		db 0A4h	; §
		db  10h
		db  10h
		db    3
		db    0
		db  20h
		db 0ABh	; ´
		db    8
		db 0B0h	; ∞
		db    8
		db 0B7h	; ∑
		db    8
		db 0B5h	; µ
		db  28h	; (
		db 0B5h	; µ
		db  10h
		db 0B7h	; ∑
		db  48h	; H
		db 0BAh	; ∫
		db  28h	; (
		db 0BAh	; ∫
		db  10h
		db 0BCh	; º
		db  48h	; H
		db 0BEh	; æ
		db  28h	; (
		db 0BEh	; æ
		db  10h
		db 0BFh	; ø
		db  50h	; P
		db  11h
		db    1
		db    0
		db 0FEh	; ˛
		db  10h
		db 0FFh
		db    0
		db    1
		db    0
		db    1
		db    3
		db  41h	; A
		db    2
		db  35h	; 5
		db  0Ah
		db 0C3h	; √
		db    4
		db    8
		db  11h
		db    0
		db  93h	; ì
		db    8
		db  96h	; ñ
		db    8
		db  98h	; ò
		db    8
		db  98h	; ò
		db    8
		db  96h	; ñ
		db    8
		db  98h	; ò
		db  10h
		db  98h	; ò
		db    8
		db  10h
		db    3
		db  93h	; ì
		db    8
		db  96h	; ñ
		db    8
		db  98h	; ò
		db    8
		db  98h	; ò
		db    8
		db 0B0h	; ∞
		db 0FFh
		db  96h	; ñ
		db    8
		db 0A7h	; ß
		db    8
		db 0ABh	; ´
		db    8
		db 0B3h	; ≥
		db    8
		db 0B2h	; ≤
		db  28h	; (
		db 0B2h	; ≤
		db  10h
		db 0B3h	; ≥
		db  10h
		db    3
		db  11h
		db    2
		db  1Fh
		db  0Dh
		db  14h
		db  0Fh
		db    1
		db    8
		db    1
		db    6
		db    3
		db 0B3h	; ≥
		db  38h	; 8
		db    8
		db    0
		db  0Fh
		db    0
		db    3
		db  41h	; A
		db    2
		db  35h	; 5
		db 0B6h	; ∂
		db  28h	; (
		db 0B6h	; ∂
		db  10h
		db 0B8h	; ∏
		db  48h	; H
		db 0BAh	; ∫
		db  28h	; (
		db 0BAh	; ∫
		db  10h
		db 0BBh	; ª
		db  50h	; P
		db  11h
		db    1
		db    0
		db 0FEh	; ˛
		db  10h
		db 0FFh
		db    0
		db    1
		db 0CDh	; Õ
		db 0B5h	; µ
		db  90h	; ê
; ---------------------------------------------------------------------------
		ld	hl, 1800h	; ?????????? where is used?!!
		ld	bc, 1800h
		ld	a, 11h
		call	unk_56
		ret

; =============== S U B	R O U T	I N E =======================================


sub_92AA:				; CODE XREF: RAM:864Bp	RAM:86A8p
		push	hl
		ld	de, 4000h
		and	a
		sbc	hl, de
		ld	(word_9A6B), hl
		pop	de
		push	de
		ld	b, 20h
		ld	c, 18h
		ld	hl, 0

loc_92BD:				; CODE XREF: sub_92AA+34j
		push	bc
		push	de

loc_92BF:				; CODE XREF: sub_92AA+28j
		push	de
		push	bc
		ld	b, 8

loc_92C3:				; CODE XREF: sub_92AA+23j
		ld	a, (de)
		push	bc
		call	unk_4D
		pop	bc
		inc	hl
		call	sub_932F
		djnz	loc_92C3
		pop	bc
		pop	de
		inc	de
		djnz	loc_92BF
		pop	de
		ld	b, 8

loc_92D7:				; CODE XREF: sub_92AA+30j
		call	sub_932F
		djnz	loc_92D7
		pop	bc
		dec	c
		jr	nz, loc_92BD
		pop	de
		ld	ix, 1800h
		add	ix, de
		ld	de, 300h
		ld	hl, 2000h

loc_92ED:				; CODE XREF: sub_92AA+4Ej
		ld	a, (ix+0)
		call	sub_92FB
		dec	de
		inc	ix
		ld	a, d
		or	e
		jr	nz, loc_92ED
		ret
; End of function sub_92AA


; =============== S U B	R O U T	I N E =======================================


sub_92FB:				; CODE XREF: sub_92AA+46p
		push	bc
		push	de
		push	hl
		ld	c, a
		and	7
		call	sub_9326
		ld	b, (hl)
		ld	a, c
		rrca
		rrca
		rrca
		and	7
		call	sub_9326
		ld	a, (hl)
		rrca
		rrca
		rrca
		rrca
		or	b
		rlca
		rlca
		rlca
		rlca
		pop	hl
		ld	bc, 8
		call	unk_56
		ld	de, 8
		add	hl, de
		pop	de
		pop	bc
		ret
; End of function sub_92FB


; =============== S U B	R O U T	I N E =======================================


sub_9326:				; CODE XREF: sub_92FB+6p sub_92FB+10p
		ld	hl, unk_933F
		add	a, l
		ld	l, a
		jr	nc, locret_932E
		inc	h

locret_932E:				; CODE XREF: sub_9326+5j
		ret
; End of function sub_9326


; =============== S U B	R O U T	I N E =======================================


sub_932F:				; CODE XREF: sub_92AA+20p
					; sub_92AA:loc_92D7p
		push	hl
		ex	de, hl
		ld	de, (word_9A6B)
		and	a
		sbc	hl, de
		call	sub_8C68
		add	hl, de
		ex	de, hl
		pop	hl
		ret
; End of function sub_932F

; ---------------------------------------------------------------------------
unk_933F:	db    1			; DATA XREF: sub_9326o
		db    4
		db    8
		db  0Dh
		db    2
		db    7
		db  0Ah
byte_9346:	db 0Eh			; DATA XREF: RAM:86A2w
unk_9347:	db  50h	; P		; DATA XREF: sub_8AD8o
		db    9
		db  51h	; Q
		db    9
		db  52h	; R
		db    9
		db  53h	; S
		db    9
		db  54h	; T
		db    9
		db  55h	; U
		db    9
		db  56h	; V
		db    9
		db  57h	; W
		db    9
		db  50h	; P
		db  0Ah
		db  51h	; Q
		db  0Ah
		db  52h	; R
		db  0Ah
		db  53h	; S
		db  0Ah
		db  54h	; T
		db  0Ah
		db  55h	; U
		db  0Ah
		db  56h	; V
		db  0Ah
		db  57h	; W
		db  0Ah
		db  50h	; P
		db  0Bh
		db  51h	; Q
		db  0Bh
		db  52h	; R
		db  0Bh
		db  53h	; S
		db  0Bh
		db  54h	; T
		db  0Bh
		db  55h	; U
		db  0Bh
		db  56h	; V
		db  0Bh
		db  57h	; W
		db  0Bh
unk_9377:	db  50h	; P		; DATA XREF: sub_8AE4o
		db  0Ch
		db  51h	; Q
		db  0Ch
		db  52h	; R
		db  0Ch
		db  53h	; S
		db  0Ch
		db  54h	; T
		db  0Ch
		db  55h	; U
		db  0Ch
		db  56h	; V
		db  0Ch
		db  57h	; W
		db  0Ch
		db  50h	; P
		db  0Dh
		db  51h	; Q
		db  0Dh
		db  52h	; R
		db  0Dh
		db  53h	; S
		db  0Dh
		db  54h	; T
		db  0Dh
		db  55h	; U
		db  0Dh
		db  56h	; V
		db  0Dh
		db  57h	; W
		db  0Dh
		db  50h	; P
		db  0Eh
		db  51h	; Q
		db  0Eh
		db  52h	; R
		db  0Eh
		db  53h	; S
		db  0Eh
		db  54h	; T
		db  0Eh
		db  55h	; U
		db  0Eh
		db  56h	; V
		db  0Eh
		db  57h	; W
		db  0Eh
off_93A7:	dw unk_9EEE		; DATA XREF: sub_8AD8+3o
		dw unk_9EEF
		dw unk_9EF0
		dw unk_9EF1
		dw unk_9EF2
		dw unk_9EF3
		dw unk_9EF4
		dw unk_9EF5
		dw unk_9F4E
		dw unk_9F4F
		dw unk_9F50
		dw unk_9F51
		dw unk_9F52
		dw unk_9F53
		dw unk_9F54
		dw unk_9F55
		dw unk_9FAE
		dw unk_9FAF
		dw unk_9FB0
		dw unk_9FB1
		dw unk_9FB2
		dw unk_9FB3
		dw unk_9FB4
		dw unk_9FB5
off_93D7:	dw unk_A00E		; DATA XREF: sub_8AE4+3o
		dw unk_A00F
		dw unk_A010
		dw unk_A011
		dw unk_A012
		dw unk_A013
		dw unk_A014
		dw unk_A015
		dw unk_A06E
		dw unk_A06F
		dw unk_A070
		dw unk_A071
		dw unk_A072
		dw unk_A073
		dw unk_A074
		dw unk_A075
		dw unk_A0CE
		dw unk_A0CF
		dw unk_A0D0
		dw unk_A0D1
		dw unk_A0D2
		dw unk_A0D3
		dw unk_A0D4
		dw unk_A0D5
word_9407:	dw 0			; DATA XREF: RAM:8645w	sub_8763o ...
		db    0
		db  0Bh
		db    0
		db  10h
		db    4
		db  0Bh
		db  10h
		db    0
		db    8
		db  0Bh
		db  10h
		db  10h
		db  0Ch
		db  0Bh
		db    0
		db    0
		db  10h
		db    1
		db    0
		db  10h
		db  14h
		db    1
		db  10h
		db    0
		db  18h
		db    1
		db  10h
		db  10h
		db  1Ch
		db    1
unk_9427:	db    0			; DATA XREF: sub_8807+10o
		db    0
		db    0
		db 0FFh
		db    1
		db 0FFh
		db    1
		db    0
		db    1
		db    1
		db    0
		db    1
		db 0FFh
		db    1
		db 0FFh
		db    0
		db 0FFh
		db 0FFh
byte_9439:	db 0			; DATA XREF: sub_889B+8r sub_88B7+8r ...
byte_943A:	db 0			; DATA XREF: sub_889B:loc_88A8r
					; sub_88B7:loc_88C4r ...
unk_943B:	db  20h			; DATA XREF: RAM:868Co
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  61h	; a
		db  62h	; b
		db  63h	; c
		db  64h	; d
		db  65h	; e
		db  66h	; f
		db  67h	; g
		db  68h	; h
		db  69h	; i
		db  6Ah	; j
		db  6Bh	; k
		db  6Ch	; l
		db  6Dh	; m
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db 0A0h	; †
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  6Eh	; n
		db  6Fh	; o
		db  70h	; p
		db  71h	; q
		db  72h	; r
		db  73h	; s
		db  74h	; t
		db  75h	; u
		db  76h	; v
		db  77h	; w
		db  78h	; x
		db  79h	; y
		db  7Ah	; z
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  7Bh	; {
		db  20h
		db  20h
		db  7Ch	; |
		db  7Dh	; }
		db  20h
		db  20h
		db  20h
		db  20h
		db  7Eh	; ~
		db  7Fh	; 
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db 0C0h	; ¿
		db  20h
		db  20h
		db  20h
		db  20h
		db  50h	; P
		db  52h	; R
		db  4Fh	; O
		db  47h	; G
		db  52h	; R
		db  41h	; A
		db  4Dh	; M
		db  4Dh	; M
		db  45h	; E
		db  44h	; D
		db  20h
		db  46h	; F
		db  4Fh	; O
		db  52h	; R
		db  20h
		db  55h	; U
		db  53h	; S
		db  20h
		db  47h	; G
		db  4Fh	; O
		db  4Ch	; L
		db  44h	; D
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  70h	; p
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  42h	; B
		db  59h	; Y
		db  20h
		db  47h	; G
		db  52h	; R
		db  45h	; E
		db  4Dh	; M
		db  4Ch	; L
		db  49h	; I
		db  4Eh	; N
		db  20h
		db  47h	; G
		db  52h	; R
		db  41h	; A
		db  50h	; P
		db  48h	; H
		db  49h	; I
		db  43h	; C
		db  53h	; S
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  70h	; p
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db    0
		db  47h	; G
		db  41h	; A
		db  4Dh	; M
		db  45h	; E
		db  20h
		db  50h	; P
		db  52h	; R
		db  4Fh	; O
		db  47h	; G
		db  52h	; R
		db  41h	; A
		db  4Dh	; M
		db  4Dh	; M
		db  45h	; E
		db  52h	; R
		db  3Ah	; :
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db 0A0h	; †
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  54h	; T
		db  4Fh	; O
		db  4Eh	; N
		db  59h	; Y
		db  20h
		db  50h	; P
		db  4Fh	; O
		db  52h	; R
		db  54h	; T
		db  45h	; E
		db  52h	; R
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  47h	; G
		db  52h	; R
		db  41h	; A
		db  50h	; P
		db  48h	; H
		db  49h	; I
		db  43h	; C
		db  53h	; S
		db  3Ah	; :
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db 0A0h	; †
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  4Bh	; K
		db  45h	; E
		db  56h	; V
		db  49h	; I
		db  4Eh	; N
		db  20h
		db  42h	; B
		db  55h	; U
		db  4Ch	; L
		db  4Dh	; M
		db  45h	; E
		db  52h	; R
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  53h	; S
		db  4Fh	; O
		db  55h	; U
		db  4Eh	; N
		db  44h	; D
		db  20h
		db  26h	; &
		db  20h
		db  41h	; A
		db  44h	; D
		db  44h	; D
		db  49h	; I
		db  54h	; T
		db  49h	; I
		db  4Fh	; O
		db  4Eh	; N
		db  41h	; A
		db  4Ch	; L
		db  20h
		db  50h	; P
		db  52h	; R
		db  4Fh	; O
		db  47h	; G
		db  52h	; R
		db  41h	; A
		db  4Dh	; M
		db  4Dh	; M
		db  49h	; I
		db  4Eh	; N
		db  47h	; G
		db  3Ah	; :
		db  20h
		db 0A0h	; †
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  42h	; B
		db  49h	; I
		db  4Ch	; L
		db  4Ch	; L
		db  20h
		db  41h	; A
		db  4Ch	; L
		db  4Ch	; L
		db  45h	; E
		db  4Eh	; N
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  4Dh	; M
		db  4Fh	; O
		db  52h	; R
		db  41h	; A
		db  4Ch	; L
		db  20h
		db  53h	; S
		db  55h	; U
		db  50h	; P
		db  50h	; P
		db  4Fh	; O
		db  52h	; R
		db  54h	; T
		db  3Ah	; :
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db 0A0h	; †
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  42h	; B
		db  4Fh	; O
		db  42h	; B
		db  20h
		db  41h	; A
		db  52h	; R
		db  4Dh	; M
		db  4Fh	; O
		db  55h	; U
		db  52h	; R
		db  20h
		db  26h	; &
		db  20h
		db  53h	; S
		db  54h	; T
		db  55h	; U
		db  20h
		db  47h	; G
		db  52h	; R
		db  45h	; E
		db  47h	; G
		db  47h	; G
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  4Dh	; M
		db  55h	; U
		db  53h	; S
		db  49h	; I
		db  43h	; C
		db  3Ah	; :
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db 0A0h	; †
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  42h	; B
		db  45h	; E
		db  4Eh	; N
		db  20h
		db  44h	; D
		db  41h	; A
		db  47h	; G
		db  4Ch	; L
		db  49h	; I
		db  53h	; S
		db  48h	; H
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db    0
		db  53h	; S
		db  50h	; P
		db  45h	; E
		db  43h	; C
		db  49h	; I
		db  41h	; A
		db  4Ch	; L
		db  20h
		db  54h	; T
		db  48h	; H
		db  41h	; A
		db  4Eh	; N
		db  4Bh	; K
		db  53h	; S
		db  20h
		db  54h	; T
		db  4Fh	; O
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db 0A0h	; †
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  45h	; E
		db  44h	; D
		db  20h
		db  4Ch	; L
		db  4Fh	; O
		db  47h	; G
		db  47h	; G
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db    0
		db  20h
		db  20h
		db  20h
		db  20h
		db  50h	; P
		db  52h	; R
		db  45h	; E
		db  53h	; S
		db  53h	; S
		db  20h
		db  53h	; S
		db  50h	; P
		db  41h	; A
		db  43h	; C
		db  45h	; E
		db  20h
		db  54h	; T
		db  4Fh	; O
		db  20h
		db  43h	; C
		db  4Fh	; O
		db  4Eh	; N
		db  54h	; T
		db  49h	; I
		db  4Eh	; N
		db  55h	; U
		db  45h	; E
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db 0E0h	; ‡
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db    0
		db  20h
		db  43h	; C
		db  4Fh	; O
		db  50h	; P
		db  59h	; Y
		db  52h	; R
		db  49h	; I
		db  47h	; G
		db  48h	; H
		db  54h	; T
		db  20h
		db  31h	; 1
		db  39h	; 9
		db  38h	; 8
		db  35h	; 5
		db  20h
		db  41h	; A
		db  54h	; T
		db  41h	; A
		db  52h	; R
		db  49h	; I
		db  20h
		db  47h	; G
		db  41h	; A
		db  4Dh	; M
		db  45h	; E
		db  53h	; S
		db  20h
		db  4Ch	; L
		db  54h	; T
		db  44h	; D
		db  20h
		db  80h	; Ä
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db    0
unk_9753:	db  20h			; DATA XREF: RAM:8696o
		db  80h	; Ä
		db  81h	; Å
		db  82h	; Ç
		db  83h	; É
		db  20h
		db  20h
		db  20h
		db  20h
		db  61h	; a
		db  62h	; b
		db  63h	; c
		db  64h	; d
		db  65h	; e
		db  66h	; f
		db  67h	; g
		db  68h	; h
		db  69h	; i
		db  6Ah	; j
		db  6Bh	; k
		db  6Ch	; l
		db  6Dh	; m
		db  20h
		db  20h
		db  20h
		db  20h
		db  80h	; Ä
		db  81h	; Å
		db  82h	; Ç
		db  83h	; É
		db  20h
		db  20h
		db 0A0h	; †
		db  20h
		db  84h	; Ñ
		db  85h	; Ö
		db  86h	; Ü
		db  87h	; á
		db  20h
		db  20h
		db  20h
		db  20h
		db  6Eh	; n
		db  6Fh	; o
		db  70h	; p
		db  71h	; q
		db  72h	; r
		db  73h	; s
		db  74h	; t
		db  75h	; u
		db  76h	; v
		db  77h	; w
		db  78h	; x
		db  79h	; y
		db  7Ah	; z
		db  20h
		db  20h
		db  20h
		db  20h
		db  84h	; Ñ
		db  85h	; Ö
		db  86h	; Ü
		db  87h	; á
		db  20h
		db  20h
		db 0A0h	; †
		db  20h
		db  88h	; à
		db  89h	; â
		db  8Ah	; ä
		db  8Bh	; ã
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  7Bh	; {
		db  20h
		db  20h
		db  7Ch	; |
		db  7Dh	; }
		db  20h
		db  20h
		db  20h
		db  20h
		db  7Eh	; ~
		db  7Fh	; 
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  88h	; à
		db  89h	; â
		db  8Ah	; ä
		db  8Bh	; ã
		db  20h
		db  20h
		db 0A0h	; †
		db  20h
		db  8Ch	; å
		db  8Dh	; ç
		db  8Eh	; é
		db  8Fh	; è
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  8Ch	; å
		db  8Dh	; ç
		db  8Eh	; é
		db  8Fh	; è
		db  20h
		db  20h
		db 0A0h	; †
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  43h	; C
		db  4Fh	; O
		db  4Eh	; N
		db  54h	; T
		db  52h	; R
		db  4Fh	; O
		db  4Ch	; L
		db  53h	; S
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db 0A0h	; †
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db 0A0h	; †
		db  20h
		db  20h
		db  20h
		db  50h	; P
		db  4Ch	; L
		db  41h	; A
		db  59h	; Y
		db  45h	; E
		db  52h	; R
		db  20h
		db  20h
		db  20h
		db  31h	; 1
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  50h	; P
		db  4Ch	; L
		db  41h	; A
		db  59h	; Y
		db  45h	; E
		db  52h	; R
		db  20h
		db  20h
		db  20h
		db  32h	; 2
		db  20h
		db  20h
		db  20h
		db 0A0h	; †
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db    0
		db  20h
		db  20h
		db  20h
		db  4Ah	; J
		db  4Fh	; O
		db  59h	; Y
		db  53h	; S
		db  54h	; T
		db  49h	; I
		db  43h	; C
		db  4Bh	; K
		db  20h
		db  31h	; 1
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  4Ah	; J
		db  4Fh	; O
		db  59h	; Y
		db  53h	; S
		db  54h	; T
		db  49h	; I
		db  43h	; C
		db  4Bh	; K
		db  20h
		db  32h	; 2
		db  20h
		db  20h
		db  20h
		db 0A0h	; †
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db    0
		db  20h
		db  4Dh	; M
		db  41h	; A
		db  47h	; G
		db  49h	; I
		db  43h	; C
		db  2Eh	; .
		db  2Eh	; .
		db  53h	; S
		db  50h	; P
		db  41h	; A
		db  43h	; C
		db  45h	; E
		db  20h
		db  20h
		db  20h
		db  20h
		db  4Dh	; M
		db  41h	; A
		db  47h	; G
		db  49h	; I
		db  43h	; C
		db  2Eh	; .
		db  2Eh	; .
		db  43h	; C
		db  55h	; U
		db  52h	; R
		db  53h	; S
		db  4Fh	; O
		db  52h	; R
		db  20h
		db  20h
		db 0A0h	; †
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  42h	; B
		db  41h	; A
		db  52h	; R
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  4Bh	; K
		db  45h	; E
		db  59h	; Y
		db  53h	; S
		db  20h
		db  20h
		db  20h
		db    0
		db  20h
		db  20h
		db  20h
		db  50h	; P
		db  41h	; A
		db  55h	; U
		db  53h	; S
		db  45h	; E
		db  3Ah	; :
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  50h	; P
		db  20h
		db  28h	; (
		db  45h	; E
		db  58h	; X
		db  43h	; C
		db  45h	; E
		db  50h	; P
		db  54h	; T
		db  20h
		db  49h	; I
		db  4Eh	; N
		db  20h
		db  54h	; T
		db  52h	; R
		db  45h	; E
		db  41h	; A
		db  53h	; S
		db  55h	; U
		db  52h	; R
		db  45h	; E
		db  20h
		db  52h	; R
		db  4Fh	; O
		db  4Fh	; O
		db  4Dh	; M
		db  53h	; S
		db  29h	; )
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db    0
		db  20h
		db  20h
		db  20h
		db  48h	; H
		db  49h	; I
		db  47h	; G
		db  48h	; H
		db  20h
		db  53h	; S
		db  43h	; C
		db  4Fh	; O
		db  52h	; R
		db  45h	; E
		db  3Ah	; :
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  55h	; U
		db  50h	; P
		db  20h
		db  26h	; &
		db  20h
		db  44h	; D
		db  4Fh	; O
		db  57h	; W
		db  4Eh	; N
		db  20h
		db  43h	; C
		db  48h	; H
		db  41h	; A
		db  4Eh	; N
		db  47h	; G
		db  45h	; E
		db  53h	; S
		db  20h
		db  4Ch	; L
		db  45h	; E
		db  54h	; T
		db  54h	; T
		db  45h	; E
		db  52h	; R
		db  2Ch	; ,
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  4Ch	; L
		db  45h	; E
		db  46h	; F
		db  54h	; T
		db  20h
		db  26h	; &
		db  20h
		db  52h	; R
		db  49h	; I
		db  47h	; G
		db  48h	; H
		db  54h	; T
		db  20h
		db  4Dh	; M
		db  4Fh	; O
		db  56h	; V
		db  45h	; E
		db  53h	; S
		db  20h
		db  43h	; C
		db  55h	; U
		db  52h	; R
		db  53h	; S
		db  4Fh	; O
		db  52h	; R
		db  2Ch	; ,
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  4Dh	; M
		db  41h	; A
		db  47h	; G
		db  49h	; I
		db  43h	; C
		db  20h
		db  42h	; B
		db  55h	; U
		db  54h	; T
		db  54h	; T
		db  4Fh	; O
		db  4Eh	; N
		db  20h
		db  53h	; S
		db  45h	; E
		db  54h	; T
		db  53h	; S
		db  20h
		db  4Eh	; N
		db  41h	; A
		db  4Dh	; M
		db  45h	; E
		db  2Eh	; .
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  49h	; I
		db  46h	; F
		db  20h
		db  44h	; D
		db  55h	; U
		db  52h	; R
		db  49h	; I
		db  4Eh	; N
		db  47h	; G
		db  20h
		db  50h	; P
		db  4Ch	; L
		db  41h	; A
		db  59h	; Y
		db  20h
		db  54h	; T
		db  48h	; H
		db  45h	; E
		db  20h
		db  54h	; T
		db  41h	; A
		db  50h	; P
		db  45h	; E
		db  20h
		db  45h	; E
		db  4Eh	; N
		db  44h	; D
		db  53h	; S
		db  20h
		db  20h
		db  80h	; Ä
		db  20h
		db  20h
		db  52h	; R
		db  45h	; E
		db  57h	; W
		db  49h	; I
		db  4Eh	; N
		db  44h	; D
		db  20h
		db  46h	; F
		db  55h	; U
		db  4Ch	; L
		db  4Ch	; L
		db  59h	; Y
		db  20h
		db  41h	; A
		db  4Eh	; N
		db  44h	; D
		db  20h
		db  50h	; P
		db  52h	; R
		db  45h	; E
		db  53h	; S
		db  53h	; S
		db  20h
		db  50h	; P
		db  4Ch	; L
		db  41h	; A
		db  59h	; Y
		db  20h
		db  20h
		db  20h
		db  80h	; Ä
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  46h	; F
		db  4Fh	; O
		db  52h	; R
		db  20h
		db  4Dh	; M
		db  4Fh	; O
		db  52h	; R
		db  45h	; E
		db  20h
		db  4Ch	; L
		db  45h	; E
		db  56h	; V
		db  45h	; E
		db  4Ch	; L
		db  53h	; S
		db  2Eh	; .
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  80h	; Ä
		db  20h
		db  20h
		db  20h
		db  20h
		db  50h	; P
		db  52h	; R
		db  45h	; E
		db  53h	; S
		db  53h	; S
		db  20h
		db  53h	; S
		db  50h	; P
		db  41h	; A
		db  43h	; C
		db  45h	; E
		db  20h
		db  54h	; T
		db  4Fh	; O
		db  20h
		db  43h	; C
		db  4Fh	; O
		db  4Eh	; N
		db  54h	; T
		db  49h	; I
		db  4Eh	; N
		db  55h	; U
		db  45h	; E
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db 0E0h	; ‡
word_9A6B:	dw 0			; DATA XREF: sub_92AA+7w sub_932F+2r
byte_9A6D:	db 0			; DATA XREF: sub_8785+3w sub_8798r
unk_9A6E:	db    0			; DATA XREF: sub_8A5A+3o RAM:8A82o
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
unk_9E8E:	db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
unk_9EEE:	db    0			; DATA XREF: sub_88FBo	sub_8970o ...
unk_9EEF:	db    0			; DATA XREF: RAM:93A9o
unk_9EF0:	db    0			; DATA XREF: RAM:93ABo
unk_9EF1:	db    0			; DATA XREF: RAM:93ADo
unk_9EF2:	db    0			; DATA XREF: RAM:93AFo
unk_9EF3:	db    0			; DATA XREF: RAM:93B1o
unk_9EF4:	db    0			; DATA XREF: RAM:93B3o
unk_9EF5:	db    0			; DATA XREF: RAM:93B5o
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
unk_9F4E:	db    0			; DATA XREF: sub_88FB+15o
					; sub_8970:loc_8985o ...
unk_9F4F:	db    0			; DATA XREF: RAM:93B9o
unk_9F50:	db    0			; DATA XREF: RAM:93BBo
unk_9F51:	db    0			; DATA XREF: RAM:93BDo
unk_9F52:	db    0			; DATA XREF: RAM:93BFo
unk_9F53:	db    0			; DATA XREF: RAM:93C1o
unk_9F54:	db    0			; DATA XREF: RAM:93C3o
unk_9F55:	db    0			; DATA XREF: RAM:93C5o
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
unk_9FAE:	db    0			; DATA XREF: sub_88FB:loc_8923o
					; sub_8970:loc_8998o ...
unk_9FAF:	db    0			; DATA XREF: RAM:93C9o
unk_9FB0:	db    0			; DATA XREF: RAM:93CBo
unk_9FB1:	db    0			; DATA XREF: RAM:93CDo
unk_9FB2:	db    0			; DATA XREF: RAM:93CFo
unk_9FB3:	db    0			; DATA XREF: RAM:93D1o
unk_9FB4:	db    0			; DATA XREF: RAM:93D3o
unk_9FB5:	db    0			; DATA XREF: RAM:93D5o
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
unk_A00E:	db    0			; DATA XREF: sub_88FB+3Bo sub_8970+3Bo ...
unk_A00F:	db    0			; DATA XREF: RAM:93D9o
unk_A010:	db    0			; DATA XREF: RAM:93DBo
unk_A011:	db    0			; DATA XREF: RAM:93DDo
unk_A012:	db    0			; DATA XREF: RAM:93DFo
unk_A013:	db    0			; DATA XREF: RAM:93E1o
unk_A014:	db    0			; DATA XREF: RAM:93E3o
unk_A015:	db    0			; DATA XREF: RAM:93E5o
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
unk_A06E:	db    0			; DATA XREF: sub_88FB:loc_8949o
					; sub_8970:loc_89BEo ...
unk_A06F:	db    0			; DATA XREF: RAM:93E9o
unk_A070:	db    0			; DATA XREF: RAM:93EBo
unk_A071:	db    0			; DATA XREF: RAM:93EDo
unk_A072:	db    0			; DATA XREF: RAM:93EFo
unk_A073:	db    0			; DATA XREF: RAM:93F1o
unk_A074:	db    0			; DATA XREF: RAM:93F3o
unk_A075:	db    0			; DATA XREF: RAM:93F5o
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
unk_A0CE:	db    0			; DATA XREF: sub_88FB:loc_895Co
					; sub_8970:loc_89D1o ...
unk_A0CF:	db    0			; DATA XREF: RAM:93F9o
unk_A0D0:	db    0			; DATA XREF: RAM:93FBo
unk_A0D1:	db    0			; DATA XREF: RAM:93FDo
unk_A0D2:	db    0			; DATA XREF: RAM:93FFo
unk_A0D3:	db    0			; DATA XREF: RAM:9401o
unk_A0D4:	db    0			; DATA XREF: RAM:9403o
unk_A0D5:	db    0			; DATA XREF: RAM:9405o
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
unk_A100:	db    0			; DATA XREF: sub_8D17+8o
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  18h
		db  18h
		db  18h
		db  18h
		db    0
		db  18h
		db  18h
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Ch	; <
		db  66h	; f
		db  3Ch	; <
		db  18h
		db  1Eh
		db  18h
		db  1Eh
		db    0
		db  18h
		db  18h
		db  18h
		db  34h	; 4
		db  7Ah	; z
		db  7Ah	; z
		db  34h	; 4
		db    0
		db    6
		db  0Ch
		db  18h
		db 0F0h	; 
		db  70h	; p
		db  58h	; X
		db  80h	; Ä
		db    0
		db  1Ch
		db  36h	; 6
		db  1Ch
		db  38h	; 8
		db  6Fh	; o
		db  66h	; f
		db  3Bh	; ;
		db  2Ah	; *
		db 0AAh	; ™
		db 0A9h	; ©
		db 0B9h	; π
		db 0E7h	; Á
		db 0DEh	; ﬁ
		db 0FCh	; ¸
		db  78h	; x
		db    0
		db  0Eh
		db  1Ch
		db  18h
		db  18h
		db  18h
		db  1Ch
		db  0Eh
		db    0
		db  70h	; p
		db  38h	; 8
		db  18h
		db  18h
		db  18h
		db  38h	; 8
		db  70h	; p
		db  42h	; B
		db  5Ah	; Z
		db  5Ah	; Z
		db  99h	; ô
		db  34h	; 4
		db  7Ah	; z
		db  7Ah	; z
		db  34h	; 4
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  18h
		db  18h
		db    0
		db    6
		db  0Ch
		db  18h
		db  30h	; 0
		db  60h	; `
		db 0C0h	; ¿
		db  80h	; Ä
		db    0
		db    0
		db  7Ch	; |
		db 0C6h	; ∆
		db 0C6h	; ∆
		db 0C6h	; ∆
		db 0C6h	; ∆
		db 0FEh	; ˛
		db  7Ch	; |
		db    0
		db  18h
		db  38h	; 8
		db  18h
		db  18h
		db  18h
		db  7Eh	; ~
		db  7Eh	; ~
		db    0
		db  3Ch	; <
		db  66h	; f
		db    6
		db  3Ch	; <
		db  60h	; `
		db  7Eh	; ~
		db  7Eh	; ~
		db    0
		db  3Ch	; <
		db  66h	; f
		db  0Ch
		db    6
		db  66h	; f
		db  7Eh	; ~
		db  3Ch	; <
		db    0
		db  1Ch
		db  3Ch	; <
		db  6Ch	; l
		db 0CCh	; Ã
		db 0FEh	; ˛
		db  0Ch
		db  1Eh
		db    0
		db  7Eh	; ~
		db  60h	; `
		db  7Ch	; |
		db    6
		db  66h	; f
		db  7Eh	; ~
		db  3Ch	; <
		db    0
		db  3Ch	; <
		db  60h	; `
		db  7Ch	; |
		db  66h	; f
		db  66h	; f
		db  7Eh	; ~
		db  3Ch	; <
		db    0
		db  7Eh	; ~
		db  66h	; f
		db    6
		db  0Ch
		db  18h
		db  18h
		db  18h
		db    0
		db  3Ch	; <
		db  66h	; f
		db  3Ch	; <
		db  66h	; f
		db  66h	; f
		db  7Eh	; ~
		db  3Ch	; <
		db    0
		db  3Ch	; <
		db  66h	; f
		db  3Eh	; >
		db    6
		db  66h	; f
		db  7Eh	; ~
		db  3Ch	; <
		db    0
		db    0
		db  18h
		db  18h
		db    0
		db  18h
		db  18h
		db    0
		db    0
		db    0
		db  18h
		db  18h
		db    0
		db  18h
		db  18h
		db  30h	; 0
		db    0
		db  87h	; á
		db 0CCh	; Ã
		db  18h
		db  18h
		db  1Ch
		db 0CFh	; œ
		db  87h	; á
		db    0
		db  8Fh	; è
		db 0C6h	; ∆
		db  66h	; f
		db  67h	; g
		db 0E6h	; Ê
		db 0CFh	; œ
		db  8Fh	; è
		db    0
		db 0CFh	; œ
		db  66h	; f
		db  66h	; f
		db 0C7h	; «
		db 0C6h	; ∆
		db  6Fh	; o
		db  6Fh	; o
		db    0
		db 0E0h	; ‡
		db  20h
		db  80h	; Ä
		db  80h	; Ä
		db  20h
		db 0E0h	; ‡
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  18h
		db  3Ch	; <
		db  66h	; f
		db  7Eh	; ~
		db  66h	; f
		db  66h	; f
		db  66h	; f
		db    0
		db 0FCh	; ¸
		db  66h	; f
		db  7Ch	; |
		db  66h	; f
		db  66h	; f
		db 0FEh	; ˛
		db 0FCh	; ¸
		db    0
		db  3Ch	; <
		db  66h	; f
		db 0C0h	; ¿
		db 0C0h	; ¿
		db 0E0h	; ‡
		db  7Eh	; ~
		db  3Ch	; <
		db    0
		db 0F8h	; ¯
		db  6Ch	; l
		db  66h	; f
		db  66h	; f
		db  6Eh	; n
		db 0FCh	; ¸
		db 0F8h	; ¯
		db    0
		db 0FEh	; ˛
		db  62h	; b
		db  68h	; h
		db  78h	; x
		db  62h	; b
		db 0FEh	; ˛
		db 0FEh	; ˛
		db    0
		db 0FEh	; ˛
		db  62h	; b
		db  68h	; h
		db  78h	; x
		db  68h	; h
		db  60h	; `
		db 0F0h	; 
		db    0
		db  3Ch	; <
		db  66h	; f
		db 0C0h	; ¿
		db 0CEh	; Œ
		db 0E6h	; Ê
		db  7Eh	; ~
		db  3Eh	; >
		db    0
		db  66h	; f
		db  66h	; f
		db  7Eh	; ~
		db  66h	; f
		db  66h	; f
		db  66h	; f
		db  66h	; f
		db    0
		db  7Eh	; ~
		db  18h
		db  18h
		db  18h
		db  18h
		db  7Eh	; ~
		db  7Eh	; ~
		db    0
		db  1Eh
		db  0Ch
		db  0Ch
		db  0Ch
		db 0CCh	; Ã
		db 0FCh	; ¸
		db  78h	; x
		db    0
		db 0E6h	; Ê
		db  66h	; f
		db  6Ch	; l
		db  78h	; x
		db  6Ch	; l
		db 0E6h	; Ê
		db 0E6h	; Ê
		db    0
		db 0F0h	; 
		db  60h	; `
		db  60h	; `
		db  60h	; `
		db  62h	; b
		db 0FEh	; ˛
		db 0FEh	; ˛
		db    0
		db 0C6h	; ∆
		db 0EEh	; Ó
		db 0FEh	; ˛
		db 0FEh	; ˛
		db 0D6h	; ÷
		db 0C6h	; ∆
		db 0C6h	; ∆
		db    0
		db 0C6h	; ∆
		db 0E6h	; Ê
		db 0F6h	; ˆ
		db 0DEh	; ﬁ
		db 0CEh	; Œ
		db 0C6h	; ∆
		db 0C6h	; ∆
		db    0
		db  38h	; 8
		db  6Ch	; l
		db 0C6h	; ∆
		db 0C6h	; ∆
		db 0EEh	; Ó
		db  7Ch	; |
		db  38h	; 8
		db    0
		db 0FCh	; ¸
		db  66h	; f
		db  66h	; f
		db  7Ch	; |
		db  60h	; `
		db 0F0h	; 
		db 0F0h	; 
		db    0
		db  38h	; 8
		db  6Ch	; l
		db 0C6h	; ∆
		db 0C6h	; ∆
		db 0FAh	; ˙
		db 0ECh	; Ï
		db  76h	; v
		db    0
		db 0FCh	; ¸
		db  66h	; f
		db  66h	; f
		db  7Ch	; |
		db  6Ch	; l
		db 0F6h	; ˆ
		db 0F6h	; ˆ
		db    0
		db  3Ch	; <
		db  66h	; f
		db  60h	; `
		db  3Ch	; <
		db    6
		db  7Eh	; ~
		db  3Ch	; <
		db    0
		db  7Eh	; ~
		db  5Ah	; Z
		db  18h
		db  18h
		db  18h
		db  3Ch	; <
		db  3Ch	; <
		db    0
		db  66h	; f
		db  66h	; f
		db  66h	; f
		db  66h	; f
		db  66h	; f
		db  7Eh	; ~
		db  3Ch	; <
		db    0
		db  66h	; f
		db  66h	; f
		db  66h	; f
		db  66h	; f
		db  7Eh	; ~
		db  3Ch	; <
		db  18h
		db    0
		db 0C6h	; ∆
		db 0C6h	; ∆
		db 0D6h	; ÷
		db 0FEh	; ˛
		db 0FEh	; ˛
		db 0EEh	; Ó
		db 0C6h	; ∆
		db    0
		db 0C6h	; ∆
		db  6Ch	; l
		db  38h	; 8
		db  38h	; 8
		db  6Ch	; l
		db 0C6h	; ∆
		db 0C6h	; ∆
		db    0
		db  66h	; f
		db  66h	; f
		db  66h	; f
		db  3Ch	; <
		db  18h
		db  3Ch	; <
		db  3Ch	; <
		db    0
		db 0FEh	; ˛
		db 0CCh	; Ã
		db  18h
		db  30h	; 0
		db  62h	; b
		db 0FEh	; ˛
		db 0FEh	; ˛
		db    0
		db    7
		db    3
		db    3
		db    3
		db    3
		db    7
		db    7
		db    0
		db 0F7h	; ˜
		db  13h
		db  43h	; C
		db 0C3h	; √
		db  13h
		db 0F7h	; ˜
		db 0F7h	; ˜
		db    0
		db  8Fh	; è
		db    6
		db    6
		db    7
		db  26h	; &
		db 0E6h	; Ê
		db 0EFh	; Ô
		db    0
		db 0E0h	; ‡
		db  20h
		db  80h	; Ä
		db  80h	; Ä
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    7
		db  1Fh
		db  3Ch	; <
		db  78h	; x
		db  78h	; x
		db 0F0h	; 
		db 0F0h	; 
		db 0FFh
		db 0F8h	; ¯
		db 0F9h	; ˘
		db  7Bh	; {
		db  70h	; p
		db  60h	; `
		db 0C1h	; ¡
		db    1
		db 0FBh	; ˚
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0EFh	; Ô
		db 0CFh	; œ
		db 0CFh	; œ
		db 0FFh
		db    0
		db 0FEh	; ˛
		db 0FDh	; ˝
		db  1Ch
		db  38h	; 8
		db  38h	; 8
		db  78h	; x
		db  78h	; x
		db    0
		db 0F3h	; Û
		db 0F7h	; ˜
		db 0F1h	; Ò
		db 0F1h	; Ò
		db 0F1h	; Ò
		db 0F1h	; Ò
		db 0F1h	; Ò
		db    0
		db 0FCh	; ¸
		db 0FFh
		db 0FFh
		db 0E7h	; Á
		db 0E3h	; „
		db 0E3h	; „
		db 0E1h	; ·
		db    0
		db  7Fh	; 
		db  7Fh	; 
		db 0F9h	; ˘
		db 0B9h	; π
		db 0DDh	; ›
		db 0C5h	; ≈
		db 0E1h	; ·
		db    0
		db 0FFh
		db 0FFh
		db 0E7h	; Á
		db 0E7h	; Á
		db 0EEh	; Ó
		db 0E8h	; Ë
		db 0E0h	; ‡
		db    0
		db 0FFh
		db 0FFh
		db  3Ch	; <
		db  3Ch	; <
		db  3Ch	; <
		db  3Ch	; <
		db  3Ch	; <
		db    0
		db  1Fh
		db  1Fh
		db    7
		db    7
		db    7
		db    7
		db    7
		db    0
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db  80h	; Ä
		db  82h	; Ç
		db  87h	; á
		db 0FEh	; ˛
		db    0
		db 0FFh
		db 0FFh
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  79h	; y
		db  79h	; y
		db    0
		db 0F0h	; 
		db 0F0h	; 
		db 0F0h	; 
		db 0E0h	; ‡
		db 0E0h	; ‡
		db 0C0h	; ¿
		db    0
		db 0F8h	; ¯
		db 0F8h	; ¯
		db  7Ch	; |
		db  7Fh	; 
		db  3Fh	; ?
		db  1Fh
		db    7
		db    0
		db  7Bh	; {
		db  7Bh	; {
		db  7Bh	; {
		db 0FBh	; ˚
		db 0FBh	; ˚
		db 0FBh	; ˚
		db 0FBh	; ˚
		db  7Bh	; {
		db 0CFh	; œ
		db 0CFh	; œ
		db 0CFh	; œ
		db 0CFh	; œ
		db 0CFh	; œ
		db 0CEh	; Œ
		db 0CCh	; Ã
		db  88h	; à
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  7Ch	; |
		db  3Fh	; ?
		db  3Fh	; ?
		db  1Fh
		db    6
		db 0F1h	; Ò
		db 0F1h	; Ò
		db 0F1h	; Ò
		db 0F1h	; Ò
		db 0F5h	; ı
		db 0FDh	; ˝
		db  79h	; y
		db  31h	; 1
		db 0E1h	; ·
		db 0E0h	; ‡
		db 0E0h	; ‡
		db 0E4h	; ‰
		db 0EEh	; Ó
		db 0FDh	; ˝
		db 0F9h	; ˘
		db 0F1h	; Ò
		db 0E1h	; ·
		db 0F1h	; Ò
		db 0F1h	; Ò
		db 0F1h	; Ò
		db 0F1h	; Ò
		db 0E1h	; ·
		db 0E1h	; ·
		db 0E1h	; ·
		db 0E0h	; ‡
		db 0E0h	; ‡
		db 0E0h	; ‡
		db 0E0h	; ‡
		db 0E0h	; ‡
		db 0E0h	; ‡
		db 0E0h	; ‡
		db 0E0h	; ‡
		db  3Ch	; <
		db  3Ch	; <
		db  3Ch	; <
		db  3Ch	; <
		db  3Ch	; <
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db    7
		db    7
		db  27h	; '
		db  77h	; w
		db 0E7h	; Á
		db 0E7h	; Á
		db 0C7h	; «
		db 0C7h	; «
		db  9Ch	; ú
		db 0B8h	; ∏
		db  92h	; í
		db  87h	; á
		db  8Eh	; é
		db  9Eh	; û
		db 0FCh	; ¸
		db 0FCh	; ¸
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  79h	; y
		db  7Bh	; {
		db  7Fh	; 
		db  7Eh	; ~
		db    0
		db    0
		db    0
		db  80h	; Ä
		db 0C0h	; ¿
		db  80h	; Ä
		db    0
		db    0
		db  7Bh	; {
		db  7Ah	; z
		db  78h	; x
		db  78h	; x
		db  70h	; p
		db 0E0h	; ‡
		db 0C0h	; ¿
		db    0
		db    1
		db    1
		db    3
		db    7
		db    2
		db    0
		db    0
		db    0
		db 0E0h	; ‡
		db 0C0h	; ¿
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db    3
		db    3
		db    0
		db  7Ch	; |
		db  78h	; x
		db  70h	; p
		db 0E0h	; ‡
		db 0C0h	; ¿
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    3
		db    7
		db  0Eh
		db  1Dh
		db  3Bh	; ;
		db  37h	; 7
		db  0Fh
		db 0FFh
		db 0F0h	; 
		db  8Fh	; è
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db    1
		db 0F0h	; 
		db 0FFh
		db  0Fh
		db 0F1h	; Ò
		db 0FEh	; ˛
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db 0C0h	; ¿
		db 0E0h	; ‡
		db  70h	; p
		db 0B8h	; ∏
		db 0DCh	; ‹
		db 0ECh	; Ï
		db  77h	; w
		db  6Fh	; o
		db  6Fh	; o
		db  6Fh	; o
		db 0DFh	; ﬂ
		db 0DFh	; ﬂ
		db 0DFh	; ﬂ
		db 0DFh	; ﬂ
		db  6Dh	; m
		db  6Dh	; m
		db  6Dh	; m
		db  6Dh	; m
		db  6Dh	; m
		db  7Dh	; }
		db  83h	; É
		db 0FFh
		db 0BEh	; æ
		db 0B1h	; ±
		db  9Ch	; ú
		db 0E6h	; Ê
		db  86h	; Ü
		db 0BEh	; æ
		db  81h	; Å
		db 0FFh
		db 0EEh	; Ó
		db 0F6h	; ˆ
		db 0F6h	; ˆ
		db 0F6h	; ˆ
		db 0FBh	; ˚
		db 0FBh	; ˚
		db 0FBh	; ˚
		db 0FBh	; ˚
		db 0DCh	; ‹
		db 0D9h	; Ÿ
		db 0DBh	; €
		db 0DBh	; €
		db  6Bh	; k
		db  6Bh	; k
		db  69h	; i
		db  74h	; t
		db  18h
		db 0E7h	; Á
		db  0Dh
		db  6Dh	; m
		db  6Dh	; m
		db  6Dh	; m
		db 0E7h	; Á
		db  18h
		db 0CCh	; Ã
		db  33h	; 3
		db 0B3h	; ≥
		db 0B3h	; ≥
		db 0B3h	; ≥
		db 0B3h	; ≥
		db  3Bh	; ;
		db 0C4h	; ƒ
		db  3Bh	; ;
		db 0DBh	; €
		db  6Bh	; k
		db  6Bh	; k
		db  66h	; f
		db  66h	; f
		db 0D6h	; ÷
		db  2Eh	; .
		db  37h	; 7
		db  3Bh	; ;
		db  1Dh
		db  0Eh
		db    7
		db    3
		db    0
		db    0
		db 0FFh
		db 0FEh	; ˛
		db 0FCh	; ¸
		db  7Eh	; ~
		db  8Dh	; ç
		db 0F0h	; 
		db 0FFh
		db  0Fh
		db 0FFh
		db  7Fh	; 
		db  3Fh	; ?
		db  7Eh	; ~
		db 0B1h	; ±
		db  0Fh
		db 0FFh
		db 0F0h	; 
		db 0ECh	; Ï
		db 0DCh	; ‹
		db 0B8h	; ∏
		db  70h	; p
		db 0E0h	; ‡
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db  18h
		db  18h
		db  1Ah
		db  1Fh
		db  1Fh
		db  1Dh
		db  18h
		db    0
		db 0C3h	; √
		db 0C7h	; «
		db 0CCh	; Ã
		db 0CFh	; œ
		db 0CCh	; Ã
		db 0CCh	; Ã
		db 0CCh	; Ã
		db    0
		db  0Fh
		db  86h	; Ü
		db 0C6h	; ∆
		db 0C7h	; «
		db 0C6h	; ∆
		db 0CFh	; œ
		db 0CFh	; œ
		db    0
		db 0C7h	; «
		db  63h	; c
		db  63h	; c
		db 0C3h	; √
		db 0C3h	; √
		db  67h	; g
		db  67h	; g
		db    0
		db 0E3h	; „
		db  30h	; 0
		db  30h	; 0
		db 0E0h	; ‡
		db  60h	; `
		db 0B3h	; ≥
		db 0B3h	; ≥
		db    0
		db 0F1h	; Ò
		db 0C3h	; √
		db 0C6h	; ∆
		db 0C6h	; ∆
		db 0C7h	; «
		db 0F3h	; Û
		db 0F1h	; Ò
		db    0
		db 0C7h	; «
		db  63h	; c
		db  33h	; 3
		db  33h	; 3
		db  73h	; s
		db 0E7h	; Á
		db 0C7h	; «
		db    0
		db 0E0h	; ‡
		db  30h	; 0
		db  30h	; 0
		db 0E0h	; ‡
		db  60h	; `
		db 0B0h	; ∞
		db 0B0h	; ∞
		db    0
		db    0
		db  62h	; b
		db  36h	; 6
		db  1Ch
		db  38h	; 8
		db  6Ch	; l
		db  46h	; F
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  7Eh	; ~
		db    0
		db  7Eh	; ~
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FCh	; ¸
unk_A500:	db 0FFh			; DATA XREF: RAM:8648o
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db    2
		db 0C0h	; ¿
		db  0Bh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db    3
		db 0FFh
		db 0FFh
		db 0F7h	; ˜
		db  1Bh
		db  19h
		db  5Fh	; _
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F9h	; ˘
		db  55h	; U
		db  55h	; U
		db 0FFh
		db 0FFh
		db    4
		db  9Fh	; ü
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  92h	; í
		db  62h	; b
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F9h	; ˘
		db 0FFh
		db  3Fh	; ?
		db 0FFh
		db 0D7h	; ◊
		db  4Ch	; L
		db  65h	; e
		db 0B7h	; ∑
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0A0h	; †
		db    0
		db    0
		db  42h	; B
		db 0FFh
		db 0FFh
		db  18h
		db  40h	; @
		db    7
		db 0FFh
		db 0FFh
		db 0FFh
		db  87h	; á
		db 0C5h	; ≈
		db  40h	; @
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db 0FCh	; ¸
		db    2
		db  10h
		db  7Fh	; 
		db 0D5h	; ’
		db  89h	; â
		db 0D3h	; ”
		db 0F7h	; ˜
		db  92h	; í
		db  49h	; I
		db 0C9h	; …
		db  27h	; '
		db  14h
		db  7Fh	; 
		db 0E8h	; Ë
		db 0CFh	; œ
		db 0BFh	; ø
		db 0FCh	; ¸
		db  56h	; V
		db 0BFh	; ø
		db  87h	; á
		db 0B3h	; ≥
		db 0A3h	; £
		db  0Fh
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db 0D6h	; ÷
		db 0BCh	; º
		db    0
		db 0FFh
		db  12h
		db  22h	; "
		db  32h	; 2
		db  5Dh	; ]
		db  67h	; g
		db  92h	; í
		db  49h	; I
		db 0C9h	; …
		db  24h	; $
		db  55h	; U
		db  55h	; U
		db 0D5h	; ’
		db  57h	; W
		db  41h	; A
		db  1Fh
		db 0F4h	; Ù
		db  2Ah	; *
		db 0A8h	; ®
		db  10h
		db  15h
		db  0Fh
		db 0FFh
		db 0FFh
		db  90h	; ê
		db 0F0h	; 
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db    0
		db    7
		db  40h	; @
		db  20h
		db  1Fh
		db 0C4h	; ƒ
		db 0FBh	; ˚
		db  55h	; U
		db  55h	; U
		db 0D5h	; ’
		db  55h	; U
		db  9Ch	; ú
		db  97h	; ó
		db  3Ah	; :
		db  9Bh	; õ
		db 0DCh	; ‹
		db  16h
		db  60h	; `
		db  6Ah	; j
		db 0B8h	; ∏
		db  21h	; !
		db  74h	; t
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db 0BEh	; æ
		db  41h	; A
		db 0C1h	; ¡
		db 0FFh
		db 0FBh	; ˚
		db 0FFh
		db 0FFh
		db 0FFh
		db 0D5h	; ’
		db 0A3h	; £
		db    0
		db    0
		db  86h	; Ü
		db  9Ch	; ú
		db  92h	; í
		db  49h	; I
		db  27h	; '
		db  5Dh	; ]
		db  55h	; U
		db  55h	; U
		db  57h	; W
		db 0C6h	; ∆
		db  28h	; (
		db    2
		db 0ACh	; ¨
		db  0Ch
		db    1
		db  87h	; á
		db 0FFh
		db 0FFh
		db  5Fh	; _
		db 0EBh	; Î
		db 0FFh
		db 0FFh
		db 0CFh	; œ
		db 0BFh	; ø
		db 0F0h	; 
		db  10h
		db 0E0h	; ‡
		db  24h	; $
		db 0BFh	; ø
		db 0EBh	; Î
		db  80h	; Ä
		db    1
		db 0E7h	; Á
		db  5Dh	; ]
		db  55h	; U
		db  55h	; U
		db  57h	; W
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db    5
		db 0E0h	; ‡
		db    7
		db 0FEh	; ˛
		db 0DDh	; ›
		db 0AEh	; Æ
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db    5
		db 0FFh
		db 0FFh
		db  6Ch	; l
		db    5
		db  25h	; %
		db 0BFh	; ø
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db  2Ah	; *
		db 0AAh	; ™
		db 0AAh	; ™
		db 0FFh
		db 0FEh	; ˛
		db  29h	; )
		db  13h
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0E4h	; ‰
		db  92h	; í
		db  26h	; &
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db  5Ah	; Z
		db  3Fh	; ?
		db 0FEh	; ˛
		db  57h	; W
		db 0FCh	; ¸
		db  38h	; 8
		db 0D7h	; ◊
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  98h	; ò
		db    0
		db    3
		db  81h	; Å
		db  7Fh	; 
		db 0F0h	; 
		db  86h	; Ü
		db    0
		db  0Ch
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db  7Ch	; |
		db    2
		db 0A0h	; †
		db    1
		db 0C0h	; ¿
		db  7Fh	; 
		db 0FFh
		db 0E3h	; „
		db    3
		db    1
		db    8
		db  5Fh	; _
		db  2Fh	; /
		db  1Ch
		db  1Bh
		db 0BFh	; ø
		db 0AAh	; ™
		db 0ABh	; ´
		db 0AAh	; ™
		db 0ABh	; ´
		db  3Ah	; :
		db    0
		db  14h
		db  13h
		db  5Ch	; \
		db    3
		db  29h	; )
		db  38h	; 8
		db  7Eh	; ~
		db  0Ch
		db 0D0h	; –
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FDh	; ˝
		db 0BBh	; ª
		db  58h	; X
		db    0
		db  7Fh	; 
		db  12h
		db  53h	; S
		db  32h	; 2
		db  55h	; U
		db  83h	; É
		db 0AAh	; ™
		db 0ABh	; ´
		db 0AAh	; ™
		db 0AAh	; ™
		db 0AAh	; ™
		db 0ABh	; ´
		db 0AAh	; ™
		db 0ABh	; ´
		db  41h	; A
		db  17h
		db  38h	; 8
		db  35h	; 5
		db  48h	; H
		db  20h
		db  2Fh	; /
		db 0FFh
		db 0FFh
		db 0FFh
		db 0C8h	; »
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db    0
		db    7
		db  80h	; Ä
		db  20h
		db  3Fh	; ?
		db 0F4h	; Ù
		db 0FBh	; ˚
		db 0AAh	; ™
		db 0ABh	; ´
		db 0AAh	; ™
		db 0AAh	; ™
		db 0BAh	; ∫
		db 0A8h	; ®
		db  9Dh	; ù
		db  27h	; '
		db 0E3h	; „
		db 0F9h	; ˘
		db  80h	; Ä
		db  55h	; U
		db  7Dh	; }
		db  6Ah	; j
		db 0E0h	; ‡
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db    1
		db 0E8h	; Ë
		db  38h	; 8
		db 0FFh
		db 0FBh	; ˚
		db 0FFh
		db 0FFh
		db 0FFh
		db 0EAh	; Í
		db 0D7h	; ◊
		db    0
		db    0
		db  86h	; Ü
		db 0BAh	; ∫
		db 0AAh	; ™
		db 0AAh	; ™
		db 0ABh	; ´
		db 0BAh	; ∫
		db 0AAh	; ™
		db 0AAh	; ™
		db 0AAh	; ™
		db 0C1h	; ¡
		db  28h	; (
		db    3
		db  78h	; x
		db    2
		db    2
		db  0Fh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F6h	; ˆ
		db 0FFh
		db 0E6h	; Ê
		db 0DFh	; ﬂ
		db 0F8h	; ¯
		db  0Ch
		db    0
		db  45h	; E
		db  37h	; 7
		db 0BFh	; ø
		db  80h	; Ä
		db  1Fh
		db 0C6h	; ∆
		db 0BAh	; ∫
		db 0AAh	; ™
		db 0AAh	; ™
		db 0ABh	; ´
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db    3
		db 0E0h	; ‡
		db  0Bh
		db 0FFh
		db 0F7h	; ˜
		db 0D7h	; ◊
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db    2
		db 0FFh
		db 0FFh
		db 0A8h	; ®
		db 0C2h	; ¬
		db  22h	; "
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FDh	; ˝
		db 0D5h	; ’
		db  5Fh	; _
		db 0F5h	; ı
		db  7Fh	; 
		db 0FEh	; ˛
		db 0D5h	; ’
		db  12h
		db  9Fh	; ü
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  84h	; Ñ
		db  93h	; ì
		db  72h	; r
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db    0
		db  7Fh	; 
		db 0FDh	; ˝
		db 0BCh	; º
		db 0F8h	; ¯
		db  30h	; 0
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  94h	; î
		db    0
		db    0
		db    2
		db 0BFh	; ø
		db 0E6h	; Ê
		db  85h	; Ö
		db    0
		db  2Ah	; *
		db  3Fh	; ?
		db 0FFh
		db  87h	; á
		db 0C0h	; ¿
		db    1
		db  50h	; P
		db    1
		db  80h	; Ä
		db  4Fh	; O
		db 0FFh
		db 0C4h	; ƒ
		db    0
		db 0C1h	; ¡
		db    4
		db  5Fh	; _
		db 0F7h	; ˜
		db  2Fh	; /
		db 0E9h	; È
		db  5Fh	; _
		db  55h	; U
		db  55h	; U
		db 0D5h	; ’
		db  57h	; W
		db  7Dh	; }
		db    0
		db  0Ah
		db  23h	; #
		db 0B8h	; ∏
		db    2
		db  97h	; ó
		db  67h	; g
		db 0D5h	; ’
		db    3
		db  7Ah	; z
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db  7Dh	; }
		db 0B0h	; ∞
		db    0
		db  3Eh	; >
		db  0Ah
		db 0A9h	; ©
		db    2
		db  5Dh	; ]
		db    3
		db  55h	; U
		db  55h	; U
		db 0D5h	; ’
		db  55h	; U
		db  55h	; U
		db  55h	; U
		db 0D5h	; ’
		db 0F7h	; ˜
		db  43h	; C
		db    2
		db  18h
		db  3Fh	; ?
		db  88h	; à
		db    0
		db  57h	; W
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db    0
		db    7
		db  40h	; @
		db  40h	; @
		db  7Fh	; 
		db 0FFh
		db 0CFh	; œ
		db  55h	; U
		db  55h	; U
		db 0D5h	; ’
		db  55h	; U
		db  5Dh	; ]
		db  7Eh	; ~
		db  46h	; F
		db  4Fh	; O
		db 0C2h	; ¬
		db  26h	; &
		db    0
		db 0AAh	; ™
		db 0CFh	; œ
		db 0FFh
		db  80h	; Ä
		db  0Fh
		db 0FFh
		db 0FFh
		db 0FFh
		db  82h	; Ç
		db 0FDh	; ˝
		db    4
		db  7Fh	; 
		db 0F9h	; ˘
		db 0DFh	; ﬂ
		db 0FFh
		db 0FFh
		db 0F5h	; ı
		db 0ABh	; ´
		db    0
		db    0
		db  87h	; á
		db  5Dh	; ]
		db  55h	; U
		db  55h	; U
		db  57h	; W
		db  5Dh	; ]
		db  55h	; U
		db  55h	; U
		db  55h	; U
		db 0E0h	; ‡
		db  28h	; (
		db  1Bh
		db 0E0h	; ‡
		db    0
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0E4h	; ‰
		db  7Fh	; 
		db 0F8h	; ¯
		db    0
		db    1
		db  89h	; â
		db  2Fh	; /
		db 0BFh	; ø
		db  80h	; Ä
		db    7
		db 0A7h	; ß
		db  5Dh	; ]
		db  55h	; U
		db  55h	; U
		db  57h	; W
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db    5
		db 0F0h	; 
		db  17h
		db 0FBh	; ˚
		db  3Ah	; :
		db 0BDh	; Ω
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  0Ah
		db 0AFh	; Ø
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db    5
		db 0FFh
		db 0FFh
		db 0B3h	; ≥
		db  30h	; 0
		db  41h	; A
		db 0B7h	; ∑
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FBh	; ˚
		db 0D2h	; “
		db 0F0h	; 
		db  5Ah	; Z
		db 0FFh
		db 0FFh
		db  1Bh
		db 0A2h	; ¢
		db  8Fh	; è
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F3h	; Û
		db 0FFh
		db    8
		db 0BAh	; ∫
		db 0B9h	; π
		db 0FFh
		db 0FFh
		db 0FFh
		db 0E3h	; „
		db  81h	; Å
		db 0DFh	; ﬂ
		db 0FFh
		db 0D8h	; ÿ
		db  20h
		db  28h	; (
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0A2h	; ¢
		db    0
		db    0
		db  7Fh	; 
		db  1Fh
		db 0C2h	; ¬
		db  8Eh	; é
		db  81h	; Å
		db  5Dh	; ]
		db  0Fh
		db 0F8h	; ¯
		db  7Ch	; |
		db    0
		db    0
		db 0ADh	; ≠
		db  43h	; C
		db  30h	; 0
		db  47h	; G
		db 0FFh
		db 0C8h	; »
		db  78h	; x
		db  20h
		db  84h	; Ñ
		db  4Fh	; O
		db 0BEh	; æ
		db  27h	; '
		db 0CDh	; Õ
		db 0AFh	; Ø
		db 0AAh	; ™
		db 0ABh	; ´
		db 0AAh	; ™
		db 0ABh	; ´
		db  7Eh	; ~
		db 0FFh
		db  85h	; Ö
		db  41h	; A
		db 0D0h	; –
		db    4
		db  4Fh	; O
		db  7Ch	; |
		db  2Ah	; *
		db  81h	; Å
		db  8Dh	; ç
		db  0Fh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db 0F0h	; 
		db    0
		db  1Eh
		db    9
		db  49h	; I
		db  7Fh	; 
		db 0DDh	; ›
		db    3
		db 0AAh	; ™
		db 0ABh	; ´
		db 0AAh	; ™
		db 0AAh	; ™
		db 0AAh	; ™
		db 0ABh	; ´
		db 0AAh	; ™
		db  9Fh	; ü
		db  42h	; B
		db    1
		db    8
		db  20h
		db    8
		db    0
		db  2Fh	; /
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db  90h	; ê
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    7
		db 0A0h	; †
		db  40h	; @
		db 0FFh
		db  33h	; 3
		db  87h	; á
		db 0AAh	; ™
		db 0ABh	; ´
		db 0AAh	; ™
		db 0AAh	; ™
		db 0BAh	; ∫
		db 0CBh	; À
		db  3Ch	; <
		db 0BFh	; ø
		db 0FEh	; ˛
		db  28h	; (
		db  70h	; p
		db 0D5h	; ’
		db 0C7h	; «
		db 0F8h	; ¯
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0AEh	; Æ
		db  7Fh	; 
		db 0F1h	; Ò
		db 0DFh	; ﬂ
		db 0FFh
		db 0F3h	; Û
		db 0EAh	; Í
		db 0D7h	; ◊
		db    0
		db  10h
		db  86h	; Ü
		db 0BAh	; ∫
		db 0AAh	; ™
		db 0AAh	; ™
		db 0ABh	; ´
		db 0BAh	; ∫
		db 0AAh	; ™
		db 0AAh	; ™
		db 0AFh	; Ø
		db 0F0h	; 
		db  28h	; (
		db  67h	; g
		db 0FEh	; ˛
		db    0
		db    0
		db 0FFh
		db 0FAh	; ˙
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F5h	; ı
		db  7Fh	; 
		db 0F8h	; ¯
		db    0
		db  1Eh
		db  0Ah
		db  77h	; w
		db  7Fh	; 
		db 0C0h	; ¿
		db    0
		db  46h	; F
		db 0BAh	; ∫
		db 0AAh	; ™
		db 0AAh	; ™
		db 0ABh	; ´
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db    3
		db 0F0h	; 
		db  2Dh	; -
		db 0CFh	; œ
		db 0D5h	; ’
		db 0D2h	; “
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db  55h	; U
		db  57h	; W
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db    2
		db 0FFh
		db 0FEh	; ˛
		db  74h	; t
		db    8
		db  49h	; I
		db  5Fh	; _
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db  15h
		db  83h	; É
		db 0ADh	; ≠
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db  76h	; v
		db  87h	; á
		db 0FFh
		db 0FFh
		db 0FFh
		db 0E7h	; Á
		db 0FEh	; ˛
		db  19h
		db 0DFh	; ﬂ
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  91h	; ë
		db 0FFh
		db  93h	; ì
		db 0FEh	; ˛
		db  50h	; P
		db  20h
		db    8
		db  37h	; 7
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0C5h	; ≈
		db    0
		db    0
		db  88h	; à
		db  1Fh
		db 0C7h	; «
		db  19h
		db  8Ah	; ä
		db 0B3h	; ≥
		db 0A3h	; £
		db  87h	; á
		db 0C0h	; ¿
		db    0
		db  0Fh
		db  17h
		db 0EAh	; Í
		db  48h	; H
		db  27h	; '
		db 0FFh
		db  88h	; à
		db  8Ch	; å
		db  90h	; ê
		db  82h	; Ç
		db  4Fh	; O
		db  41h	; A
		db  73h	; s
		db  1Ch
		db 0DFh	; ﬂ
		db  55h	; U
		db  55h	; U
		db 0D5h	; ’
		db  57h	; W
		db  7Fh	; 
		db    0
		db  42h	; B
		db  82h	; Ç
		db 0B0h	; ∞
		db    8
		db 0A7h	; ß
		db  40h	; @
		db  15h
		db  5Fh	; _
		db    3
		db 0A3h	; £
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  60h	; `
		db    0
		db  0Fh
		db    4
		db  91h	; ë
		db  80h	; Ä
		db  62h	; b
		db  13h
		db  55h	; U
		db  55h	; U
		db 0D5h	; ’
		db  55h	; U
		db  55h	; U
		db  55h	; U
		db 0D5h	; ’
		db 0CBh	; À
		db  42h	; B
		db    0
		db    8
		db  26h	; &
		db  18h
		db    4
		db  57h	; W
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  48h	; H
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db    7
		db  50h	; P
		db  40h	; @
		db 0FEh	; ˛
		db 0F3h	; Û
		db  87h	; á
		db  55h	; U
		db  55h	; U
		db 0D5h	; ’
		db  55h	; U
		db  5Dh	; ]
		db  67h	; g
		db  99h	; ô
		db 0FFh
		db 0CFh	; œ
		db  28h	; (
		db 0C0h	; ¿
		db 0AAh	; ™
		db 0C3h	; √
		db    0
		db  29h	; )
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db  3Fh	; ?
		db 0F0h	; 
		db 0DEh	; ﬁ
		db 0FFh
		db 0C5h	; ≈
		db 0F5h	; ı
		db 0ABh	; ´
		db    0
		db  17h
		db    7
		db  5Dh	; ]
		db  55h	; U
		db  55h	; U
		db  57h	; W
		db  5Dh	; ]
		db  55h	; U
		db  55h	; U
		db  5Eh	; ^
		db  0Ch
		db  29h	; )
		db  9Fh	; ü
		db 0FFh
		db 0C0h	; ¿
		db    3
		db 0FFh
		db 0FFh
		db 0FBh	; ˚
		db 0FEh	; ˛
		db 0BFh	; ø
		db 0F7h	; ˜
		db 0FFh
		db 0FDh	; ˝
		db  7Fh	; 
		db 0FCh	; ¸
		db    0
		db 0E0h	; ‡
		db  12h
		db  6Eh	; n
		db 0F5h	; ı
		db  60h	; `
		db    3
		db  8Dh	; ç
		db  5Dh	; ]
		db  55h	; U
		db  55h	; U
		db  57h	; W
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db    5
		db 0F9h	; ˘
		db  59h	; Y
		db 0B2h	; ≤
		db 0AAh	; ™
		db  7Dh	; }
		db 0BFh	; ø
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db 0AAh	; ™
		db 0ABh	; ´
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    5
		db 0FFh
		db 0FDh	; ˝
		db 0D8h	; ÿ
		db    4
		db  89h	; â
		db 0BFh	; ø
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F1h	; Ò
		db 0F2h	; Ú
		db    5
		db 0D6h	; ÷
		db 0FFh
		db 0FFh
		db 0C3h	; √
		db 0ACh	; ¨
		db 0C3h	; √
		db 0FFh
		db 0FFh
		db 0FFh
		db 0E8h	; Ë
		db  7Eh	; ~
		db  1Eh
		db 0FCh	; ¸
		db    7
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db  0Ch
		db  2Ah	; *
		db  20h
		db 0FDh	; ˝
		db 0B0h	; ∞
		db  38h	; 8
		db  1Eh
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  82h	; Ç
		db  80h	; Ä
		db    1
		db    8
		db  1Fh
		db 0F8h	; ¯
		db  30h	; 0
		db 0D5h	; ’
		db  7Ch	; |
		db 0D0h	; –
		db 0FCh	; ¸
		db    0
		db    0
		db 0FAh	; ˙
		db  0Ah
		db  7Ch	; |
		db  94h	; î
		db  1Bh
		db 0FFh
		db  91h	; ë
		db  24h	; $
		db    8
		db  9Ah	; ö
		db  57h	; W
		db  80h	; Ä
		db 0F8h	; ¯
		db  3Ah	; :
		db 0BFh	; ø
		db 0AAh	; ™
		db 0ABh	; ´
		db 0AAh	; ™
		db 0ABh	; ´
		db  7Fh	; 
		db 0FFh
		db 0A1h	; °
		db  45h	; E
		db  50h	; P
		db    3
		db  32h	; 2
		db 0C0h	; ¿
		db  0Ah
		db 0FFh
		db  38h	; 8
		db 0D9h	; Ÿ
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0A0h	; †
		db    0
		db    6
		db    2
		db  26h	; &
		db    0
		db  1Ah
		db  3Bh	; ;
		db 0AAh	; ™
		db 0ABh	; ´
		db 0AAh	; ™
		db 0AAh	; ™
		db 0AAh	; ™
		db 0ABh	; ´
		db 0BEh	; æ
		db 0F3h	; Û
		db  46h	; F
		db    0
		db  18h
		db  26h	; &
		db  38h	; 8
		db    8
		db 0AFh	; Ø
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FFh
		db 0A6h	; ¶
		db  5Fh	; _
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    3
		db 0A8h	; ®
		db  81h	; Å
		db 0FFh
		db 0C1h	; ¡
		db    6
		db 0AAh	; ™
		db 0ABh	; ´
		db 0AAh	; ™
		db 0AAh	; ™
		db 0BAh	; ∫
		db 0B1h	; ±
		db 0E3h	; „
		db 0FBh	; ˚
		db 0C7h	; «
		db 0E8h	; Ë
		db  81h	; Å
		db  55h	; U
		db 0C0h	; ¿
		db 0E0h	; ‡
		db 0C9h	; …
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0BFh	; ø
		db  3Fh	; ?
		db 0F0h	; 
		db  4Eh	; N
		db 0FEh	; ˛
		db  19h
		db 0FAh	; ˙
		db 0D7h	; ◊
		db    0
		db    8
		db    6
		db 0BAh	; ∫
		db 0AAh	; ™
		db 0AAh	; ™
		db 0ABh	; ´
		db 0BAh	; ∫
		db 0AAh	; ™
		db 0AAh	; ™
		db 0F8h	; ¯
		db    3
		db 0EEh	; Ó
		db  7Dh	; }
		db  7Fh	; 
		db 0F8h	; ¯
		db  3Eh	; >
		db  67h	; g
		db 0FFh
		db 0FDh	; ˝
		db 0FFh
		db 0FFh
		db 0E7h	; Á
		db 0E7h	; Á
		db 0F8h	; ¯
		db 0FFh
		db 0FEh	; ˛
		db    0
		db    0
		db  60h	; `
		db 0DEh	; ﬁ
		db 0FAh	; ˙
		db 0B8h	; ∏
		db    0
		db  0Eh
		db 0BAh	; ∫
		db 0AAh	; ™
		db 0AAh	; ™
		db 0ABh	; ´
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db    3
		db 0FCh	; ¸
		db 0F3h	; Û
		db 0EDh	; Ì
		db  10h
		db 0C6h	; ∆
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FDh	; ˝
		db  55h	; U
		db  55h	; U
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F3h	; Û
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    2
		db 0FFh
		db 0FFh
		db  28h	; (
		db    3
		db  13h
		db  4Fh	; O
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db  14h
		db    7
		db 0D3h	; ”
		db  7Fh	; 
		db 0FFh
		db  80h	; Ä
		db 0D7h	; ◊
		db  83h	; É
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  85h	; Ö
		db    7
		db  86h	; Ü
		db    1
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db    3
		db  80h	; Ä
		db  20h
		db  7Eh	; ~
		db  59h	; Y
		db 0E4h	; ‰
		db  25h	; %
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    1
		db  7Fh	; 
		db 0E2h	; ‚
		db    4
		db  3Fh	; ?
		db  80h	; Ä
		db  51h	; Q
		db 0EBh	; Î
		db 0FFh
		db  3Ah	; :
		db  30h	; 0
		db    0
		db  0Fh
		db 0FFh
		db  84h	; Ñ
		db  3Ah	; :
		db 0B4h	; ¥
		db    1
		db 0FFh
		db  12h
		db 0C6h	; ∆
		db  44h	; D
		db  9Ah	; ö
		db  47h	; G
		db  80h	; Ä
		db  5Ch	; \
		db  76h	; v
		db 0DFh	; ﬂ
		db  55h	; U
		db  55h	; U
		db 0D5h	; ’
		db  57h	; W
		db  77h	; w
		db 0FFh
		db 0D0h	; –
		db 0A2h	; ¢
		db 0B0h	; ∞
		db    4
		db  1Ah
		db  80h	; Ä
		db  0Fh
		db 0FFh
		db  3Ch	; <
		db 0B8h	; ∏
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    5
		db    1
		db 0C8h	; »
		db    0
		db    6
		db  7Bh	; {
		db  55h	; U
		db  55h	; U
		db 0D5h	; ’
		db  55h	; U
		db 0FFh
		db 0FFh
		db 0F7h	; ˜
		db 0E7h	; Á
		db 0C4h	; ƒ
		db  20h
		db  60h	; `
		db  20h
		db  78h	; x
		db  10h
		db  5Fh	; _
		db  87h	; á
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db 0D7h	; ◊
		db  71h	; q
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db    3
		db 0D0h	; –
		db  81h	; Å
		db 0FFh
		db    1
		db    7
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  5Dh	; ]
		db  5Ch	; \
		db  0Fh
		db  57h	; W
		db 0D1h	; —
		db 0E9h	; È
		db    1
		db 0ABh	; ´
		db  20h
		db  1Fh
		db  10h
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0AFh	; Ø
		db  1Fh
		db 0F0h	; 
		db  46h	; F
		db  70h	; p
		db  63h	; c
		db 0DDh	; ›
		db 0ABh	; ´
		db    0
		db    0
		db  27h	; '
		db  5Dh	; ]
		db  55h	; U
		db  55h	; U
		db  57h	; W
		db 0FFh
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db    0
		db 0E9h	; È
		db 0FAh	; ˙
		db 0BFh	; ø
		db 0FFh
		db 0FFh
		db  1Fh
		db 0FFh
		db 0F8h	; ¯
		db 0FFh
		db 0FFh
		db 0C7h	; «
		db 0FFh
		db 0FAh	; ˙
		db 0FFh
		db 0FFh
		db  40h	; @
		db  0Fh
		db  87h	; á
		db 0ADh	; ≠
		db 0F5h	; ı
		db  5Eh	; ^
		db    0
		db  1Fh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db    5
		db 0FFh
		db  85h	; Ö
		db 0D8h	; ÿ
		db 0E5h	; Â
		db  83h	; É
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db 0AAh	; ™
		db 0ABh	; ´
		db 0FFh
		db 0FFh
		db  8Fh	; è
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F2h	; Ú
		db  61h	; a
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    5
		db 0FFh
		db 0FCh	; ¸
		db  3Eh	; >
		db  72h	; r
		db 0BBh	; ª
		db 0BFh	; ø
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db  18h
		db    3
		db 0A1h	; °
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db  78h	; x
		db    7
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db  7Ah	; z
		db  80h	; Ä
		db    1
		db    0
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db    0
		db  7Ch	; |
		db  10h
		db  7Fh	; 
		db 0EDh	; Ì
		db  46h	; F
		db  65h	; e
		db 0EFh	; Ô
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    8
		db  80h	; Ä
		db  14h
		db 0C4h	; ƒ
		db  5Fh	; _
		db    0
		db  31h	; 1
		db 0BFh	; ø
		db 0F8h	; ¯
		db 0CDh	; Õ
		db  0Ch
		db    0
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db  5Dh	; ]
		db  4Fh	; O
		db 0FFh
		db 0FFh
		db  12h
		db 0D2h	; “
		db    4
		db  41h	; A
		db  5Fh	; _
		db 0FFh
		db 0FEh	; ˛
		db 0FFh
		db 0FFh
		db 0AAh	; ™
		db 0ABh	; ´
		db 0AAh	; ™
		db 0ABh	; ´
		db  63h	; c
		db  9Fh	; ü
		db 0E8h	; Ë
		db  25h	; %
		db  58h	; X
		db    8
		db  29h	; )
		db    0
		db 0FFh
		db 0FFh
		db  19h
		db 0CFh	; œ
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db    0
		db    6
		db  80h	; Ä
		db  10h
		db    0
		db    5
		db  7Bh	; {
		db 0AAh	; ™
		db 0ABh	; ´
		db 0AAh	; ™
		db 0AAh	; ™
		db 0FFh
		db 0FFh
		db 0FBh	; ˚
		db 0CFh	; œ
		db 0C4h	; ƒ
		db  11h
		db  98h	; ò
		db  7Fh	; 
		db 0D8h	; ÿ
		db  10h
		db 0BFh	; ø
		db  33h	; 3
		db 0FFh
		db 0FFh
		db 0FDh	; ˝
		db  6Eh	; n
		db  0Eh
		db  23h	; #
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db    3
		db 0A8h	; ®
		db 0C1h	; ¡
		db  80h	; Ä
		db    1
		db    7
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0BAh	; ∫
		db 0AFh	; Ø
		db 0FAh	; ˙
		db 0ABh	; ´
		db 0C8h	; »
		db  28h	; (
		db    1
		db  57h	; W
		db  10h
		db    0
		db  63h	; c
		db 0BFh	; ø
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0DFh	; ﬂ
		db  9Fh	; ü
		db 0F0h	; 
		db  23h	; #
		db    3
		db  82h	; Ç
		db 0DFh	; ﬂ
		db 0D5h	; ’
		db    0
		db    0
		db  66h	; f
		db 0BAh	; ∫
		db 0AAh	; ™
		db 0AAh	; ™
		db 0ABh	; ´
		db 0FFh
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db    0
		db  27h	; '
		db 0D5h	; ’
		db  5Fh	; _
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db  7Fh	; 
		db 0FFh
		db  8Fh	; è
		db 0FFh
		db 0FAh	; ˙
		db 0FFh
		db 0FFh
		db 0AFh	; Ø
		db  80h	; Ä
		db  19h
		db 0DDh	; ›
		db 0EAh	; Í
		db 0ABh	; ´
		db 0C0h	; ¿
		db  77h	; w
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  92h	; í
		db  49h	; I
		db 0CEh	; Œ
		db    0
		db    0
		db  1Fh
		db 0AAh	; ™
		db 0AFh	; Ø
		db 0FFh
		db  73h	; s
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db  3Fh	; ?
		db 0FFh
		db  17h
		db 0FFh
		db 0F1h	; Ò
		db 0F6h	; ˆ
		db 0FFh
		db 0F0h	; 
		db  70h	; p
		db    2
		db 0B3h	; ≥
		db 0F5h	; ı
		db  55h	; U
		db  7Fh	; 
		db 0E2h	; ‚
		db  92h	; í
		db  49h	; I
		db 0C9h	; …
		db  24h	; $
		db  55h	; U
		db  55h	; U
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db  2Ah	; *
		db    0
		db 0AFh	; Ø
		db 0FFh
		db 0DFh	; ﬂ
		db 0FFh
		db 0E0h	; ‡
		db  0Fh
		db 0E5h	; Â
		db  7Fh	; 
		db 0FDh	; ˝
		db  2Bh	; +
		db 0DFh	; ﬂ
		db 0FDh	; ˝
		db 0FFh
		db 0BBh	; ª
		db 0FFh
		db 0FCh	; ¸
		db  57h	; W
		db 0F4h	; Ù
		db    0
		db    0
		db  35h	; 5
		db  55h	; U
		db 0D5h	; ’
		db  55h	; U
		db  9Ch	; ú
		db  96h	; ñ
		db    4
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db  61h	; a
		db 0CBh	; À
		db    0
		db    0
		db  59h	; Y
		db  82h	; Ç
		db 0CFh	; œ
		db  76h	; v
		db 0EAh	; Í
		db  22h	; "
		db  0Ah
		db 0FFh
		db  80h	; Ä
		db    0
		db  89h	; â
		db    0
		db    0
		db    0
		db  0Dh
		db 0D2h	; “
		db  49h	; I
		db  27h	; '
		db  5Dh	; ]
		db 0C0h	; ¿
		db    4
		db    0
		db    0
		db  56h	; V
		db  80h	; Ä
		db    0
		db    0
		db 0FFh
		db 0D5h	; ’
		db 0B4h	; ¥
		db 0E0h	; ‡
		db  81h	; Å
		db  10h
		db  1Fh
		db 0A4h	; §
		db  82h	; Ç
		db  39h	; 9
		db  17h
		db  7Fh	; 
		db 0F0h	; 
		db    0
		db    0
		db    2
		db 0F1h	; Ò
		db 0FFh
		db  95h	; ï
		db  7Fh	; 
		db  7Dh	; }
		db  55h	; U
		db  57h	; W
		db  2Fh	; /
		db    2
		db    0
		db  10h
		db    1
		db  57h	; W
		db 0EAh	; Í
		db 0AAh	; ™
		db 0AAh	; ™
		db 0FFh
		db 0FCh	; ¸
		db  0Dh
		db 0F2h	; Ú
		db  37h	; 7
		db 0FEh	; ˛
		db 0FDh	; ˝
		db 0B4h	; ¥
		db  27h	; '
		db 0B7h	; ∑
		db 0BFh	; ø
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db 0AAh	; ™
		db 0ABh	; ´
		db 0D5h	; ’
		db  80h	; Ä
		db 0CFh	; œ
		db  49h	; I
		db  24h	; $
		db 0FFh
		db    0
		db    0
		db    0
		db    1
		db  5Fh	; _
		db  80h	; Ä
		db    0
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0DFh	; ﬂ
		db  0Fh
		db 0F1h	; Ò
		db 0BEh	; æ
		db    3
		db 0CDh	; Õ
		db  57h	; W
		db 0FEh	; ˛
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    1
		db 0F2h	; Ú
		db  80h	; Ä
		db  23h	; #
		db 0C4h	; ƒ
		db 0E3h	; „
		db 0FFh
		db 0F5h	; ı
		db  55h	; U
		db 0FEh	; ˛
		db  40h	; @
		db    1
		db    0
		db    1
		db  57h	; W
		db  80h	; Ä
		db    1
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db  9Fh	; ü
		db 0FFh
		db 0FFh
		db  3Ch	; <
		db    7
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    3
		db  55h	; U
		db 0D5h	; ’
		db  54h	; T
		db  57h	; W
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0AAh	; ™
		db 0ABh	; ´
		db 0ACh	; ¨
		db    0
		db    0
		db    5
		db  55h	; U
		db  57h	; W
		db 0FFh
		db 0BDh	; Ω
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db  60h	; `
		db  0Eh
		db  2Fh	; /
		db 0FFh
		db 0D5h	; ’
		db 0FFh
		db 0FFh
		db 0E7h	; Á
		db  0Dh
		db  15h
		db  67h	; g
		db 0EAh	; Í
		db 0AAh	; ™
		db 0ABh	; ´
		db  83h	; É
		db 0AAh	; ™
		db 0ABh	; ´
		db 0AAh	; ™
		db 0AAh	; ™
		db 0AAh	; ™
		db 0ABh	; ´
		db  80h	; Ä
		db    0
		db    0
		db    0
		db  14h
		db    0
		db  17h
		db 0FCh	; ¸
		db  71h	; q
		db 0FFh
		db 0C0h	; ¿
		db  10h
		db  63h	; c
		db    7
		db 0FEh	; ˛
		db  37h	; 7
		db 0FFh
		db 0ECh	; Ï
		db 0DCh	; ‹
		db 0D8h	; ÿ
		db 0FFh
		db 0FEh	; ˛
		db 0AFh	; Ø
		db 0A0h	; †
		db    0
		db    0
		db  3Ah	; :
		db 0ABh	; ´
		db 0AAh	; ™
		db 0AAh	; ™
		db 0BAh	; ∫
		db 0AEh	; Æ
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0FFh
		db  4Fh	; O
		db 0F5h	; ı
		db    0
		db  0Ah
		db 0B7h	; ∑
		db    5
		db 0FFh
		db 0FFh
		db 0CCh	; Ã
		db  14h
		db    9
		db 0FFh
		db    0
		db    0
		db  40h	; @
		db  80h	; Ä
		db    0
		db    0
		db  14h
		db 0EAh	; Í
		db 0AAh	; ™
		db 0ABh	; ´
		db 0BBh	; ª
		db  80h	; Ä
		db    2
		db    0
		db    0
		db  2Bh	; +
		db    0
		db    0
		db    1
		db  7Fh	; 
		db 0E3h	; „
		db  1Dh
		db 0C1h	; ¡
		db  40h	; @
		db  22h	; "
		db  0Fh
		db  4Ah	; J
		db  38h	; 8
		db  9Eh	; û
		db 0EEh	; Ó
		db 0FFh
		db 0F0h	; 
		db    0
		db    0
		db    2
		db  63h	; c
		db    0
		db  6Eh	; n
		db  80h	; Ä
		db 0CEh	; Œ
		db 0AAh	; ™
		db 0ABh	; ´
		db 0BFh	; ø
		db    2
		db    0
		db  0Ch
		db 0AAh	; ™
		db 0AFh	; Ø
		db 0D4h	; ‘
		db  55h	; U
		db  55h	; U
		db 0FFh
		db 0FEh	; ˛
		db 0FFh
		db 0E6h	; Ê
		db    8
		db 0FDh	; ˝
		db  7Fh	; 
		db  6Eh	; n
		db  79h	; y
		db 0EFh	; Ô
		db 0BFh	; ø
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db    1
		db  6Dh	; m
		db  54h	; T
		db  2Bh	; +
		db 0FFh
		db 0FFh
		db 0AAh	; ™
		db 0AAh	; ™
		db 0FFh
		db    0
		db    0
		db    0
		db    2
		db 0BBh	; ª
		db    0
		db    0
		db    0
		db  5Fh	; _
		db 0FFh
		db 0DFh	; ﬂ
		db 0F0h	; 
		db  62h	; b
		db 0FCh	; ¸
		db  1Fh
		db 0FDh	; ˝
		db  6Fh	; o
		db 0FEh	; ˛
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    1
		db    6
		db 0BFh	; ø
		db 0E1h	; ·
		db  87h	; á
		db 0BFh	; ø
		db 0FFh
		db 0FAh	; ˙
		db 0AAh	; ™
		db 0FDh	; ˝
		db  40h	; @
		db    3
		db  80h	; Ä
		db    2
		db 0ABh	; ´
		db    0
		db    0
		db  80h	; Ä
		db  5Fh	; _
		db 0FFh
		db 0FFh
		db 0E7h	; Á
		db 0FFh
		db 0FFh
		db 0CEh	; Œ
		db  8Fh	; è
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db    0
		db    3
		db 0AAh	; ™
		db 0EAh	; Í
		db 0A8h	; ®
		db 0AEh	; Æ
		db 0BFh	; ø
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  55h	; U
		db  55h	; U
		db 0D8h	; ÿ
		db    0
		db    0
		db    2
		db 0AAh	; ™
		db 0ABh	; ´
		db 0FFh
		db 0CFh	; œ
		db 0FFh
		db 0B7h	; ∑
		db 0F9h	; ˘
		db  80h	; Ä
		db    4
		db  1Fh
		db 0FFh
		db  95h	; ï
		db 0FFh
		db 0FFh
		db 0DFh	; ﬂ
		db 0C2h	; ¬
		db 0ABh	; ´
		db  8Fh	; è
		db 0D5h	; ’
		db  55h	; U
		db  57h	; W
		db    1
		db 0D5h	; ’
		db  55h	; U
		db 0D5h	; ’
		db  55h	; U
		db  55h	; U
		db  55h	; U
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    8
		db    0
		db  0Bh
		db  7Fh	; 
		db 0AFh	; Ø
		db 0FFh
		db 0C0h	; ¿
		db  20h
		db  31h	; 1
		db  83h	; É
		db 0FCh	; ¸
		db 0AFh	; Ø
		db 0FFh
		db  80h	; Ä
		db  1Fh
		db 0F7h	; ˜
		db 0FFh
		db 0EFh	; Ô
		db 0FDh	; ˝
		db    0
		db    0
		db    0
		db  1Dh
		db  55h	; U
		db 0D5h	; ’
		db  55h	; U
		db  5Dh	; ]
		db  5Ch	; \
		db    0
		db    0
		db    0
		db    2
		db    0
		db    0
		db    0
		db 0FFh
		db  90h	; ê
		db  5Eh	; ^
		db  80h	; Ä
		db    7
		db 0E5h	; Â
		db    3
		db 0DFh	; ﬂ
		db 0FFh
		db  95h	; ï
		db  88h	; à
		db 0F3h	; Û
		db 0FEh	; ˛
		db    0
		db    0
		db  23h	; #
		db  40h	; @
		db    0
		db    0
		db  2Ah	; *
		db  75h	; u
		db  55h	; U
		db  57h	; W
		db  5Dh	; ]
		db  80h	; Ä
		db    2
		db    0
		db    0
		db  1Eh
		db  80h	; Ä
		db    0
		db    2
		db 0FFh
		db 0EAh	; Í
		db  0Ah
		db 0C2h	; ¬
		db 0E0h	; ‡
		db    9
		db  0Fh
		db  91h	; ë
		db 0C6h	; ∆
		db  55h	; U
		db  9Dh	; ù
		db 0FFh
		db 0F0h	; 
		db    0
		db    0
		db    1
		db  0Ch
		db 0FFh
		db 0FEh	; ˛
		db 0FFh
		db  87h	; á
		db  55h	; U
		db  57h	; W
		db  7Fh	; 
		db    2
		db    0
		db    3
		db  55h	; U
		db  7Fh	; 
		db 0A8h	; ®
		db  0Ah
		db 0AAh	; ™
		db 0FFh
		db 0FEh	; ˛
		db 0B7h	; ∑
		db 0CBh	; À
		db  5Ch	; \
		db 0FBh	; ˚
		db 0B8h	; ∏
		db  93h	; ì
		db  8Dh	; ç
		db 0DFh	; ﬂ
		db  7Fh	; 
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db    1
		db  5Fh	; _
		db 0E8h	; Ë
		db  17h
		db 0D5h	; ’
		db  6Fh	; o
		db 0D5h	; ’
		db  55h	; U
		db 0FEh	; ˛
		db    0
		db    0
		db    0
		db    1
		db  57h	; W
		db  80h	; Ä
		db    0
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0EFh	; Ô
		db 0FFh
		db  85h	; Ö
		db 0FDh	; ˝
		db  23h	; #
		db 0FBh	; ˚
		db  5Fh	; _
		db 0FDh	; ˝
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    1
		db 0FFh
		db  50h	; P
		db  10h
		db    9
		db 0DFh	; ﬂ
		db 0FFh
		db 0FDh	; ˝
		db  55h	; U
		db 0FCh	; ¸
		db 0C0h	; ¿
		db    1
		db  40h	; @
		db    1
		db  57h	; W
		db  80h	; Ä
		db    1
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0F9h	; ˘
		db 0FFh
		db 0FFh
		db 0F3h	; Û
		db  5Fh	; _
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db    0
		db    3
		db  55h	; U
		db  71h	; q
		db 0F1h	; Ò
		db 0DDh	; ›
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0AAh	; ™
		db 0ABh	; ´
		db 0B0h	; ∞
		db    0
		db    0
		db    1
		db  57h	; W
		db  57h	; W
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db    0
		db    8
		db  2Eh	; .
		db 0AFh	; Ø
		db  33h	; 3
		db 0FFh
		db 0FFh
		db 0BFh	; ø
		db 0F1h	; Ò
		db  54h	; T
		db  3Fh	; ?
		db 0EAh	; Í
		db 0AAh	; ™
		db 0AEh	; Æ
		db    1
		db 0AAh	; ™
		db 0ABh	; ´
		db 0AAh	; ™
		db 0AAh	; ™
		db 0AAh	; ™
		db 0ABh	; ´
		db    2
		db    0
		db    0
		db    0
		db  10h
		db    0
		db    5
		db 0BEh	; æ
		db  73h	; s
		db 0FFh
		db  80h	; Ä
		db  40h	; @
		db 0D9h	; Ÿ
		db  47h	; G
		db  19h
		db  7Fh	; 
		db 0FBh	; ˚
		db  40h	; @
		db  0Eh
		db  8Ch	; å
		db 0FFh
		db 0D7h	; ◊
		db 0F8h	; ¯
		db    0
		db    0
		db    0
		db  1Eh
		db 0ABh	; ´
		db 0AAh	; ™
		db 0AAh	; ™
		db 0BAh	; ∫
		db 0B8h	; ∏
		db    0
		db    0
		db    0
		db    1
		db    0
		db    0
		db    1
		db  7Fh	; 
		db  20h
		db    3
		db  80h	; Ä
		db  0Fh
		db 0C4h	; ƒ
		db  85h	; Ö
		db 0ADh	; ≠
		db 0CDh	; Õ
		db 0DFh	; ﬂ
		db  49h	; I
		db  6Fh	; o
		db 0FCh	; ¸
		db    0
		db    0
		db  13h
		db  20h
		db    0
		db  10h
		db  51h	; Q
		db  3Ah	; :
		db 0AAh	; ™
		db 0ABh	; ´
		db 0BBh	; ª
		db    0
		db    1
		db    0
		db    0
		db  0Fh
		db  40h	; @
		db    0
		db    1
		db  7Fh	; 
		db 0F6h	; ˆ
		db  0Bh
		db  85h	; Ö
		db 0C0h	; ¿
		db  0Eh
		db  87h	; á
		db  20h
		db  81h	; Å
		db  2Fh	; /
		db  3Bh	; ;
		db 0FFh
		db 0F0h	; 
		db    0
		db    0
		db    1
		db  13h
		db    9
		db  2Eh	; .
		db  80h	; Ä
		db 0B6h	; ∂
		db 0AAh	; ™
		db 0ABh	; ´
		db 0BFh	; ø
		db    2
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    1
		db  41h	; A
		db  7Fh	; 
		db 0FFh
		db  7Fh	; 
		db  16h
		db 0ACh	; ¨
		db  7Fh	; 
		db  71h	; q
		db 0E5h	; Â
		db 0C7h	; «
		db 0BFh	; ø
		db  7Fh	; 
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db    1
		db  50h	; P
		db  10h
		db    9
		db 0AAh	; ™
		db 0AFh	; Ø
		db 0AAh	; ™
		db 0AAh	; ™
		db 0FEh	; ˛
		db    0
		db    0
		db    0
		db    2
		db 0ABh	; ´
		db    0
		db    0
		db    0
		db  1Fh
		db 0FFh
		db 0F7h	; ˜
		db 0FFh
		db 0F8h	; ¯
		db 0FDh	; ˝
		db  40h	; @
		db 0FEh	; ˛
		db 0BFh	; ø
		db 0FDh	; ˝
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    1
		db 0FFh
		db  5Fh	; _
		db 0E8h	; Ë
		db  1Fh
		db 0BFh	; ø
		db 0FFh
		db 0FEh	; ˛
		db 0AAh	; ™
		db 0FCh	; ¸
		db  40h	; @
		db    3
		db 0A0h	; †
		db    0
		db 0ABh	; ´
		db    0
		db    0
		db  80h	; Ä
		db  5Fh	; _
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db  7Fh	; 
		db 0FFh
		db 0FCh	; ¸
		db 0BFh	; ø
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db    0
		db    3
		db 0AAh	; ™
		db 0BCh	; º
		db  7Eh	; ~
		db  7Ah	; z
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  55h	; U
		db  55h	; U
		db 0F0h	; 
		db    0
		db    0
		db    0
		db 0ABh	; ´
		db 0ABh	; ´
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db    0
		db 0C0h	; ¿
		db  5Fh	; _
		db 0FEh	; ˛
		db  5Eh	; ^
		db 0FFh
		db 0FFh
		db  7Fh	; 
		db 0FEh	; ˛
		db    7
		db 0FFh
		db 0D5h	; ’
		db  55h	; U
		db  54h	; T
		db    0
		db 0D5h	; ’
		db  55h	; U
		db 0D5h	; ’
		db  55h	; U
		db  55h	; U
		db  57h	; W
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    3
		db 0DFh	; ﬂ
		db 0DFh	; ﬂ
		db 0FCh	; ¸
		db  80h	; Ä
		db  40h	; @
		db  4Dh	; M
		db  23h	; #
		db  12h
		db 0FFh
		db 0D9h	; Ÿ
		db 0B0h	; ∞
		db    7
		db  93h	; ì
		db 0FFh
		db  3Ah	; :
		db 0B0h	; ∞
		db    0
		db    0
		db    0
		db  1Dh
		db  55h	; U
		db 0D5h	; ’
		db  55h	; U
		db  5Dh	; ]
		db  70h	; p
		db    0
		db    0
		db    0
		db    2
		db    0
		db    0
		db    0
		db 0FFh
		db  4Fh	; O
		db  1Fh
		db  80h	; Ä
		db    5
		db  44h	; D
		db  8Bh	; ã
		db 0D8h	; ÿ
		db  9Bh	; õ
		db 0A2h	; ¢
		db 0F7h	; ˜
		db 0D7h	; ◊
		db 0FCh	; ¸
		db    0
		db    0
		db    8
		db  10h
		db    0
		db  10h
		db 0A1h	; °
		db  35h	; 5
		db  55h	; U
		db  57h	; W
		db  5Fh	; _
		db    0
		db    1
		db    0
		db    0
		db    7
		db 0A2h	; ¢
		db    0
		db    2
		db 0FFh
		db 0F5h	; ı
		db  17h
		db  8Bh	; ã
		db 0C0h	; ¿
		db  15h
		db  47h	; G
		db  58h	; X
		db  88h	; à
		db  97h	; ó
		db  77h	; w
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    0
		db    1
		db  2Ch	; ,
		db    4
		db  96h	; ñ
		db 0AAh	; ™
		db 0B7h	; ∑
		db  55h	; U
		db  57h	; W
		db  7Fh	; 
		db    1
		db    0
		db    0
		db  17h
		db 0F5h	; ı
		db 0A0h	; †
		db    0
		db  80h	; Ä
		db 0BFh	; ø
		db 0FFh
		db  5Ch	; \
		db  2Fh	; /
		db  58h	; X
		db  3Eh	; >
		db 0E3h	; „
		db 0AEh	; Æ
		db 0F3h	; Û
		db  7Fh	; 
		db  7Fh	; 
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db  22h	; "
		db 0BFh	; ø
		db 0E1h	; ·
		db  87h	; á
		db 0D5h	; ’
		db  7Fh	; 
		db 0D5h	; ’
		db  55h	; U
		db 0FEh	; ˛
		db  40h	; @
		db    0
		db    0
		db    5
		db  57h	; W
		db  80h	; Ä
		db    0
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0FBh	; ˚
		db 0FFh
		db 0FFh
		db  3Fh	; ?
		db  40h	; @
		db  3Dh	; =
		db  7Fh	; 
		db 0FDh	; ˝
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    1
		db  7Fh	; 
		db  55h	; U
		db  54h	; T
		db  35h	; 5
		db  5Fh	; _
		db 0FFh
		db 0FFh
		db 0D5h	; ’
		db 0FCh	; ¸
		db  20h
		db    5
		db  40h	; @
		db    1
		db  57h	; W
		db  80h	; Ä
		db    1
		db  40h	; @
		db 0BFh	; ø
		db 0FFh
		db 0FFh
		db 0FFh
		db 0BFh	; ø
		db 0FFh
		db 0FFh
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db    0
		db    3
		db  55h	; U
		db  5Fh	; _
		db    1
		db 0D5h	; ’
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0AAh	; ™
		db 0ABh	; ´
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db  57h	; W
		db  55h	; U
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db    0
		db  70h	; p
		db 0BEh	; æ
		db 0FEh	; ˛
		db 0BDh	; Ω
		db 0FFh
		db  6Fh	; o
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FDh	; ˝
		db 0AAh	; ™
		db 0AAh	; ™
		db 0A0h	; †
		db    0
		db 0EAh	; Í
		db 0ABh	; ´
		db 0AAh	; ™
		db 0AAh	; ™
		db 0AAh	; ™
		db 0ABh	; ´
		db    2
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0EEh	; Ó
		db  8Bh	; ã
		db 0F0h	; 
		db  80h	; Ä
		db    0
		db  26h	; &
		db  65h	; e
		db 0E5h	; Â
		db 0FFh
		db 0E0h	; ‡
		db    9
		db 0E3h	; „
		db 0CFh	; œ
		db 0FCh	; ¸
		db  0Dh
		db  5Ah	; Z
		db  80h	; Ä
		db    0
		db    0
		db  0Eh
		db 0ABh	; ´
		db 0AAh	; ™
		db 0AAh	; ™
		db 0BAh	; ∫
		db 0E0h	; ‡
		db    4
		db    0
		db    0
		db    1
		db    0
		db    0
		db    0
		db  7Fh	; 
		db  90h	; ê
		db 0E1h	; ·
		db 0D0h	; –
		db    2
		db  88h	; à
		db  97h	; ó
		db 0F0h	; 
		db    1
		db 0FCh	; ¸
		db  22h	; "
		db  2Fh	; /
		db 0F8h	; ¯
		db    0
		db    0
		db    4
		db    8
		db    0
		db    8
		db 0A0h	; †
		db  9Ah	; ö
		db 0AAh	; ™
		db 0ABh	; ´
		db 0BBh	; ª
		db    0
		db    0
		db  80h	; Ä
		db    0
		db  0Bh
		db 0D1h	; —
		db    0
		db    5
		db  7Fh	; 
		db 0F8h	; ¯
		db 0E3h	; „
		db  1Fh
		db 0E0h	; ‡
		db  2Fh	; /
		db 0A3h	; £
		db 0F5h	; ı
		db  55h	; U
		db  5Eh	; ^
		db 0EFh	; Ô
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    0
		db    1
		db  5Ah	; Z
		db    4
		db  8Ah	; ä
		db 0AAh	; ™
		db 0B6h	; ∂
		db 0AAh	; ™
		db 0ABh	; ´
		db 0FFh
		db    0
		db  80h	; Ä
		db    0
		db  0Ah
		db 0ABh	; ´
		db 0C0h	; ¿
		db    1
		db    0
		db  7Fh	; 
		db 0FFh
		db  59h	; Y
		db  9Eh	; û
		db 0B2h	; ≤
		db  5Fh	; _
		db 0E7h	; Á
		db 0E9h	; È
		db  1Ah
		db 0FEh	; ˛
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db  42h	; B
		db  80h	; Ä
		db  23h	; #
		db 0C4h	; ƒ
		db 0EAh	; Í
		db 0DFh	; ﬂ
		db 0EAh	; Í
		db 0AAh	; ™
		db 0FEh	; ˛
		db  40h	; @
		db    0
		db    0
		db    2
		db 0AFh	; Ø
		db    0
		db    0
		db    0
		db  1Fh
		db 0FFh
		db 0FDh	; ˝
		db 0FFh
		db 0FFh
		db 0CFh	; œ
		db 0E8h	; Ë
		db  0Eh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    1
		db 0FFh
		db 0AAh	; ™
		db 0ABh	; ´
		db 0EBh	; Î
		db 0BFh	; ø
		db 0FFh
		db 0FFh
		db 0EAh	; Í
		db 0FCh	; ¸
		db  10h
		db  0Bh
		db 0A0h	; †
		db    2
		db 0ABh	; ´
		db  40h	; @
		db    2
		db  81h	; Å
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db    0
		db    2
		db 0AAh	; ™
		db 0ABh	; ´
		db 0FFh
		db 0AAh	; ™
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  55h	; U
		db  55h	; U
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db  2Ah	; *
		db 0AAh	; ™
		db 0BFh	; ø
		db 0FFh
		db  87h	; á
		db 0FFh
		db 0F0h	; 
		db    0
		db  8Ch	; å
		db  5Fh	; _
		db 0FDh	; ˝
		db  7Ah	; z
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F3h	; Û
		db  55h	; U
		db  55h	; U
		db  40h	; @
		db    0
		db  75h	; u
		db  55h	; U
		db 0D5h	; ’
		db  55h	; U
		db 0FFh
		db 0FEh	; ˛
		db    4
		db    0
		db    0
		db    0
		db    0
		db    0
		db    2
		db 0F7h	; ˜
		db 0DFh	; ﬂ
		db 0C1h	; ¡
		db    0
		db    0
		db  13h
		db 0A2h	; ¢
		db 0CBh	; À
		db 0FFh
		db  30h	; 0
		db    6
		db  33h	; 3
		db 0BFh	; ø
		db 0F0h	; 
		db    2
		db 0A5h	; •
		db  40h	; @
		db    0
		db    0
		db  0Fh
		db 0FFh
		db 0FFh
		db 0FFh
		db  5Dh	; ]
		db  60h	; `
		db    4
		db    0
		db    1
		db    2
		db    0
		db    0
		db    0
		db 0FFh
		db 0A0h	; †
		db  40h	; @
		db 0D0h	; –
		db    5
		db    9
		db  2Bh	; +
		db 0CEh	; Œ
		db    0
		db  72h	; r
		db  41h	; A
		db  5Fh	; _
		db 0F8h	; ¯
		db    0
		db    0
		db    4
		db  64h	; d
		db    0
		db  19h
		db  40h	; @
		db  9Dh	; ù
		db  55h	; U
		db  57h	; W
		db 0FFh
		db    2
		db    0
		db  40h	; @
		db    0
		db  15h
		db 0AAh	; ™
		db  80h	; Ä
		db  0Ah
		db 0FFh
		db 0FBh	; ˚
		db  59h	; Y
		db 0BFh	; ø
		db 0F8h	; ¯
		db 0DFh	; ﬂ
		db 0D3h	; ”
		db  3Eh	; >
		db  7Eh	; ~
		db  4Dh	; M
		db 0DFh	; ﬂ
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    0
		db    1
		db  56h	; V
		db  82h	; Ç
		db  57h	; W
		db  80h	; Ä
		db 0B7h	; ∑
		db 0FFh
		db 0FFh
		db  7Fh	; 
		db    0
		db    0
		db    0
		db    5
		db  57h	; W
		db  80h	; Ä
		db    0
		db  80h	; Ä
		db 0BFh	; ø
		db 0FFh
		db 0A7h	; ß
		db  3Dh	; =
		db 0F5h	; ı
		db  2Bh	; +
		db 0C7h	; «
		db  9Ah	; ö
		db 0FDh	; ˝
		db 0FEh	; ˛
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db  82h	; Ç
		db  95h	; ï
		db  23h	; #
		db 0C5h	; ≈
		db 0FFh
		db  3Fh	; ?
		db 0D5h	; ’
		db  55h	; U
		db 0FEh	; ˛
		db  40h	; @
		db    0
		db    0
		db    0
		db  5Fh	; _
		db  80h	; Ä
		db    1
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0FEh	; ˛
		db 0FFh
		db 0FFh
		db 0F3h	; Û
		db 0F2h	; Ú
		db    1
		db 0FFh
		db 0FDh	; ˝
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    3
		db    0
		db 0ADh	; ≠
		db  56h	; V
		db  37h	; 7
		db  5Fh	; _
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db    8
		db  15h
		db  55h	; U
		db  55h	; U
		db  57h	; W
		db 0A0h	; †
		db    5
		db  40h	; @
		db 0BFh	; ø
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FDh	; ˝
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db    0
		db    3
		db  55h	; U
		db  55h	; U
		db 0FFh
		db  55h	; U
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0AAh	; ™
		db 0ABh	; ´
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db  15h
		db  55h	; U
		db  5Fh	; _
		db 0FFh
		db    1
		db 0F9h	; ˘
		db 0E0h	; ‡
		db    1
		db 0FAh	; ˙
		db 0BFh	; ø
		db 0FCh	; ¸
		db 0F5h	; ı
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  8Eh	; é
		db 0AAh	; ™
		db 0FAh	; ˙
		db    0
		db    0
		db  6Ah	; j
		db 0ABh	; ´
		db 0AAh	; ™
		db 0AAh	; ™
		db 0FFh
		db 0FEh	; ˛
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0FBh	; ˚
		db 0FBh	; ˚
		db    1
		db    0
		db    8
		db  3Bh	; ;
		db  45h	; E
		db 0D7h	; ◊
		db 0FFh
		db  97h	; ó
		db 0C1h	; ¡
		db 0DBh	; €
		db  7Fh	; 
		db 0C0h	; ¿
		db    1
		db    2
		db  80h	; Ä
		db    0
		db    0
		db  0Fh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0BAh	; ∫
		db 0C0h	; ¿
		db    4
		db    0
		db    0
		db 0A3h	; £
		db    0
		db    0
		db    1
		db  7Fh	; 
		db 0DEh	; ﬁ
		db  4Fh	; O
		db 0E0h	; ‡
		db    2
		db    8
		db  17h
		db  91h	; ë
		db  7Ch	; |
		db  19h
		db 0E2h	; ‚
		db 0BFh	; ø
		db 0F8h	; ¯
		db    0
		db    0
		db    2
		db 0B2h	; ≤
		db    0
		db    9
		db  40h	; @
		db  4Eh	; N
		db 0AAh	; ™
		db 0ABh	; ´
		db 0FFh
		db    4
		db    0
		db  20h
		db    0
		db  2Bh	; +
		db 0D5h	; ’
		db  55h	; U
		db  55h	; U
		db 0FFh
		db 0FDh	; ˝
		db 0F5h	; ı
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0F9h	; ˘
		db  94h	; î
		db  32h	; 2
		db 0BBh	; ª
		db 0DFh	; ﬂ
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    0
		db    1
		db 0B5h	; µ
		db  52h	; R
		db  4Bh	; K
		db 0FFh
		db  87h	; á
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    2
		db 0AFh	; Ø
		db  40h	; @
		db    0
		db    0
		db  5Fh	; _
		db 0FFh
		db  98h	; ò
		db  7Fh	; 
		db 0D8h	; ÿ
		db 0BFh	; ø
		db    7
		db 0F7h	; ˜
		db  2Bh	; +
		db 0FEh	; ˛
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    0
		db  8Eh	; é
		db  95h	; ï
		db  23h	; #
		db 0C5h	; ≈
		db 0FCh	; ¸
		db 0FFh
		db 0EAh	; Í
		db 0AAh	; ™
		db 0FEh	; ˛
		db  40h	; @
		db    0
		db    0
		db    0
		db 0ABh	; ´
		db    0
		db    0
		db  80h	; Ä
		db  1Fh
		db 0FFh
		db 0FFh
		db  7Fh	; 
		db 0FFh
		db 0FCh	; ¸
		db 0F9h	; ˘
		db  0Bh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    3
		db 0FFh
		db 0D6h	; ÷
		db 0ACh	; ¨
		db  6Eh	; n
		db 0BFh	; ø
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    7
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db  0Fh
		db    0
		db    7
		db    0
		db 0FFh
		db 0C0h	; ¿
		db 0FFh
		db 0FFh
		db    0
		db 0FFh
		db 0FFh
		db    0
		db 0FCh	; ¸
		db  3Fh	; ?
		db    0
		db 0FFh
		db 0FFh
		db    0
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db    0
		db  80h	; Ä
		db    7
		db    0
		db  1Ch
		db 0FFh
		db  80h	; Ä
		db 0FFh
		db    0
		db 0F0h	; 
		db 0F0h	; 
		db 0FFh
		db    0
		db 0FFh
		db    0
		db  80h	; Ä
		db  1Fh
		db  1Eh
		db 0FFh
		db    0
		db 0FFh
		db  7Fh	; 
		db    0
		db  3Fh	; ?
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db 0F0h	; 
		db    0
		db  1Fh
		db    0
		db 0F0h	; 
		db    0
		db    0
		db  7Fh	; 
		db    0
		db 0FFh
		db    0
		db 0C0h	; ¿
		db 0F0h	; 
		db 0FFh
		db    0
		db 0FFh
		db    0
		db  1Fh
		db 0F0h	; 
		db 0F8h	; ¯
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db  0Fh
		db 0FFh
		db    0
		db 0F0h	; 
		db 0EDh	; Ì
		db  80h	; Ä
		db  7Fh	; 
		db 0C0h	; ¿
		db    0
		db  3Fh	; ?
		db    0
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0E0h	; ‡
		db    0
		db 0FEh	; ˛
		db    0
		db  6Fh	; o
		db    0
		db  0Fh
		db 0E0h	; ‡
		db 0F0h	; 
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db 0E3h	; „
		db    0
		db 0FFh
		db 0E3h	; „
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db 0FEh	; ˛
		db    0
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db  90h	; ê
		db 0FFh
		db    0
		db  1Fh
		db 0F0h	; 
		db    0
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db  1Eh
		db 0FFh
		db    0
		db  1Eh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db 0FFh
		db    1
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FEh	; ˛
		db 0FFh
		db 0FEh	; ˛
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Ch	; <
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db    0
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db    7
		db 0FEh	; ˛
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db  1Fh
		db    0
		db  0Fh
		db    0
		db 0FFh
		db 0F8h	; ¯
		db 0FFh
		db 0FFh
		db    0
		db 0FFh
		db 0FFh
		db    0
		db 0FCh	; ¸
		db  3Fh	; ?
		db    0
		db 0FFh
		db 0FFh
		db    0
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db    0
		db  80h	; Ä
		db    7
		db    0
		db  38h	; 8
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0F0h	; 
		db 0F0h	; 
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0E0h	; ‡
		db  1Fh
		db  1Fh
		db 0FFh
		db    0
		db 0FFh
		db 0FFh
		db    0
		db  3Fh	; ?
		db 0FFh
		db    0
		db    0
		db 0EFh	; Ô
		db    0
		db 0FFh
		db 0E0h	; ‡
		db    0
		db  1Fh
		db    0
		db 0F0h	; 
		db    0
		db    0
		db  7Fh	; 
		db    0
		db 0FFh
		db    0
		db 0C0h	; ¿
		db 0F0h	; 
		db 0FFh
		db    0
		db 0FFh
		db    0
		db  1Fh
		db 0F0h	; 
		db 0F8h	; ¯
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db  1Eh
		db 0FFh
		db    0
		db 0E0h	; ‡
		db  4Ah	; J
		db  80h	; Ä
		db  7Fh	; 
		db 0C0h	; ¿
		db    0
		db    7
		db    0
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0F0h	; 
		db    0
		db  38h	; 8
		db    0
		db  0Fh
		db    0
		db  0Fh
		db 0E0h	; ‡
		db 0F0h	; 
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db 0C3h	; √
		db    0
		db 0FFh
		db 0C3h	; √
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db 0FFh
		db  80h	; Ä
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db 0FFh
		db    0
		db  1Fh
		db 0F0h	; 
		db    0
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db  3Ch	; <
		db 0FFh
		db    0
		db  3Ch	; <
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db    0
		db 0FFh
		db    7
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0A9h	; ©
		db    0
		db    3
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0F8h	; ¯
		db 0F8h	; ¯
		db 0F8h	; ¯
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  30h	; 0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db 0F8h	; ¯
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0F8h	; ¯
		db    7
		db 0C0h	; ¿
		db  0Fh
		db 0F8h	; ¯
		db 0FFh
		db    0
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db    0
		db    3
		db 0FCh	; ¸
		db  7Fh	; 
		db    0
		db    0
		db    0
		db 0FEh	; ˛
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db  80h	; Ä
		db    1
		db  80h	; Ä
		db  0Fh
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0E0h	; ‡
		db 0F0h	; 
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0F8h	; ¯
		db  0Fh
		db  0Fh
		db 0FFh
		db    0
		db 0FEh	; ˛
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db 0C7h	; «
		db    0
		db  3Fh	; ?
		db  80h	; Ä
		db    0
		db  3Fh	; ?
		db    0
		db 0F0h	; 
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0C0h	; ¿
		db 0F0h	; 
		db 0FFh
		db    0
		db 0FFh
		db    0
		db  0Fh
		db 0F0h	; 
		db 0F8h	; ¯
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db  3Ch	; <
		db 0FFh
		db    0
		db  80h	; Ä
		db  48h	; H
		db  80h	; Ä
		db  7Fh	; 
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0F0h	; 
		db    0
		db    0
		db    0
		db  0Fh
		db    0
		db  0Fh
		db 0E0h	; ‡
		db 0F0h	; 
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db  87h	; á
		db    0
		db 0FFh
		db  87h	; á
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db 0FFh
		db 0F0h	; 
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db    3
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db 0FCh	; ¸
		db    3
		db  1Fh
		db 0F0h	; 
		db    0
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db  78h	; x
		db 0FFh
		db    0
		db  78h	; x
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db  0Fh
		db 0FFh
		db 0FFh
		db    0
		db 0FFh
		db  1Fh
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0AAh	; ™
		db    0
		db  0Fh
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0E0h	; ‡
		db 0E0h	; ‡
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0F0h	; 
		db    3
		db    0
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db    3
		db 0FFh
		db 0C0h	; ¿
		db    7
		db  80h	; Ä
		db  1Fh
		db 0E0h	; ‡
		db 0FFh
		db    1
		db 0F8h	; ¯
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FEh	; ˛
		db  7Fh	; 
		db    0
		db    0
		db    0
		db 0FEh	; ˛
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db    0
		db    3
		db    0
		db  0Fh
		db    0
		db    0
		db  0Fh
		db    0
		db 0FFh
		db    0
		db 0E0h	; ‡
		db 0F0h	; 
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0FCh	; ¸
		db  0Fh
		db  0Fh
		db 0FFh
		db    0
		db 0FEh	; ˛
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db    7
		db    0
		db  3Fh	; ?
		db    0
		db    0
		db  3Fh	; ?
		db    0
		db 0F8h	; ¯
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0C0h	; ¿
		db 0F0h	; 
		db 0FFh
		db    0
		db 0FFh
		db    0
		db  0Fh
		db 0F0h	; 
		db 0F8h	; ¯
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db  18h
		db 0FFh
		db    0
		db    0
		db  48h	; H
		db  80h	; Ä
		db  7Fh	; 
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0F8h	; ¯
		db    0
		db    0
		db    0
		db  1Fh
		db    0
		db  0Fh
		db 0E0h	; ‡
		db 0F0h	; 
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    1
		db  0Fh
		db    0
		db 0FEh	; ˛
		db  0Fh
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db 0FFh
		db 0FEh	; ˛
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db  0Fh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db 0F0h	; 
		db  0Fh
		db  1Fh
		db 0F0h	; 
		db    0
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    1
		db 0F0h	; 
		db 0FFh
		db    1
		db 0F0h	; 
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0FFh
		db 0FFh
		db    0
		db 0FFh
		db  7Fh	; 
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  99h	; ô
		db    0
		db  3Fh	; ?
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0E0h	; ‡
		db  80h	; Ä
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0C0h	; ¿
		db  0Fh
		db    0
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    3
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    7
		db 0FFh
		db    0
		db    7
		db  80h	; Ä
		db  3Fh	; ?
		db 0C0h	; ¿
		db 0FFh
		db    3
		db 0F8h	; ¯
		db    0
		db    0
		db    0
		db    0
		db    0
		db  7Fh	; 
		db  3Fh	; ?
		db    0
		db    0
		db    0
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db    0
		db    7
		db    0
		db  0Fh
		db    0
		db    0
		db  1Fh
		db    0
		db 0FFh
		db    0
		db 0E0h	; ‡
		db 0F0h	; 
		db 0FFh
		db    0
		db 0FFh
		db    0
		db  7Eh	; ~
		db  0Fh
		db  0Fh
		db 0FFh
		db    0
		db 0FCh	; ¸
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    3
		db  0Fh
		db    0
		db  3Fh	; ?
		db    0
		db    0
		db  7Fh	; 
		db  80h	; Ä
		db 0F8h	; ¯
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0C0h	; ¿
		db 0F0h	; 
		db 0FFh
		db    0
		db 0FFh
		db    0
		db  0Fh
		db 0F0h	; 
		db 0F8h	; ¯
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db  7Fh	; 
		db 0F0h	; 
		db    0
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0F8h	; ¯
		db    0
		db    4
		db    0
		db  3Fh	; ?
		db    0
		db  0Fh
		db 0C0h	; ¿
		db 0F0h	; 
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    7
		db  1Fh
		db    0
		db 0F8h	; ¯
		db  1Fh
		db    0
		db    0
		db    0
		db    0
		db  0Fh
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db    0
		db 0FFh
		db    0
		db 0FFh
		db  3Fh	; ?
		db 0FFh
		db 0FBh	; ˚
		db 0FFh
		db 0C0h	; ¿
		db 0C0h	; ¿
		db  3Fh	; ?
		db  3Fh	; ?
		db 0F0h	; 
		db    0
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    7
		db 0E0h	; ‡
		db 0FFh
		db    7
		db 0E0h	; ‡
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db 0FFh
		db    0
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    3
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0AAh	; ™
		db    0
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0E1h	; ·
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0C0h	; ¿
		db  3Fh	; ?
		db    0
		db    0
		db    0
		db    0
		db    0
		db  1Eh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  0Fh
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db    0
		db    0
		db  0Fh
		db 0FEh	; ˛
		db    0
		db    7
		db  80h	; Ä
		db  3Fh	; ?
		db 0C0h	; ¿
		db 0FFh
		db    3
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db  9Fh	; ü
		db  80h	; Ä
		db    0
		db    1
		db 0F8h	; ¯
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  7Eh	; ~
		db    0
		db  0Fh
		db    0
		db  0Fh
		db    0
		db    0
		db  3Fh	; ?
		db    0
		db    0
		db    0
		db 0C0h	; ¿
		db 0F0h	; 
		db 0FFh
		db    0
		db 0FFh
		db    0
		db  3Eh	; >
		db  0Fh
		db  0Fh
		db 0FFh
		db    0
		db 0F8h	; ¯
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db  1Fh
		db    0
		db  7Eh	; ~
		db    0
		db    0
		db  7Fh	; 
		db  80h	; Ä
		db 0FCh	; ¸
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0E0h	; ‡
		db 0F8h	; ¯
		db 0FFh
		db    0
		db 0FFh
		db    0
		db  0Fh
		db 0F0h	; 
		db 0F8h	; ¯
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db  7Fh	; 
		db 0F0h	; 
		db    0
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0FCh	; ¸
		db    0
		db  0Eh
		db    0
		db  7Fh	; 
		db    0
		db  0Fh
		db 0C0h	; ¿
		db 0E0h	; ‡
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db  3Fh	; ?
		db    0
		db    0
		db  3Fh	; ?
		db    0
		db    0
		db    0
		db    0
		db    7
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0FFh
		db 0FFh
		db  7Fh	; 
		db 0F1h	; Ò
		db 0FFh
		db  80h	; Ä
		db 0C0h	; ¿
		db 0FFh
		db  3Fh	; ?
		db 0E0h	; ‡
		db    0
		db 0FFh
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db  0Fh
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0A9h	; ©
		db    0
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0E7h	; Á
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0C0h	; ¿
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db  18h
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db 0FCh	; ¸
		db    0
		db  0Fh
		db    0
		db  7Fh	; 
		db  80h	; Ä
		db 0FFh
		db    7
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db  8Fh	; è
		db  80h	; Ä
		db    0
		db    1
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  7Ch	; |
		db    0
		db  0Fh
		db    0
		db    0
		db 0FFh
		db 0FFh
		db  3Fh	; ?
		db    0
		db    0
		db    0
		db 0C0h	; ¿
		db 0F0h	; 
		db 0FFh
		db    0
		db 0FFh
		db    0
		db  3Fh	; ?
		db  0Fh
		db    7
		db 0FFh
		db    0
		db 0F0h	; 
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db  3Fh	; ?
		db    0
		db  7Ch	; |
		db    0
		db    0
		db  7Fh	; 
		db  80h	; Ä
		db 0FEh	; ˛
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0E0h	; ‡
		db 0F8h	; ¯
		db 0FFh
		db    0
		db 0FFh
		db    0
		db  0Fh
		db 0E0h	; ‡
		db 0F8h	; ¯
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db  7Fh	; 
		db 0F8h	; ¯
		db    0
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0FFh
		db    0
		db  1Fh
		db    0
		db 0FFh
		db    0
		db  0Fh
		db 0C0h	; ¿
		db 0E0h	; ‡
		db 0FFh
		db    0
		db    0
		db 0C0h	; ¿
		db    0
		db 0FFh
		db  7Fh	; 
		db    0
		db    0
		db  7Fh	; 
		db    0
		db    0
		db    0
		db    0
		db    3
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0FFh
		db 0FFh
		db  3Fh	; ?
		db 0E0h	; ‡
		db  7Fh	; 
		db    0
		db 0C3h	; √
		db 0FFh
		db  3Fh	; ?
		db 0E0h	; ‡
		db    0
		db 0FFh
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db    0
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0C3h	; √
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db 0FCh	; ¸
		db    0
		db  0Eh
		db    0
		db  7Fh	; 
		db  80h	; Ä
		db 0FFh
		db    7
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db 0C7h	; «
		db 0C0h	; ¿
		db    0
		db    3
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  78h	; x
		db    0
		db  1Fh
		db    0
		db    0
		db 0FFh
		db 0FFh
		db  7Fh	; 
		db    0
		db 0FFh
		db    0
		db 0C0h	; ¿
		db 0F0h	; 
		db 0FFh
		db    0
		db 0FFh
		db    0
		db  1Fh
		db  0Fh
		db    7
		db 0FFh
		db    0
		db 0E0h	; ‡
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db  1Fh
		db  7Fh	; 
		db    0
		db  78h	; x
		db    0
		db    0
		db  7Fh	; 
		db 0C0h	; ¿
		db 0FFh
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0E0h	; ‡
		db 0FCh	; ¸
		db 0FFh
		db    0
		db 0FFh
		db    0
		db  0Fh
		db 0E0h	; ‡
		db 0F0h	; 
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db 0F7h	; ˜
		db    0
		db    0
		db 0F7h	; ˜
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0FFh
		db 0C0h	; ¿
		db  3Fh	; ?
		db  81h	; Å
		db 0FFh
		db    0
		db  0Fh
		db 0C0h	; ¿
		db 0E0h	; ‡
		db 0FFh
		db    0
		db    0
		db 0C0h	; ¿
		db    0
		db 0FFh
		db 0FFh
		db    0
		db    0
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db 0FFh
		db    0
		db 0FFh
		db 0FFh
		db  0Fh
		db 0C0h	; ¿
		db  1Eh
		db    0
		db 0CFh	; œ
		db 0FFh
		db  3Fh	; ?
		db 0E0h	; ‡
		db    0
		db 0FFh
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db    0
		db 0FFh
		db 0FFh
		db    0
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db    0
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db    0
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0CFh	; œ
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db    0
		db    0
		db    0
		db    0
		db    0
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  28h	; (
		db  28h	; (
		db  68h	; h
		db  68h	; h
		db  38h	; 8
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  28h	; (
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  28h	; (
		db  68h	; h
		db  68h	; h
		db  28h	; (
		db  28h	; (
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  68h	; h
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  28h	; (
		db  28h	; (
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  38h	; 8
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  28h	; (
		db  68h	; h
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  50h	; P
		db  38h	; 8
		db  38h	; 8
		db  68h	; h
		db  68h	; h
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  50h	; P
		db  28h	; (
		db  28h	; (
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  38h	; 8
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  70h	; p
		db  70h	; p
		db  70h	; p
		db  70h	; p
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  68h	; h
		db  68h	; h
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  48h	; H
		db  28h	; (
		db  48h	; H
		db  48h	; H
		db  28h	; (
		db  48h	; H
		db  68h	; h
		db  28h	; (
		db  70h	; p
		db  70h	; p
		db  70h	; p
		db  30h	; 0
		db  30h	; 0
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  50h	; P
		db  50h	; P
		db  48h	; H
		db  48h	; H
		db  68h	; h
		db  6Ah	; j
		db  6Ah	; j
		db  28h	; (
		db  28h	; (
		db  68h	; h
		db  48h	; H
		db  48h	; H
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  48h	; H
		db  48h	; H
		db  28h	; (
		db  68h	; h
		db  3Ah	; :
		db  6Ah	; j
		db  6Ah	; j
		db  28h	; (
		db  68h	; h
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  48h	; H
		db  48h	; H
		db  68h	; h
		db  68h	; h
		db  6Ah	; j
		db  68h	; h
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  48h	; H
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  48h	; H
		db  48h	; H
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  68h	; h
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  68h	; h
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  38h	; 8
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  51h	; Q
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  56h	; V
		db  52h	; R
		db  52h	; R
		db  52h	; R
		db  52h	; R
		db  52h	; R
		db  52h	; R
		db  52h	; R
		db  52h	; R
		db  52h	; R
		db  52h	; R
		db  52h	; R
		db  52h	; R
		db  52h	; R
		db  52h	; R
		db  56h	; V
		db  51h	; Q
		db  56h	; V
		db  56h	; V
		db  56h	; V
		db  56h	; V
		db  56h	; V
		db  56h	; V
		db  56h	; V
		db  76h	; v
		db  56h	; V
		db  56h	; V
		db  56h	; V
		db  70h	; p
		db  56h	; V
		db  70h	; p
		db  56h	; V
		db  56h	; V
		db  56h	; V
		db  56h	; V
		db  76h	; v
		db  56h	; V
		db  56h	; V
		db  76h	; v
		db  56h	; V
		db  56h	; V
		db  76h	; v
		db  56h	; V
		db  56h	; V
		db  72h	; r
		db  56h	; V
		db  56h	; V
		db  56h	; V
		db  50h	; P
		db  70h	; p
		db  72h	; r
		db  56h	; V
		db  56h	; V
		db  50h	; P
		db  70h	; p
		db  70h	; p
		db  70h	; p
		db  70h	; p
		db  56h	; V
		db  50h	; P
		db  70h	; p
		db  50h	; P
		db  70h	; p
		db  50h	; P
		db  56h	; V
		db  70h	; p
		db  70h	; p
		db  72h	; r
		db  50h	; P
		db  70h	; p
		db  72h	; r
		db  50h	; P
		db  70h	; p
		db  72h	; r
		db  46h	; F
		db  70h	; p
		db  72h	; r
		db  50h	; P
		db  56h	; V
		db  51h	; Q
		db  50h	; P
		db  60h	; `
		db  54h	; T
		db  50h	; P
		db  60h	; `
		db  50h	; P
		db  60h	; `
		db  60h	; `
		db  60h	; `
		db  60h	; `
		db  54h	; T
		db  50h	; P
		db  60h	; `
		db  60h	; `
		db  60h	; `
		db  50h	; P
		db  60h	; `
		db  54h	; T
		db  50h	; P
		db  60h	; `
		db  56h	; V
		db  70h	; p
		db  60h	; `
		db  52h	; R
		db  70h	; p
		db  60h	; `
		db  54h	; T
		db  70h	; p
		db  60h	; `
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  60h	; `
		db  60h	; `
		db  60h	; `
		db  60h	; `
		db  60h	; `
		db  60h	; `
		db  60h	; `
		db  60h	; `
		db  60h	; `
		db  60h	; `
		db  60h	; `
		db  60h	; `
		db  60h	; `
		db  60h	; `
		db  50h	; P
		db  60h	; `
		db  54h	; T
		db  50h	; P
		db  60h	; `
		db  56h	; V
		db  60h	; `
		db  60h	; `
		db  54h	; T
		db  60h	; `
		db  60h	; `
		db  62h	; b
		db  60h	; `
		db  60h	; `
		db  54h	; T
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  70h	; p
		db  60h	; `
		db  60h	; `
		db  60h	; `
		db  60h	; `
		db  60h	; `
		db  50h	; P
		db  62h	; b
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  60h	; `
		db  62h	; b
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  70h	; p
		db  60h	; `
		db  54h	; T
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  70h	; p
		db  60h	; `
		db  50h	; P
		db  62h	; b
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  56h	; V
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  10h
		db  60h	; `
		db  54h	; T
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  60h	; `
		db  54h	; T
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  56h	; V
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  60h	; `
		db  60h	; `
		db  54h	; T
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  56h	; V
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  51h	; Q
		db  51h	; Q
		db  51h	; Q
unk_C000:	db    0			; DATA XREF: RAM:86A5o
		db    0
		db  40h	; @
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    7
		db  5Eh	; ^
		db    0
		db    0
		db    0
		db    2
		db  1Fh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  83h	; É
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    2
		db  40h	; @
		db    0
		db    0
		db    0
		db  68h	; h
		db  2Fh	; /
		db    3
		db    0
		db  90h	; ê
		db  13h
		db 0FFh
		db  83h	; É
		db  27h	; '
		db  0Ch
		db 0FFh
		db 0FFh
		db  90h	; ê
		db    0
		db    1
		db  80h	; Ä
		db    1
		db  1Fh
		db  8Fh	; è
		db 0FFh
		db 0FFh
		db  9Fh	; ü
		db 0FFh
		db    8
		db  30h	; 0
		db    8
		db    3
		db  85h	; Ö
		db  98h	; ò
		db    0
		db    0
		db    0
		db  82h	; Ç
		db    2
		db  41h	; A
		db  33h	; 3
		db 0F8h	; ¯
		db    1
		db  83h	; É
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  83h	; É
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    4
		db 0FFh
		db 0EFh	; Ô
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F9h	; ˘
		db  0Ch
		db  0Fh
		db 0FFh
		db  34h	; 4
		db  80h	; Ä
		db    8
		db    0
		db    4
		db  80h	; Ä
		db 0F7h	; ˜
		db  88h	; à
		db  85h	; Ö
		db 0FFh
		db 0C0h	; ¿
		db    0
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db  1Ch
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0C0h	; ¿
		db    8
		db  94h	; î
		db    7
		db  90h	; ê
		db  8Dh	; ç
		db 0C0h	; ¿
		db  80h	; Ä
		db  10h
		db  80h	; Ä
		db  7Ch	; |
		db    0
		db  0Ch
		db  8Ch	; å
		db    0
		db  80h	; Ä
		db 0F0h	; 
		db  1Fh
		db  3Ch	; <
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db    0
		db    3
		db 0C0h	; ¿
		db    0
		db    0
		db  3Ch	; <
		db  80h	; Ä
		db    0
		db    0
		db  0Ah
		db  4Fh	; O
		db  80h	; Ä
		db  63h	; c
		db 0E2h	; ‚
		db  3Fh	; ?
		db 0F0h	; 
		db    0
		db  40h	; @
		db  13h
		db    3
		db  1Ch
		db  80h	; Ä
		db    0
		db    0
		db  1Fh
		db  83h	; É
		db 0FFh
		db 0F0h	; 
		db 0C3h	; √
		db    7
		db  90h	; ê
		db    0
		db    0
		db    7
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  11h
		db  2Ch	; ,
		db  1Fh
		db  83h	; É
		db 0F0h	; 
		db 0F1h	; Ò
		db  84h	; Ñ
		db  40h	; @
		db  20h
		db    7
		db 0FFh
		db 0FFh
		db 0E3h	; „
		db 0FCh	; ¸
		db  0Fh
		db 0DFh	; ﬂ
		db 0FFh
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    3
		db 0F0h	; 
		db  0Fh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    8
		db  40h	; @
		db  11h
		db  9Fh	; ü
		db  61h	; a
		db  90h	; ê
		db  80h	; Ä
		db  40h	; @
		db  40h	; @
		db    0
		db    0
		db  60h	; `
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    4
		db 0AEh	; Æ
		db    0
		db    0
		db    0
		db    4
		db  7Fh	; 
		db    1
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db  80h	; Ä
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    2
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db  54h	; T
		db  7Dh	; }
		db    4
		db    3
		db  48h	; H
		db  13h
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  90h	; ê
		db    0
		db    1
		db  80h	; Ä
		db    2
		db  3Fh	; ?
		db  27h	; '
		db 0FFh
		db 0FFh
		db  9Fh	; ü
		db 0FFh
		db 0C4h	; ƒ
		db  40h	; @
		db  0Ah
		db    0
		db  65h	; e
		db  84h	; Ñ
		db    0
		db    0
		db    1
		db    4
		db  1Fh
		db  42h	; B
		db  67h	; g
		db  90h	; ê
		db    0
		db  70h	; p
		db    0
		db    0
		db    0
		db    0
		db  1Ch
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    4
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F9h	; ˘
		db    3
		db 0F3h	; Û
		db    3
		db 0E4h	; ‰
		db  80h	; Ä
		db    4
		db    0
		db    8
		db 0FFh
		db 0E3h	; „
		db  94h	; î
		db  80h	; Ä
		db  3Fh	; ?
		db 0F0h	; 
		db    0
		db  40h	; @
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    3
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db    0
		db  10h
		db  8Bh	; ã
		db  9Ch	; ú
		db  91h	; ë
		db  93h	; ì
		db  80h	; Ä
		db  80h	; Ä
		db  10h
		db  80h	; Ä
		db  63h	; c
		db    0
		db    3
		db  60h	; `
		db    2
		db    0
		db  1Eh
		db    1
		db  24h	; $
		db  80h	; Ä
		db  30h	; 0
		db    8
		db    0
		db    3
		db 0C0h	; ¿
		db    0
		db    0
		db 0E0h	; ‡
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db  86h	; Ü
		db  7Fh	; 
		db 0E8h	; Ë
		db    0
		db  20h
		db  13h
		db    6
		db  30h	; 0
		db  80h	; Ä
		db    0
		db    0
		db  1Ch
		db  7Fh	; 
		db 0FFh
		db  80h	; Ä
		db    0
		db    0
		db 0C8h	; »
		db    0
		db    0
		db    7
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  10h
		db 0F8h	; ¯
		db  3Fh	; ?
		db  83h	; É
		db 0F0h	; 
		db 0F2h	; Ú
		db  82h	; Ç
		db  40h	; @
		db  20h
		db    7
		db 0FFh
		db 0E3h	; „
		db 0E0h	; ‡
		db    0
		db    3
		db 0BFh	; ø
		db 0FFh
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db 0F0h	; 
		db  0Fh
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    0
		db    8
		db  40h	; @
		db  11h
		db  1Fh
		db  63h	; c
		db  90h	; ê
		db  80h	; Ä
		db  20h
		db  40h	; @
		db    0
		db    0
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  80h	; Ä
		db    0
		db    0
		db    0
		db  0Dh
		db  56h	; V
		db  0Fh
		db 0FFh
		db 0E0h	; ‡
		db    8
		db 0FFh
		db 0CFh	; œ
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db  40h	; @
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    2
		db  80h	; Ä
		db    0
		db    0
		db    0
		db  2Ah	; *
		db 0E8h	; Ë
		db    8
		db    3
		db  58h	; X
		db  13h
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  90h	; ê
		db    0
		db    1
		db  80h	; Ä
		db    4
		db  7Fh	; 
		db  24h	; $
		db  98h	; ò
		db 0E1h	; ·
		db    4
		db  32h	; 2
		db  62h	; b
		db  80h	; Ä
		db    4
		db    0
		db  19h
		db  82h	; Ç
		db    0
		db    0
		db    1
		db    8
		db    1
		db 0C2h	; ¬
		db  43h	; C
		db  18h
		db    0
		db  0Fh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    4
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db  98h	; ò
		db 0FFh
		db 0FFh
		db 0F9h	; ˘
		db    0
		db  12h
		db  31h	; 1
		db 0A4h	; §
		db  80h	; Ä
		db    4
		db    0
		db    8
		db 0C0h	; ¿
		db 0E3h	; „
		db 0A3h	; £
		db  60h	; `
		db 0FFh
		db    0
		db    0
		db  40h	; @
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    4
		db    0
		db  10h
		db  88h	; à
		db    9
		db  92h	; í
		db 0A3h	; £
		db    0
		db  80h	; Ä
		db  10h
		db  80h	; Ä
		db  60h	; `
		db    0
		db    0
		db  60h	; `
		db    4
		db    0
		db    3
		db    1
		db  24h	; $
		db  80h	; Ä
		db    3
		db 0F0h	; 
		db    0
		db    3
		db 0C0h	; ¿
		db    0
		db    1
		db  8Fh	; è
		db  48h	; H
		db    0
		db    0
		db    0
		db  6Ch	; l
		db    0
		db  13h
		db  9Ch	; ú
		db  7Fh	; 
		db 0C4h	; ƒ
		db    0
		db  20h
		db  0Fh
		db  0Ch
		db  60h	; `
		db 0C0h	; ¿
		db    0
		db    0
		db  1Fh
		db 0F3h	; Û
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db  30h	; 0
		db    0
		db    0
		db    7
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  10h
		db  8Ch	; å
		db  63h	; c
		db  83h	; É
		db 0F0h	; 
		db 0E2h	; ‚
		db  82h	; Ç
		db  40h	; @
		db  20h
		db    7
		db 0FFh
		db 0E1h	; ·
		db 0C0h	; ¿
		db    0
		db    1
		db  3Fh	; ?
		db 0FFh
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db  7Fh	; 
		db 0F0h	; 
		db  0Fh
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db    0
		db    0
		db    4
		db  40h	; @
		db  11h
		db  3Ch	; <
		db  7Fh	; 
		db  90h	; ê
		db  80h	; Ä
		db  10h
		db  80h	; Ä
		db    0
		db    0
		db 0B8h	; ∏
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  40h	; @
		db    0
		db    0
		db    0
		db    8
		db 0AFh	; Ø
		db  70h	; p
		db    0
		db  1Ch
		db  11h
		db 0FFh
		db  9Fh	; ü
		db    7
		db  0Ch
		db  8Fh	; è
		db 0FEh	; ˛
		db  20h
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    2
		db  80h	; Ä
		db    0
		db    0
		db    0
		db  35h	; 5
		db 0F0h	; 
		db    8
		db    6
		db  18h
		db  13h
		db 0FFh
		db  33h	; 3
		db 0FFh
		db 0F3h	; Û
		db 0FFh
		db 0FFh
		db  90h	; ê
		db    0
		db    1
		db  80h	; Ä
		db    4
		db 0FFh
		db  24h	; $
		db  92h	; í
		db  4Fh	; O
		db  99h	; ô
		db  91h	; ë
		db 0F1h	; Ò
		db    0
		db    8
		db  7Fh	; 
		db 0CBh	; À
		db  81h	; Å
		db    0
		db    0
		db    2
		db  10h
		db  0Fh
		db  84h	; Ñ
		db  40h	; @
		db  1Bh
		db    0
		db    1
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    4
		db  7Fh	; 
		db 0FFh
		db 0E7h	; Á
		db  93h	; ì
		db 0FFh
		db 0FFh
		db 0F1h	; Ò
		db    0
		db  1Ch
		db 0C9h	; …
		db 0ACh	; ¨
		db  80h	; Ä
		db    2
		db    0
		db    8
		db 0C0h	; ¿
		db 0E0h	; ‡
		db 0ECh	; Ï
		db 0D8h	; ÿ
		db  3Fh	; ?
		db 0E0h	; ‡
		db    0
		db  40h	; @
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    8
		db    0
		db  11h
		db  0Bh
		db 0C9h	; …
		db  14h
		db 0C4h	; ƒ
		db    0
		db  40h	; @
		db  11h
		db    0
		db  90h	; ê
		db  80h	; Ä
		db    0
		db    0
		db    4
		db    0
		db  0Eh
		db    1
		db  24h	; $
		db  80h	; Ä
		db  0Eh
		db    0
		db    0
		db    3
		db 0C0h	; ¿
		db    0
		db    0
		db 0E0h	; ‡
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db 0FCh	; ¸
		db  7Fh	; 
		db  84h	; Ñ
		db    0
		db  20h
		db  0Fh
		db    8
		db  83h	; É
		db 0C0h	; ¿
		db    0
		db    0
		db  1Fh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    7
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  10h
		db  4Fh	; O
		db 0A3h	; £
		db  83h	; É
		db 0F0h	; 
		db 0E4h	; ‰
		db  81h	; Å
		db  40h	; @
		db  20h
		db    7
		db 0FFh
		db 0F1h	; Ò
		db  80h	; Ä
		db    0
		db    1
		db  7Fh	; 
		db 0FFh
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0FFh
		db 0F0h	; 
		db  0Fh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    4
		db  40h	; @
		db  11h
		db  3Ch	; <
		db  63h	; c
		db  90h	; ê
		db  80h	; Ä
		db    8
		db  80h	; Ä
		db    0
		db    1
		db 0D8h	; ÿ
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    8
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  40h	; @
		db    0
		db    0
		db    0
		db  18h
		db  57h	; W
		db  80h	; Ä
		db    0
		db    3
		db  13h
		db 0FFh
		db  3Fh	; ?
		db  22h	; "
		db  64h	; d
		db  7Fh	; 
		db 0FFh
		db  10h
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    3
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db 0FFh
		db 0F2h	; Ú
		db  80h	; Ä
		db    0
		db    0
		db    0
		db  2Bh	; +
		db 0F0h	; 
		db  10h
		db  0Ch
		db  0Ch
		db  11h
		db 0FFh
		db  39h	; 9
		db  84h	; Ñ
		db  4Fh	; O
		db  18h
		db 0FFh
		db  10h
		db    0
		db    1
		db  80h	; Ä
		db    4
		db 0FFh
		db  24h	; $
		db  92h	; í
		db  63h	; c
		db  99h	; ô
		db  93h	; ì
		db 0F9h	; ˘
		db    0
		db  1Fh
		db  80h	; Ä
		db  3Ah	; :
		db  80h	; Ä
		db  80h	; Ä
		db    0
		db    2
		db  10h
		db    1
		db  84h	; Ñ
		db 0C0h	; ¿
		db  1Ch
		db 0E0h	; ‡
		db    1
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    2
		db  3Fh	; ?
		db 0FFh
		db 0E1h	; ·
		db  90h	; ê
		db 0FFh
		db 0FFh
		db 0E2h	; ‚
		db    0
		db  0Eh
		db 0F3h	; Û
		db  48h	; H
		db  90h	; ê
		db    2
		db    0
		db    8
		db 0C0h	; ¿
		db 0E0h	; ‡
		db  93h	; ì
		db  0Fh
		db 0FFh
		db    0
		db    0
		db  40h	; @
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    8
		db    0
		db  23h	; #
		db    4
		db    3
		db  3Ch	; <
		db  88h	; à
		db    0
		db  40h	; @
		db  11h
		db    0
		db  91h	; ë
		db  80h	; Ä
		db    0
		db    0
		db    8
		db    0
		db  30h	; 0
		db    1
		db  3Ch	; <
		db  90h	; ê
		db  3Fh	; ?
		db  80h	; Ä
		db    0
		db    3
		db 0C0h	; ¿
		db    0
		db    0
		db  3Ch	; <
		db  80h	; Ä
		db    0
		db    0
		db  10h
		db  83h	; É
		db  80h	; Ä
		db  6Ch	; l
		db 0FCh	; ¸
		db  7Fh	; 
		db  92h	; í
		db    0
		db  20h
		db  0Fh
		db    0
		db  0Fh
		db 0E0h	; ‡
		db    0
		db    0
		db  1Fh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    7
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    8
		db  31h	; 1
		db  21h	; !
		db  87h	; á
		db 0E1h	; ·
		db 0C4h	; ƒ
		db  81h	; Å
		db 0C0h	; ¿
		db  40h	; @
		db    3
		db 0FFh
		db 0F0h	; 
		db 0E0h	; ‡
		db    0
		db    3
		db  7Fh	; 
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    7
		db 0FFh
		db 0F0h	; 
		db  0Fh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db    4
		db  80h	; Ä
		db  11h
		db  7Ch	; |
		db  7Fh	; 
		db  18h
		db  80h	; Ä
		db  7Ch	; |
		db  80h	; Ä
		db    0
		db    1
		db 0BCh	; º
		db    0
		db    0
		db    0
		db    0
		db  0Fh
		db 0FFh
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  40h	; @
		db    0
		db    0
		db    0
		db  30h	; 0
		db 0ABh	; ´
		db    0
		db    0
		db    0
		db 0D3h	; ”
		db 0FFh
		db  3Fh	; ?
		db  32h	; 2
		db  64h	; d
		db 0FFh
		db 0FFh
		db  90h	; ê
		db    0
		db    1
		db  80h	; Ä
		db    0
		db  1Ch
		db    0
		db    0
		db  7Fh	; 
		db 0FFh
		db 0FEh	; ˛
		db    0
		db    0
		db 0E0h	; ‡
		db    0
		db  0Eh
		db  80h	; Ä
		db    0
		db    0
		db    0
		db  57h	; W
		db 0F8h	; ¯
		db  10h
		db    8
		db  0Ch
		db    8
		db 0FFh
		db  2Dh	; -
		db  24h	; $
		db  92h	; í
		db  49h	; I
		db 0FEh	; ˛
		db  20h
		db    0
		db    1
		db  80h	; Ä
		db    4
		db 0FFh
		db  24h	; $
		db  90h	; ê
		db 0F9h	; ˘
		db  99h	; ô
		db  93h	; ì
		db 0F9h	; ˘
		db  0Fh
		db  60h	; `
		db    0
		db  0Ah
		db  80h	; Ä
		db  40h	; @
		db    0
		db    4
		db  20h
		db  0Eh
		db  92h	; í
		db 0E0h	; ‡
		db  9Fh	; ü
		db 0D0h	; –
		db    0
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    1
		db  1Fh
		db 0FFh
		db 0E6h	; Ê
		db  93h	; ì
		db 0FFh
		db 0FFh
		db 0C4h	; ƒ
		db    0
		db  1Eh
		db  43h	; C
		db  48h	; H
		db 0BAh	; ∫
		db    1
		db    0
		db    8
		db 0BFh	; ø
		db 0EFh	; Ô
		db 0ECh	; Ï
		db 0FCh	; ¸
		db 0FCh	; ¸
		db 0FCh	; ¸
		db    0
		db  40h	; @
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    8
		db    0
		db 0C7h	; «
		db  87h	; á
		db  87h	; á
		db  33h	; 3
		db  90h	; ê
		db    0
		db  40h	; @
		db  11h
		db    1
		db  93h	; ì
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db 0F0h	; 
		db    1
		db 0FFh
		db 0F0h	; 
		db  7Dh	; }
		db 0E0h	; ‡
		db    0
		db    3
		db 0C0h	; ¿
		db    0
		db    0
		db    7
		db 0C0h	; ¿
		db    0
		db    0
		db  10h
		db  93h	; ì
		db  60h	; `
		db  13h
		db  18h
		db  7Eh	; ~
		db 0B1h	; ±
		db    0
		db  20h
		db  0Fh
		db    0
		db  1Ch
		db  70h	; p
		db    0
		db  80h	; Ä
		db  37h	; 7
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    7
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    8
		db  21h	; !
		db  21h	; !
		db  87h	; á
		db 0E1h	; ·
		db 0C8h	; »
		db  80h	; Ä
		db 0C0h	; ¿
		db  40h	; @
		db    3
		db 0FFh
		db 0F8h	; ¯
		db  80h	; Ä
		db  1Eh
		db  36h	; 6
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db 0FFh
		db 0F0h	; 
		db  0Fh
		db 0FFh
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    4
		db  80h	; Ä
		db  12h
		db  7Fh	; 
		db  81h	; Å
		db  8Ch	; å
		db  80h	; Ä
		db  83h	; É
		db  80h	; Ä
		db    0
		db    3
		db  5Ch	; \
		db    0
		db    0
		db    0
		db    0
		db  70h	; p
		db    0
		db    7
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  40h	; @
		db    0
		db    0
		db    0
		db  68h	; h
		db  5Fh	; _
		db    0
		db    0
		db    0
		db  33h	; 3
		db 0FFh
		db  3Fh	; ?
		db  32h	; 2
		db  64h	; d
		db 0FFh
		db 0FFh
		db  90h	; ê
		db    0
		db    1
		db  80h	; Ä
		db    0
		db  60h	; `
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    1
		db 0C0h	; ¿
		db    3
		db    0
		db    0
		db    5
		db  80h	; Ä
		db    0
		db    0
		db    0
		db  4Eh	; N
		db 0C4h	; ƒ
		db  20h
		db  9Ch	; ú
		db  0Ch
		db    4
		db  7Fh	; 
		db    9
		db  24h	; $
		db  92h	; í
		db  49h	; I
		db 0FCh	; ¸
		db  40h	; @
		db    0
		db    1
		db  80h	; Ä
		db    4
		db 0FFh
		db  24h	; $
		db  93h	; ì
		db 0F9h	; ˘
		db  99h	; ô
		db  93h	; ì
		db 0F9h	; ˘
		db  10h
		db  80h	; Ä
		db    0
		db  12h
		db  80h	; Ä
		db  20h
		db    0
		db    4
		db  20h
		db  3Fh	; ?
		db  92h	; í
		db 0D1h	; —
		db 0FFh
		db  80h	; Ä
		db    0
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db  87h	; á
		db 0FFh
		db 0F1h	; Ò
		db  93h	; ì
		db 0FFh
		db 0FFh
		db    8
		db    7
		db  14h
		db    3
		db  48h	; H
		db 0F7h	; ˜
		db    1
		db    0
		db    8
		db 0C0h	; ¿
		db  70h	; p
		db  10h
		db  13h
		db 0F3h	; Û
		db    3
		db    0
		db  40h	; @
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    9
		db 0FFh
		db  1Ch
		db  64h	; d
		db  1Fh
		db  3Ch	; <
		db 0E0h	; ‡
		db    0
		db  40h	; @
		db  11h
		db    1
		db  9Fh	; ü
		db  80h	; Ä
		db    0
		db    0
		db    7
		db 0FFh
		db 0EFh	; Ô
		db  9Fh	; ü
		db 0FFh
		db 0F8h	; ¯
		db  4Eh	; N
		db  60h	; `
		db    0
		db    3
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  10h
		db 0FEh	; ˛
		db  1Ch
		db  63h	; c
		db  38h	; 8
		db  7Ch	; |
		db 0F8h	; ¯
		db  80h	; Ä
		db  20h
		db  0Fh
		db  80h	; Ä
		db  10h
		db 0FCh	; ¸
		db    0
		db  90h	; ê
		db  27h	; '
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    7
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    8
		db  22h	; "
		db  31h	; 1
		db  8Fh	; è
		db 0E1h	; ·
		db  88h	; à
		db  87h	; á
		db 0C0h	; ¿
		db  40h	; @
		db    1
		db 0FFh
		db 0F8h	; ¯
		db    0
		db  21h	; !
		db  5Dh	; ]
		db 0FFh
		db 0FEh	; ˛
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0F0h	; 
		db  0Fh
		db 0FFh
		db 0F8h	; ¯
		db    0
		db    0
		db    0
		db    0
		db    2
		db  80h	; Ä
		db  12h
		db 0F4h	; Ù
		db  82h	; Ç
		db 0CEh	; Œ
		db  81h	; Å
		db    1
		db    0
		db    0
		db    2
		db 0ACh	; ¨
		db    0
		db    0
		db    0
		db    1
		db  83h	; É
		db 0FFh
		db 0F0h	; 
		db    0
		db    0
		db  1Ch
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  40h	; @
		db    0
		db    0
		db    0
		db  50h	; P
		db  3Fh	; ?
		db    0
		db 0FFh
		db 0E0h	; ‡
		db  13h
		db 0FFh
		db  1Dh
		db  32h	; 2
		db  64h	; d
		db 0FFh
		db 0FFh
		db  90h	; ê
		db    0
		db    1
		db  80h	; Ä
		db    0
		db  87h	; á
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db  30h	; 0
		db  0Ch
		db    7
		db 0FCh	; ¸
		db    5
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db  85h	; Ö
		db  3Ch	; <
		db  21h	; !
		db  10h
		db  28h	; (
		db    2
		db  1Fh
		db  23h	; #
		db  84h	; Ñ
		db  93h	; ì
		db  19h
		db 0F0h	; 
		db  80h	; Ä
		db    0
		db    1
		db  80h	; Ä
		db    4
		db 0FFh
		db  9Eh	; û
		db  18h
		db  43h	; C
		db  9Ch	; ú
		db  33h	; 3
		db 0F9h	; ˘
		db  13h
		db    0
		db    0
		db  16h
		db  80h	; Ä
		db  10h
		db    0
		db    4
		db  7Fh	; 
		db 0FFh
		db  89h	; â
		db  86h	; Ü
		db  3Fh	; ?
		db    0
		db    0
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db  60h	; `
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db  30h	; 0
		db    8
		db  94h	; î
		db    3
		db  98h	; ò
		db 0EEh	; Ó
		db  80h	; Ä
		db  80h	; Ä
		db  10h
		db 0FFh
		db 0E0h	; ‡
		db  0Fh
		db 0F0h	; 
		db 0ECh	; Ï
		db    0
		db 0FFh
		db 0DFh	; ﬂ
		db 0E0h	; ‡
		db 0C3h	; √
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    7
		db 0C0h	; ¿
		db    0
		db    0
		db  0Ah
		db  0Ch
		db  60h	; `
		db  1Eh
		db  7Ah	; z
		db  3Eh	; >
		db 0E0h	; ‡
		db    0
		db  40h	; @
		db  13h
		db    1
		db  9Fh	; ü
		db  80h	; Ä
		db    0
		db    0
		db  10h
		db 0F0h	; 
		db  13h
		db  7Fh	; 
		db 0FFh
		db  9Ch	; ú
		db  26h	; &
		db    0
		db    0
		db    3
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  11h
		db  0Ch
		db  7Fh	; 
		db  83h	; É
		db  68h	; h
		db 0F8h	; ¯
		db 0CCh	; Ã
		db  80h	; Ä
		db  20h
		db  0Fh
		db 0F0h	; 
		db  0Fh
		db 0FFh
		db    3
		db  10h
		db  6Fh	; o
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    7
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    8
		db  22h	; "
		db  11h
		db  8Fh	; è
		db  61h	; a
		db  90h	; ê
		db  80h	; Ä
		db 0C0h	; ¿
		db  40h	; @
		db    1
		db 0FFh
		db 0FCh	; ¸
		db    0
		db  40h	; @
		db  8Fh	; è
		db 0FFh
		db 0FEh	; ˛
		db    0
		db    0
		db    0
		db    0
		db    0
		db  7Fh	; 
		db 0FFh
		db 0F0h	; 
		db  0Fh
		db 0FFh
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db    0
		db    2
		db  80h	; Ä
		db  24h	; $
		db 0F5h	; ı
		db 0F4h	; Ù
		db  67h	; g
		db  86h	; Ü
		db    1
		db    0
		db    0
		db 0FFh
		db 0FEh	; ˛
		db    0
		db  80h	; Ä
		db  8Dh	; ç
		db 0FFh
		db 0FCh	; ¸
		db    0
		db    3
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    1
		db  80h	; Ä
		db  25h	; %
		db 0F3h	; Û
		db    0
		db  3Fh	; ?
		db 0FCh	; ¸
		db  2Eh	; .
		db    0
		db    0
		db    3
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db 0FFh
		db 0F0h	; 
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0FFh
		db  1Fh
		db 0F8h	; ¯
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db    0
		db  0Fh
		db 0FFh
		db    4
		db  0Fh
		db  10h
		db  7Fh	; 
		db 0F4h	; Ù
		db  83h	; É
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  98h	; ò
		db  81h	; Å
		db    0
		db    7
		db 0EFh	; Ô
		db 0B7h	; ∑
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0EDh	; Ì
		db 0F7h	; ˜
		db 0E0h	; ‡
		db    0
		db  81h	; Å
		db  19h
		db    0
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db  1Fh
		db 0E0h	; ‡
		db    0
		db    0
		db    3
		db 0FCh	; ¸
		db  0Fh
		db 0FDh	; ˝
		db 0F3h	; Û
		db 0BFh	; ø
		db 0F8h	; ¯
		db  1Fh
		db 0FDh	; ˝
		db 0CFh	; œ
		db 0BFh	; ø
		db 0F0h	; 
		db  7Fh	; 
		db  80h	; Ä
		db    0
		db    0
		db  0Fh
		db 0F0h	; 
		db  1Fh
		db 0FFh
		db 0FEh	; ˛
		db    0
		db    0
		db  7Eh	; ~
		db  0Fh
		db  9Fh	; ü
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F7h	; ˜
		db  1Fh
		db  6Eh	; n
		db 0EDh	; Ì
		db 0B7h	; ∑
		db  76h	; v
		db 0F8h	; ¯
		db 0EFh	; Ô
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F3h	; Û
		db 0E0h	; ‡
		db 0FEh	; ˛
		db    0
		db    1
		db 0FFh
		db  8Fh	; è
		db 0C0h	; ¿
		db    2
		db    0
		db    0
		db    3
		db 0C0h	; ¿
		db    0
		db    7
		db 0FFh
		db 0ECh	; Ï
		db  13h
		db 0FFh
		db 0FFh
		db 0C8h	; »
		db  77h	; w
		db 0FFh
		db 0E0h	; ‡
		db    3
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db    7
		db 0E3h	; „
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0E0h	; ‡
		db    0
		db  81h	; Å
		db    1
		db    0
		db    1
		db 0FFh
		db  80h	; Ä
		db  3Eh	; >
		db 0E7h	; Á
		db 0E7h	; Á
		db  7Ch	; |
		db    1
		db 0FFh
		db  80h	; Ä
		db  80h	; Ä
		db  81h	; Å
		db    0
		db 0C0h	; ¿
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    3
		db    0
		db    0
		db    0
		db 0C1h	; ¡
		db    0
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db  1Fh
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db    0
		db    0
		db    1
		db    0
		db  86h	; Ü
		db  8Fh	; è
		db 0FCh	; ¸
		db  60h	; `
		db    0
		db  40h	; @
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db    0
		db  80h	; Ä
		db  0Fh
		db 0FFh
		db 0FCh	; ¸
		db    0
		db    7
		db 0FFh
		db    0
		db    0
		db    0
		db  1Fh
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db    0
		db    0
		db    0
		db 0FFh
		db 0E0h	; ‡
		db    1
		db  80h	; Ä
		db  4Bh	; K
		db 0F1h	; Ò
		db    0
		db  18h
		db  0Eh
		db    2
		db    0
		db    0
		db    1
		db 0FFh
		db  80h	; Ä
		db    1
		db    9
		db 0FEh	; ˛
		db    0
		db  80h	; Ä
		db  20h
		db    0
		db  0Fh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0E7h	; Á
		db 0E7h	; Á
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db    0
		db    4
		db    1
		db    2
		db    7
		db  10h
		db  7Eh	; ~
		db    4
		db  81h	; Å
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0A4h	; §
		db  41h	; A
		db    0
		db    7
		db 0F7h	; ˜
		db 0D8h	; ÿ
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  1Bh
		db 0EFh	; Ô
		db 0E0h	; ‡
		db    0
		db  82h	; Ç
		db  25h	; %
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0E7h	; Á
		db 0FFh
		db 0F8h	; ¯
		db  0Fh
		db 0E0h	; ‡
		db    0
		db    0
		db  0Fh
		db 0FFh
		db 0C3h	; √
		db 0F9h	; ˘
		db 0E7h	; Á
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db 0E7h	; Á
		db  9Fh	; ü
		db  87h	; á
		db 0FFh
		db 0F0h	; 
		db    0
		db    0
		db  0Fh
		db 0E0h	; ‡
		db  3Fh	; ?
		db 0FFh
		db 0CFh	; œ
		db    0
		db    0
		db 0FCh	; ¸
		db    3
		db  9Fh	; ü
		db 0FCh	; ¸
		db    0
		db    1
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db    0
		db  7Fh	; 
		db 0FFh
		db 0F9h	; ˘
		db 0C7h	; «
		db 0EFh	; Ô
		db  45h	; E
		db 0A2h	; ¢
		db 0F7h	; ˜
		db 0E3h	; „
		db  9Fh	; ü
		db 0FFh
		db 0FCh	; ¸
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db    0
		db    0
		db  7Fh	; 
		db 0F3h	; Û
		db  80h	; Ä
		db  7Fh	; 
		db    0
		db    0
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db    2
		db    0
		db    0
		db    4
		db  38h	; 8
		db    0
		db    7
		db 0FFh
		db 0D8h	; ÿ
		db    9
		db 0FFh
		db 0FFh
		db  90h	; ê
		db  1Bh
		db 0FFh
		db 0E0h	; ‡
		db  1Ch
		db  20h
		db    0
		db    0
		db    0
		db    0
		db    3
		db 0FFh
		db 0FEh	; ˛
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0E0h	; ‡
		db    0
		db 0A6h	; ¶
		db  31h	; 1
		db    0
		db    0
		db 0FFh
		db 0C0h	; ¿
		db  3Ch	; <
		db 0E7h	; Á
		db 0E7h	; Á
		db  3Ch	; <
		db    3
		db 0FFh
		db    0
		db  8Ch	; å
		db  61h	; a
		db    3
		db    0
		db    0
		db    0
		db    0
		db  60h	; `
		db    0
		db    0
		db    0
		db    0
		db    0
		db  0Ch
		db    0
		db    0
		db    0
		db 0E1h	; ·
		db    0
		db    0
		db    0
		db    0
		db    0
		db  0Fh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db    0
		db    0
		db    1
		db    0
		db  92h	; í
		db  48h	; H
		db    7
		db  10h
		db    0
		db  40h	; @
		db    0
		db    0
		db    0
		db  7Fh	; 
		db 0FFh
		db  83h	; É
		db    0
		db  0Dh
		db 0FFh
		db 0F8h	; ¯
		db    0
		db    3
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    3
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db 0C0h	; ¿
		db  97h	; ó
		db 0F0h	; 
		db 0F2h	; Ú
		db  0Ch
		db    7
		db    4
		db    0
		db    0
		db    0
		db 0FFh
		db  80h	; Ä
		db    1
		db    9
		db 0FCh	; ¸
		db    0
		db 0BEh	; æ
		db  40h	; @
		db    0
		db    3
		db 0C0h	; ¿
		db 0FFh
		db 0FFh
		db 0FBh	; ˚
		db 0DFh	; ﬂ
		db 0FFh
		db 0FFh
		db    3
		db 0C0h	; ¿
		db    0
		db    2
		db  7Dh	; }
		db    1
		db    7
		db  10h
		db  4Eh	; N
		db    4
		db  82h	; Ç
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0C2h	; ¬
		db  22h	; "
		db    0
		db    7
		db 0F7h	; ˜
		db 0EFh	; Ô
		db  0Fh
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db 0F7h	; ˜
		db 0EFh	; Ô
		db 0E0h	; ‡
		db    0
		db  44h	; D
		db  43h	; C
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0CFh	; œ
		db  83h	; É
		db 0FEh	; ˛
		db    7
		db 0FCh	; ¸
		db    0
		db    0
		db  1Fh
		db 0FFh
		db 0FFh
		db 0FBh	; ˚
		db 0C7h	; «
		db  7Fh	; 
		db  0Fh
		db 0F0h	; 
		db 0FEh	; ˛
		db 0E3h	; „
		db 0DFh	; ﬂ
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db    0
		db    0
		db  7Fh	; 
		db 0C0h	; ¿
		db 0FFh
		db  83h	; É
		db 0E7h	; Á
		db    0
		db    0
		db 0FCh	; ¸
		db  0Bh
		db  9Fh	; ü
		db 0F8h	; ¯
		db  30h	; 0
		db    0
		db    1
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    0
		db  0Fh
		db 0FEh	; ˛
		db 0F3h	; Û
		db 0EFh	; Ô
		db  45h	; E
		db 0A2h	; ¢
		db 0F7h	; ˜
		db 0CFh	; œ
		db  7Fh	; 
		db 0F0h	; 
		db    0
		db    0
		db  0Fh
		db 0FFh
		db    0
		db    0
		db  18h
		db  3Fh	; ?
		db 0F3h	; Û
		db 0A0h	; †
		db  7Fh	; 
		db    0
		db    0
		db  7Fh	; 
		db 0FFh
		db    0
		db    3
		db    0
		db    0
		db    8
		db  14h
		db    0
		db    7
		db 0FFh
		db 0A0h	; †
		db    9
		db 0FFh
		db 0FFh
		db  90h	; ê
		db    5
		db 0FFh
		db 0E0h	; ‡
		db  28h	; (
		db  10h
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0FFh
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  70h	; p
		db    0
		db 0BEh	; æ
		db  4Ah	; J
		db    0
		db    0
		db 0FFh
		db 0E0h	; ‡
		db  7Ch	; |
		db  6Fh	; o
		db 0F6h	; ˆ
		db  3Eh	; >
		db    7
		db 0FFh
		db    0
		db  52h	; R
		db  7Dh	; }
		db    4
		db    0
		db    0
		db    0
		db    0
		db  10h
		db    0
		db    0
		db    0
		db    0
		db    0
		db  10h
		db    0
		db    0
		db    0
		db 0FFh
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    7
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    0
		db    2
		db    0
		db  90h	; ê
		db  4Fh	; O
		db  70h	; p
		db  88h	; à
		db    0
		db  20h
		db    0
		db    0
		db    0
		db  7Fh	; 
		db 0FFh
		db  8Fh	; è
		db    0
		db  0Dh
		db 0FFh
		db 0F8h	; ¯
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db  3Fh	; ?
		db 0FCh	; ¸
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db 0E3h	; „
		db  0Fh
		db 0D1h	; —
		db    4
		db  0Ch
		db    3
		db    4
		db    0
		db    0
		db    0
		db  7Fh	; 
		db  80h	; Ä
		db    1
		db    9
		db 0F8h	; ¯
		db    0
		db 0BCh	; º
		db  80h	; Ä
		db    0
		db    1
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db    0
		db    1
		db  3Dh	; =
		db    0
		db  87h	; á
		db  10h
		db  46h	; F
		db    8
		db  84h	; Ñ
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  8Ah	; ä
		db  1Eh
		db    0
		db    7
		db 0FBh	; ˚
		db 0F3h	; Û
		db 0F0h	; 
		db 0FFh
		db 0FFh
		db  0Fh
		db 0CFh	; œ
		db 0DFh	; ﬂ
		db 0E0h	; ‡
		db    0
		db  78h	; x
		db  51h	; Q
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    3
		db 0CFh	; œ
		db    0
		db  7Fh	; 
		db  81h	; Å
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db  3Fh	; ?
		db  1Fh
		db 0FFh
		db 0FBh	; ˚
		db 0CEh	; Œ
		db 0FCh	; ¸
		db 0F3h	; Û
		db 0CFh	; œ
		db  3Fh	; ?
		db  73h	; s
		db 0DFh	; ﬂ
		db 0FFh
		db 0F1h	; Ò
		db 0FCh	; ¸
		db    7
		db 0FFh
		db 0FFh
		db    3
		db 0FCh	; ¸
		db    1
		db 0E7h	; Á
		db  80h	; Ä
		db    0
		db  7Eh	; ~
		db  1Bh
		db  9Fh	; ü
		db 0F8h	; ¯
		db  18h
		db    0
		db    0
		db  7Fh	; 
		db  80h	; Ä
		db    0
		db    0
		db  0Fh
		db 0CFh	; œ
		db  39h	; 9
		db 0EFh	; Ô
		db  47h	; G
		db 0E2h	; ‚
		db 0F7h	; ˜
		db  9Ch	; ú
		db 0F3h	; Û
		db 0F0h	; 
		db    0
		db    0
		db    3
		db 0FCh	; ¸
		db    0
		db    0
		db  30h	; 0
		db  3Fh	; ?
		db 0F3h	; Û
		db 0B0h	; ∞
		db 0FEh	; ˛
		db    0
		db    0
		db  3Fh	; ?
		db 0FCh	; ¸
		db    0
		db    1
		db    0
		db    0
		db  0Ch
		db  1Ah
		db    0
		db    3
		db 0FFh
		db 0C0h	; ¿
		db    9
		db 0FFh
		db 0FFh
		db  90h	; ê
		db    3
		db 0FFh
		db 0C0h	; ¿
		db  58h	; X
		db  30h	; 0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  7Fh	; 
		db 0F8h	; ¯
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  70h	; p
		db    0
		db 0BCh	; º
		db  9Ch	; ú
		db    0
		db    0
		db  7Fh	; 
		db 0F8h	; ¯
		db 0FCh	; ¸
		db  7Fh	; 
		db 0FEh	; ˛
		db  3Fh	; ?
		db  1Fh
		db 0FEh	; ˛
		db    0
		db  39h	; 9
		db  3Dh	; =
		db    8
		db    0
		db  80h	; Ä
		db    0
		db    0
		db    8
		db    0
		db    0
		db    0
		db    0
		db    0
		db  20h
		db    0
		db    0
		db    0
		db 0C0h	; ¿
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    3
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db    2
		db  0Fh
		db  98h	; ò
		db  34h	; 4
		db  80h	; Ä
		db  44h	; D
		db    0
		db  20h
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db 0FFh
		db  83h	; É
		db  80h	; Ä
		db  9Dh	; ù
		db 0FFh
		db 0F0h	; 
		db    0
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db  0Fh
		db 0F0h	; 
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db    0
		db    0
		db  7Ch	; |
		db  1Fh
		db 0D1h	; —
		db    0
		db  0Fh
		db 0FFh
		db    8
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db  80h	; Ä
		db    1
		db    9
		db 0F0h	; 
		db    0
		db 0BCh	; º
		db  9Ch	; ú
		db    0
		db    0
		db 0FFh
		db  50h	; P
		db  0Fh
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db  0Ah
		db 0FFh
		db  40h	; @
		db    0
		db  39h	; 9
		db  3Dh	; =
		db    0
		db  63h	; c
		db  10h
		db  86h	; Ü
		db    8
		db  98h	; ò
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  0Fh
		db  80h	; Ä
		db    0
		db    0
		db  0Ch
		db  1Ah
		db    0
		db  0Fh
		db 0CCh	; Ã
		db  7Fh	; 
		db 0FFh
		db 0F0h	; 
		db  0Fh
		db 0FFh
		db 0FEh	; ˛
		db  33h	; 3
		db 0F0h	; 
		db    0
		db  58h	; X
		db  30h	; 0
		db    0
		db    0
		db    3
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0F3h	; Û
		db  9Fh	; ü
		db    0
		db  0Fh
		db 0E0h	; ‡
		db  7Fh	; 
		db 0FFh
		db 0FCh	; ¸
		db  30h	; 0
		db    3
		db 0FFh
		db  39h	; 9
		db 0EEh	; Ó
		db 0FBh	; ˚
		db 0FCh	; ¸
		db  3Fh	; ?
		db 0DFh	; ﬂ
		db  77h	; w
		db  9Ch	; ú
		db 0FFh
		db  80h	; Ä
		db  1Ch
		db  7Fh	; 
		db 0FFh
		db 0FCh	; ¸
		db  0Fh
		db 0E0h	; ‡
		db    1
		db 0F3h	; Û
		db  9Fh	; ü
		db  80h	; Ä
		db  7Fh	; 
		db 0FBh	; ˚
		db  9Fh	; ü
		db 0FCh	; ¸
		db  78h	; x
		db    0
		db    0
		db  1Eh
		db    0
		db    0
		db    0
		db  0Fh
		db 0F7h	; ˜
		db 0CCh	; Ã
		db 0EFh	; Ô
		db 0CFh	; œ
		db 0F3h	; Û
		db 0F7h	; ˜
		db  33h	; 3
		db 0EFh	; Ô
		db 0F0h	; 
		db    0
		db    0
		db    0
		db 0F0h	; 
		db    0
		db    0
		db  3Ch	; <
		db  7Fh	; 
		db 0F3h	; Û
		db 0BFh	; ø
		db 0FEh	; ˛
		db    0
		db    0
		db  0Fh
		db 0E0h	; ‡
		db    0
		db    1
		db  80h	; Ä
		db    0
		db  8Ah	; ä
		db  1Eh
		db    0
		db    3
		db 0FFh
		db  87h	; á
		db 0EDh	; Ì
		db 0FFh
		db 0FFh
		db 0B7h	; ∑
		db 0E1h	; ·
		db 0FFh
		db 0C0h	; ¿
		db  78h	; x
		db  51h	; Q
		db    0
		db    0
		db  1Fh
		db 0FCh	; ¸
		db    0
		db  0Fh
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  7Fh	; 
		db 0F0h	; 
		db  78h	; x
		db    0
		db 0BCh	; º
		db  80h	; Ä
		db    0
		db    0
		db  7Fh	; 
		db 0FFh
		db 0FCh	; ¸
		db  24h	; $
		db  24h	; $
		db  3Fh	; ?
		db 0FFh
		db 0FEh	; ˛
		db    0
		db    1
		db  3Dh	; =
		db  10h
		db    1
		db  40h	; @
		db    0
		db    0
		db    4
		db    0
		db    0
		db    0
		db    0
		db    0
		db  40h	; @
		db    0
		db    0
		db  10h
		db 0C0h	; ¿
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db    0
		db    0
		db    4
		db  10h
		db  60h	; `
		db  14h
		db 0F9h	; ˘
		db  24h	; $
		db    0
		db  10h
		db    0
		db    0
		db    0
		db  1Fh
		db 0FFh
		db 0C1h	; ¡
		db 0C1h	; ¡
		db 0BDh	; Ω
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    0
		db  0Fh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0E7h	; Á
		db 0E7h	; Á
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db    0
		db    0
		db  27h	; '
		db 0FFh
		db  90h	; ê
		db 0F0h	; 
		db  0Ch
		db    3
		db  10h
		db    0
		db    0
		db    0
		db  0Fh
		db  80h	; Ä
		db    1
		db    9
		db 0C0h	; ¿
		db    0
		db 0BEh	; æ
		db  4Ah	; J
		db    0
		db    3
		db  7Fh	; 
		db  5Ch	; \
		db  0Fh
		db  3Fh	; ?
		db 0FCh	; ¸
		db 0F0h	; 
		db  3Ah	; :
		db 0FEh	; ˛
		db 0C0h	; ¿
		db    0
		db  52h	; R
		db  7Dh	; }
		db    0
		db  1Bh
		db  10h
		db  82h	; Ç
		db  10h
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    3
		db 0FEh	; ˛
		db  1Fh
		db 0E0h	; ‡
		db  70h	; p
		db    0
		db    8
		db  14h
		db    0
		db  0Fh
		db 0FFh
		db  3Fh	; ?
		db 0FFh
		db 0ECh	; Ï
		db  37h	; 7
		db 0FFh
		db 0FCh	; ¸
		db 0FFh
		db 0F0h	; 
		db    0
		db  28h	; (
		db  10h
		db    0
		db  1Ch
		db  0Fh
		db 0F0h	; 
		db 0FFh
		db  80h	; Ä
		db    0
		db    0
		db  0Fh
		db 0FFh
		db  9Eh	; û
		db    3
		db 0FFh
		db 0FCh	; ¸
		db  0Fh
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db    0
		db  7Fh	; 
		db 0FDh	; ˝
		db 0EEh	; Ó
		db 0F7h	; ˜
		db 0FFh
		db 0FFh
		db 0EFh	; Ô
		db  77h	; w
		db 0BFh	; ø
		db 0FCh	; ¸
		db    0
		db  0Fh
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db  7Fh	; 
		db 0FFh
		db  80h	; Ä
		db 0F3h	; Û
		db 0FFh
		db 0F0h	; 
		db  3Fh	; ?
		db 0FBh	; ˚
		db 0DFh	; ﬂ
		db 0FFh
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    7
		db 0FFh
		db 0CEh	; Œ
		db 0C7h	; «
		db 0EFh	; Ô
		db 0F7h	; ˜
		db 0E3h	; „
		db  73h	; s
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db 0FFh
		db 0F7h	; ˜
		db  9Fh	; ü
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db 0C2h	; ¬
		db  22h	; "
		db    0
		db    3
		db 0FFh
		db  1Fh
		db 0F4h	; Ù
		db 0EFh	; Ô
		db 0F7h	; ˜
		db  2Fh	; /
		db 0F8h	; ¯
		db 0FFh
		db 0C0h	; ¿
		db  44h	; D
		db  43h	; C
		db    0
		db    1
		db 0E0h	; ‡
		db    3
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    7
		db  80h	; Ä
		db  0Fh
		db  78h	; x
		db    0
		db 0BEh	; æ
		db  40h	; @
		db    0
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0FEh	; ˛
		db  1Fh
		db 0F8h	; ¯
		db  7Fh	; 
		db 0FFh
		db 0FCh	; ¸
		db    0
		db    2
		db  3Dh	; =
		db  20h
		db    2
		db  20h
		db    0
		db    0
		db    2
		db    0
		db    0
		db    0
		db    0
		db    0
		db  80h	; Ä
		db    7
		db 0F0h	; 
		db  28h	; (
		db 0FFh
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    4
		db  12h
		db    0
		db 0DCh	; ‹
		db  86h	; Ü
		db  22h	; "
		db    0
		db  10h
		db    0
		db    0
		db    0
		db  0Fh
		db 0FFh
		db 0C2h	; ¬
		db    1
		db  0Dh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db    3
		db 0C0h	; ¿
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    3
		db 0C0h	; ¿
		db    0
		db    0
		db  10h
		db  1Fh
		db  90h	; ê
		db  80h	; Ä
		db  0Ch
		db    7
		db  20h
		db    0
		db    0
		db    0
		db    3
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db 0A6h	; ¶
		db  31h	; 1
		db    0
		db    3
		db 0BFh	; ø
		db  6Fh	; o
		db  86h	; Ü
		db  1Fh
		db 0F8h	; ¯
		db  61h	; a
		db 0F6h	; ˆ
		db 0FDh	; ˝
		db 0C0h	; ¿
		db    0
		db  8Ch	; å
		db  65h	; e
		db    0
		db    7
		db  10h
		db  82h	; Ç
		db  11h
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db 0FFh
		db  81h	; Å
		db 0F8h	; ¯
		db 0FCh	; ¸
		db    0
		db    4
		db  38h	; 8
		db    0
		db  0Fh
		db 0FEh	; ˛
		db  7Fh	; 
		db 0F0h	; 
		db  7Eh	; ~
		db  7Eh	; ~
		db  0Fh
		db 0FEh	; ˛
		db  7Fh	; 
		db 0F0h	; 
		db    0
		db  1Ch
		db  20h
		db    0
		db  7Eh	; ~
		db  3Fh	; ?
		db    3
		db 0FFh
		db 0F0h	; 
		db    0
		db    0
		db  3Fh	; ?
		db 0FFh
		db  9Eh	; û
		db  1Fh
		db 0FFh
		db 0FFh
		db  83h	; É
		db 0FFh
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db  1Fh
		db 0FCh	; ¸
		db 0F6h	; ˆ
		db 0EFh	; Ô
		db 0FFh
		db 0FFh
		db 0F7h	; ˜
		db  6Fh	; o
		db  3Fh	; ?
		db 0F0h	; 
		db  0Fh
		db 0FFh
		db 0FFh
		db 0FFh
		db  83h	; É
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db 0F3h	; Û
		db 0FFh
		db 0FCh	; ¸
		db  0Fh
		db 0F1h	; Ò
		db 0DEh	; ﬁ
		db  7Fh	; 
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    7
		db 0F9h	; ˘
		db 0FEh	; ˛
		db  97h	; ó
		db 0EFh	; Ô
		db 0F7h	; ˜
		db 0E9h	; È
		db  7Fh	; 
		db  9Fh	; ü
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db 0FCh	; ¸
		db 0F7h	; ˜
		db  0Fh
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0C0h	; ¿
		db    0
		db 0A4h	; §
		db  41h	; A
		db    0
		db    1
		db 0FFh
		db  38h	; 8
		db 0FEh	; ˛
		db 0EFh	; Ô
		db 0F7h	; ˜
		db  7Fh	; 
		db  1Ch
		db 0FFh
		db  80h	; Ä
		db  82h	; Ç
		db  25h	; %
		db    0
		db  0Eh
		db    0
		db    0
		db  38h	; 8
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  38h	; 8
		db    0
		db    0
		db  3Ch	; <
		db    0
		db  80h	; Ä
		db  20h
		db    0
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db    1
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db    0
		db    4
		db    1
		db  40h	; @
		db  72h	; r
		db  10h
		db    0
		db    0
		db    1
		db    0
		db    0
		db    0
		db    0
		db    1
		db    2
		db  18h
		db  0Ch
		db  28h	; (
		db 0FFh
		db  90h	; ê
		db    0
		db    0
		db    0
		db    0
		db    0
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db    0
		db    0
		db    0
		db    8
		db  13h
		db  0Fh
		db    4
		db 0F9h	; ˘
		db  12h
		db    0
		db    8
		db    0
		db    0
		db    0
		db    7
		db 0FFh
		db 0C1h	; ¡
		db    3
		db  0Fh
		db 0FFh
		db  80h	; Ä
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db 0FFh
		db 0FFh
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    8
		db  0Fh
		db  10h
		db 0E0h	; ‡
		db  1Fh
		db 0FEh	; ˛
		db  40h	; @
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db  81h	; Å
		db    1
		db    0
		db    3
		db 0DFh	; ﬂ
		db 0AFh	; Ø
		db 0F0h	; 
		db  3Fh	; ?
		db 0FCh	; ¸
		db  0Fh
		db 0F5h	; ı
		db 0FBh	; ˚
		db 0C0h	; ¿
		db    0
		db  80h	; Ä
		db  81h	; Å
		db    0
		db    1
		db 0D0h	; –
		db  82h	; Ç
		db  1Eh
		db    0
		db    0
		db    0
		db    0
		db    0
		db  7Fh	; 
		db 0FFh
		db 0E0h	; ‡
		db  7Dh	; }
		db 0F2h	; Ú
		db    0
		db    3
		db 0C0h	; ¿
		db    0
		db  0Fh
		db 0CCh	; Ã
		db 0FDh	; ˝
		db 0CFh	; œ
		db 0E7h	; Á
		db 0E7h	; Á
		db 0F3h	; Û
		db 0BFh	; ø
		db  33h	; 3
		db 0F0h	; 
		db    0
		db    3
		db 0C0h	; ¿
		db    0
		db  9Fh	; ü
		db  7Ch	; |
		db  0Fh
		db 0FFh
		db 0FCh	; ¸
		db    0
		db    0
		db  7Fh	; 
		db 0FFh
		db  9Eh	; û
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  3Eh	; >
		db  7Bh	; {
		db  6Eh	; n
		db 0EDh	; Ì
		db 0B7h	; ∑
		db  76h	; v
		db 0DEh	; ﬁ
		db  7Ch	; |
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db 0F3h	; Û
		db 0FFh
		db 0FEh	; ˛
		db    3
		db 0C1h	; ¡
		db 0FFh
		db  1Fh
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    7
		db 0FFh
		db 0F0h	; 
		db  13h
		db 0EFh	; Ô
		db 0F7h	; ˜
		db 0C8h	; »
		db  0Fh
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  0Fh
		db 0F1h	; Ò
		db 0FFh
		db    3
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0C0h	; ¿
		db    0
		db  98h	; ò
		db  81h	; Å
		db    0
		db    1
		db 0FFh
		db  10h
		db  7Eh	; ~
		db 0E7h	; Á
		db 0E7h	; Á
		db  7Eh	; ~
		db    8
		db 0FFh
		db  80h	; Ä
		db  81h	; Å
		db  19h
		db    0
		db  30h	; 0
		db    0
		db    0
		db    6
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0C0h	; ¿
		db    0
		db    0
		db  3Ch	; <
		db    0
		db 0FFh
		db 0F0h	; 
		db    0
		db    0
		db  1Fh
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db    7
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db    0
		db  0Fh
		db 0FFh
		db  80h	; Ä
		db  8Eh	; é
		db  90h	; ê
		db 0FFh
		db  80h	; Ä
		db    0
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    2
		db    5
		db  61h	; a
		db    3
		db  24h	; $
		db 0FFh
		db 0CCh	; Ã
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db    8
		db  13h
		db  10h
		db    8
		db  86h	; Ü
		db  52h	; R
		db    0
		db    8
		db    0
		db    0
		db    0
		db    4
		db    4
		db 0F9h	; ˘
		db    0
		db 0A4h	; §
		db  63h	; c
		db  4Ch	; L
		db    0
		db    0
		db    0
		db    0
		db    0
		db  0Fh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    8
		db  0Ch
		db  20h
		db    1
		db 0F1h	; Ò
		db  29h	; )
		db    0
		db    8
		db    0
		db    0
		db    0
		db  23h	; #
		db  11h
		db  3Ch	; <
		db 0F8h	; ¯
		db  44h	; D
		db 0E0h	; ‡
		db  87h	; á
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    6
		db    4
		db  7Fh	; 
		db 0FEh	; ˛
		db  20h
		db    0
		db    0
		db    0
		db    0
		db  20h
		db    1
		db    1
		db 0E0h	; ‡
		db    6
		db  19h
		db  84h	; Ñ
		db  86h	; Ü
		db    0
		db    0
		db    0
		db  80h	; Ä
		db  82h	; Ç
		db    0
		db  7Ch	; |
		db    2
		db  24h	; $
		db 0FFh
		db 0C3h	; √
		db  27h	; '
		db  9Ch	; ú
		db 0F8h	; ¯
		db  9Fh	; ü
		db 0FFh
		db  20h
		db  0Fh
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db  0Bh
		db 0FFh
		db 0E0h	; ‡
		db  1Dh
		db 0FFh
		db 0E6h	; Ê
		db  81h	; Å
		db    0
		db  79h	; y
		db  10h
		db    0
		db    1
		db    8
		db  84h	; Ñ
		db  27h	; '
		db 0EBh	; Î
		db  18h
		db  20h
		db  1Ch
		db    0
		db    0
		db    0
		db    0
		db    0
		db  38h	; 8
		db    0
		db  7Fh	; 
		db 0FEh	; ˛
		db    0
		db    0
		db    0
		db    0
		db    0
		db  70h	; p
		db  7Eh	; ~
		db  35h	; 5
		db  26h	; &
		db  7Fh	; 
		db  80h	; Ä
		db    1
		db    3
		db  84h	; Ñ
		db  80h	; Ä
		db    0
		db  80h	; Ä
		db    3
		db 0FFh
		db 0D5h	; ’
		db    2
		db  10h
		db    0
		db  10h
		db    0
		db    0
		db    0
		db    0
		db    0
		db    7
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db  0Ch
		db  90h	; ê
		db 0ADh	; ≠
		db  52h	; R
		db  57h	; W
		db 0F2h	; Ú
		db    0
		db  9Ch	; ú
		db    0
		db    0
		db    0
		db  20h
		db    0
		db 0FFh
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db  40h	; @
		db    0
		db    0
		db    0
		db    0
		db    0
		db  7Fh	; 
		db 0E4h	; ‰
		db  27h	; '
		db 0FEh	; ˛
		db    0
		db  10h
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db  7Ch	; |
		db  94h	; î
		db  98h	; ò
		db  7Fh	; 
		db  33h	; 3
		db    0
		db    0
		db    0
		db    1
		db  0Ah
		db  2Ah	; *
		db 0AAh	; ™
		db 0ECh	; Ï
		db    0
		db    8
		db    0
		db    0
		db    0
		db    0
		db    0
		db    7
		db 0FEh	; ˛
		db  0Ch
		db  30h	; 0
		db  7Fh	; 
		db 0E0h	; ‡
		db  9Fh	; ü
		db  92h	; í
		db  61h	; a
		db  3Ch	; <
		db  92h	; í
		db  7Fh	; 
		db 0F3h	; Û
		db 0FFh
		db 0FEh	; ˛
		db  0Ch
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db 0FFh
		db 0CFh	; œ
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0F3h	; Û
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  0Ch
		db  1Fh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db  60h	; `
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    4
		db    2
		db    2
		db    3
		db 0C2h	; ¬
		db  41h	; A
		db  43h	; C
		db    0
		db    0
		db    0
		db    0
		db    0
		db    3
		db 0FFh
		db 0FEh	; ˛
		db  7Fh	; 
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db  10h
		db  10h
		db    4
		db    3
		db  8Ch	; å
		db 0A1h	; °
		db    0
		db    4
		db    0
		db    0
		db    0
		db  42h	; B
		db 0E2h	; ‚
		db  30h	; 0
		db  18h
		db  48h	; H
		db  41h	; A
		db  1Fh
		db    1
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0FFh
		db 0E1h	; ·
		db    0
		db  1Fh
		db 0F8h	; ¯
		db    0
		db    0
		db    0
		db    0
		db    0
		db  20h
		db  7Eh	; ~
		db    1
		db 0E4h	; ‰
		db  8Fh	; è
		db    9
		db  85h	; Ö
		db    6
		db    0
		db    0
		db    0
		db  81h	; Å
		db    4
		db    0
		db    0
		db    4
		db  24h	; $
		db 0FFh
		db 0FFh
		db 0FFh
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0FFh
		db  20h
		db  0Fh
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db  13h
		db 0C0h	; ¿
		db 0E0h	; ‡
		db  29h	; )
		db 0B8h	; ∏
		db  32h	; 2
		db  91h	; ë
		db    0
		db    1
		db  70h	; p
		db    0
		db    1
		db    7
		db    4
		db  28h	; (
		db  1Ch
		db    8
		db  10h
		db    3
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db  7Fh	; 
		db 0FEh	; ˛
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FCh	; ¸
		db  1Ch
		db 0E5h	; Â
		db  28h	; (
		db  10h
		db    0
		db    2
		db  81h	; Å
		db    3
		db  80h	; Ä
		db    0
		db  80h	; Ä
		db    1
		db 0AAh	; ™
		db 0ABh	; ´
		db    2
		db  10h
		db    0
		db  10h
		db    0
		db    0
		db    0
		db    0
		db    0
		db    7
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db  0Fh
		db  90h	; ê
		db 0ADh	; ≠
		db  52h	; R
		db  54h	; T
		db 0F2h	; Ú
		db    1
		db  1Ch
		db    0
		db    0
		db    0
		db  10h
		db    1
		db  55h	; U
		db  54h	; T
		db    0
		db    0
		db    0
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db  7Fh	; 
		db 0E4h	; ‰
		db  27h	; '
		db 0FEh	; ˛
		db    0
		db  23h	; #
		db  80h	; Ä
		db 0FFh
		db 0FCh	; ¸
		db  9Fh	; ü
		db 0FEh	; ˛
		db  1Eh
		db  94h	; î
		db  98h	; ò
		db  7Fh	; 
		db  68h	; h
		db  80h	; Ä
		db    0
		db    0
		db    0
		db  94h	; î
		db  55h	; U
		db  55h	; U
		db  82h	; Ç
		db    0
		db  10h
		db    0
		db    0
		db    0
		db    0
		db    0
		db    7
		db 0F0h	; 
		db  0Ch
		db  30h	; 0
		db  0Fh
		db 0E0h	; ‡
		db  9Fh	; ü
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F2h	; Ú
		db    0
		db    1
		db  0Ch
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0FFh
		db 0F8h	; ¯
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0EDh	; Ì
		db 0FAh	; ˙
		db  2Ch	; ,
		db 0DFh	; ﬂ
		db  66h	; f
		db 0C7h	; «
		db    3
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    1
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    8
		db    1
		db  82h	; Ç
		db  30h	; 0
		db  42h	; B
		db  41h	; A
		db  43h	; C
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0F9h	; ˘
		db  9Fh	; ü
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db  10h
		db  63h	; c
		db    4
		db    7
		db    2
		db  61h	; a
		db    0
		db    4
		db    0
		db    0
		db    0
		db  41h	; A
		db  0Ch
		db  20h
		db    8
		db  50h	; P
		db  42h	; B
		db  3Fh	; ?
		db 0CFh	; œ
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db  80h	; Ä
		db  0Fh
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    0
		db  4Fh	; O
		db  84h	; Ñ
		db    1
		db 0FEh	; ˛
		db 0FFh
		db  95h	; ï
		db 0E6h	; Ê
		db    5
		db    0
		db    0
		db    1
		db    1
		db    8
		db    0
		db    0
		db    4
		db  24h	; $
		db 0FFh
		db  27h	; '
		db 0F2h	; Ú
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  20h
		db  0Fh
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db  14h
		db    0
		db  30h	; 0
		db 0C9h	; …
		db  91h	; ë
		db  1Eh
		db  91h	; ë
		db    7
		db    1
		db  18h
		db    0
		db    1
		db    1
		db    4
		db  30h	; 0
		db    8
		db    8
		db  10h
		db    0
		db    8
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    1
		db  90h	; ê
		db  79h	; y
		db  25h	; %
		db  28h	; (
		db  20h
		db    0
		db  81h	; Å
		db    1
		db    0
		db    0
		db    0
		db  40h	; @
		db    1
		db  15h
		db  55h	; U
		db    1
		db  10h
		db    0
		db  20h
		db    0
		db    0
		db    0
		db    0
		db    0
		db  0Fh
		db 0FFh
		db 0FFh
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    3
		db  60h	; `
		db  9Ah	; ö
		db  51h	; Q
		db  54h	; T
		db 0F1h	; Ò
		db    1
		db  2Ch	; ,
		db  1Eh
		db    0
		db    0
		db  10h
		db    2
		db 0AAh	; ™
		db 0AAh	; ™
		db    0
		db    0
		db    0
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0E4h	; ‰
		db  27h	; '
		db 0FFh
		db    0
		db  47h	; G
		db  92h	; í
		db  7Fh	; 
		db 0FCh	; ¸
		db 0FFh
		db 0FFh
		db  8Eh	; é
		db  94h	; î
		db  94h	; î
		db  7Fh	; 
		db  64h	; d
		db  40h	; @
		db    0
		db    0
		db    0
		db  5Ah	; Z
		db 0AAh	; ™
		db 0ABh	; ´
		db    1
		db    0
		db  20h
		db    0
		db    0
		db    0
		db    0
		db    0
		db  0Fh
		db 0F0h	; 
		db  1Ch
		db  38h	; 8
		db  0Fh
		db 0F0h	; 
		db  9Fh	; ü
		db  99h	; ô
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db 0FFh
		db 0F2h	; Ú
		db    0
		db    1
		db    4
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0D2h	; “
		db 0F5h	; ı
		db  55h	; U
		db  5Fh	; _
		db  55h	; U
		db  5Fh	; _
		db    0
		db  7Fh	; 
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    8
		db    2
		db    3
		db  0Fh
		db 0C2h	; ¬
		db  80h	; Ä
		db  83h	; É
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db 0E7h	; Á
		db 0E7h	; Á
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db    0
		db  10h
		db  8Ch	; å
		db  88h	; à
		db  1Fh
		db    0
		db  41h	; A
		db    0
		db    4
		db    0
		db    0
		db    0
		db  40h	; @
		db 0F0h	; 
		db  63h	; c
		db    8
		db  60h	; `
		db 0C4h	; ƒ
		db  7Fh	; 
		db  9Fh	; ü
		db    6
		db  64h	; d
		db  98h	; ò
		db  3Fh	; ?
		db 0FCh	; ¸
		db  40h	; @
		db  0Fh
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    0
		db  70h	; p
		db  38h	; 8
		db    3
		db  7Ch	; |
		db 0F9h	; ˘
		db  95h	; ï
		db  94h	; î
		db 0BDh	; Ω
		db    0
		db    0
		db    1
		db    1
		db    8
		db    0
		db    0
		db    8
		db  24h	; $
		db  7Fh	; 
		db  26h	; &
		db  12h
		db  49h	; I
		db  22h	; "
		db  63h	; c
		db 0FEh	; ˛
		db  20h
		db  1Fh
		db 0F8h	; ¯
		db    0
		db    0
		db    0
		db    0
		db  20h
		db    0
		db  0Fh
		db  19h
		db 0A3h	; £
		db  8Ch	; å
		db  91h	; ë
		db  38h	; 8
		db 0C0h	; ¿
		db 0ECh	; Ï
		db    0
		db    1
		db    0
		db  84h	; Ñ
		db  20h
		db    0
		db  18h
		db  10h
		db    0
		db    8
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    1
		db  90h	; ê
		db 0E2h	; ‚
		db  35h	; 5
		db  2Ch	; ,
		db  20h
		db  11h
		db    1
		db    1
		db    0
		db    0
		db    0
		db  40h	; @
		db    1
		db  8Ah	; ä
		db 0AAh	; ™
		db    1
		db  10h
		db    0
		db  20h
		db    0
		db    0
		db    0
		db    0
		db    0
		db  0Fh
		db 0E4h	; ‰
		db  27h	; '
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    3
		db    0
		db  8Ah	; ä
		db  50h	; P
		db  94h	; î
		db 0B1h	; ±
		db    0
		db  2Fh	; /
		db    9
		db    0
		db    0
		db    8
		db    5
		db  15h
		db  55h	; U
		db    0
		db    0
		db    1
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0E4h	; ‰
		db  27h	; '
		db 0FFh
		db    0
		db  8Fh	; è
		db  92h	; í
		db  63h	; c
		db  24h	; $
		db  90h	; ê
		db 0FFh
		db 0C7h	; «
		db  74h	; t
		db  94h	; î
		db  3Fh	; ?
		db  62h	; b
		db  40h	; @
		db    0
		db    0
		db    0
		db  35h	; 5
		db  55h	; U
		db  56h	; V
		db    0
		db  80h	; Ä
		db  40h	; @
		db    0
		db    0
		db    0
		db    0
		db    0
		db  0Fh
		db 0F0h	; 
		db  3Ch	; <
		db  3Ch	; <
		db  0Fh
		db 0F0h	; 
		db  9Fh	; ü
		db  9Ch	; ú
		db  90h	; ê
		db 0C2h	; ¬
		db  30h	; 0
		db 0FFh
		db 0F2h	; Ú
		db    0
		db    0
		db  84h	; Ñ
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0D6h	; ÷
		db 0F5h	; ı
		db  54h	; T
		db 0DFh	; ﬂ
		db  66h	; f
		db 0CFh	; œ
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  10h
		db    4
		db    4
		db  80h	; Ä
		db  42h	; B
		db  83h	; É
		db    0
		db  80h	; Ä
		db    2
		db    0
		db    0
		db    0
		db    0
		db  0Fh
		db  9Fh	; ü
		db 0F9h	; ˘
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db  11h
		db  10h
		db 0FCh	; ¸
		db  33h	; 3
		db 0F0h	; 
		db  29h	; )
		db    0
		db    4
		db    0
		db    0
		db    0
		db  40h	; @
		db  10h
		db  60h	; `
		db    8
		db  40h	; @
		db 0C4h	; ƒ
		db 0FFh
		db  3Fh	; ?
		db  22h	; "
		db  64h	; d
		db  73h	; s
		db  3Fh	; ?
		db 0FEh	; ˛
		db  20h
		db    7
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    1
		db  87h	; á
		db 0F0h	; 
		db    3
		db  0Ch
		db    1
		db  95h	; ï
		db  84h	; Ñ
		db  87h	; á
		db 0E0h	; ‡
		db    0
		db    1
		db    1
		db    8
		db    0
		db    0
		db  10h
		db  22h	; "
		db  3Fh	; ?
		db  24h	; $
		db  92h	; í
		db  19h
		db  27h	; '
		db 0C9h	; …
		db 0FCh	; ¸
		db  40h	; @
		db  1Fh
		db 0F8h	; ¯
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db  80h	; Ä
		db    0
		db  11h
		db 0AFh	; Ø
		db 0E6h	; Ê
		db 0C3h	; √
		db    0
		db  70h	; p
		db    2
		db    0
		db    1
		db    0
		db  82h	; Ç
		db  70h	; p
		db  18h
		db  14h
		db  10h
		db    0
		db    8
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    1
		db  7Fh	; 
		db 0C8h	; »
		db 0ADh	; ≠
		db  4Ah	; J
		db  50h	; P
		db  3Eh	; >
		db    2
		db    1
		db    0
		db    0
		db    0
		db  40h	; @
		db    1
		db  15h
		db  56h	; V
		db    0
		db  90h	; ê
		db    0
		db  20h
		db    0
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db 0E4h	; ‰
		db  27h	; '
		db 0F8h	; ¯
		db    0
		db    0
		db    0
		db    0
		db  10h
		db  80h	; Ä
		db 0CAh	;  
		db  50h	; P
		db  14h
		db 0B1h	; ±
		db    0
		db  48h	; H
		db 0F8h	; ¯
		db  80h	; Ä
		db    0
		db    8
		db    6
		db  2Ah	; *
		db 0AAh	; ™
		db  80h	; Ä
		db    0
		db    1
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0FFh
		db 0E4h	; ‰
		db  27h	; '
		db 0FFh
		db  80h	; Ä
		db  9Fh	; ü
		db  92h	; í
		db  49h	; I
		db  1Ch
		db  92h	; í
		db  7Fh	; 
		db 0E3h	; „
		db  56h	; V
		db  94h	; î
		db  3Eh	; >
		db  52h	; R
		db  40h	; @
		db    0
		db    0
		db    0
		db  1Ah
		db 0AAh	; ™
		db 0AEh	; Æ
		db    0
		db  40h	; @
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db 0F0h	; 
		db 0FCh	; ¸
		db  3Fh	; ?
		db  0Fh
		db 0F8h	; ¯
		db  8Fh	; è
		db  96h	; ñ
		db 0FCh	; ¸
		db  92h	; í
		db  64h	; d
		db 0FFh
		db 0E2h	; ‚
		db    0
		db    0
		db  41h	; A
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0D2h	; “
		db 0F1h	; Ò
		db  45h	; E
		db  5Fh	; _
		db  75h	; u
		db  77h	; w
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  10h
		db  0Ah
		db    8
		db  60h	; `
		db  41h	; A
		db 0EEh	; Ó
		db    3
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db  7Fh	; 
		db 0FEh	; ˛
		db    0
		db    0
		db    0
		db    0
		db    0
		db  20h
		db 0E0h	; ‡
		db  83h	; É
		db 0E7h	; Á
		db  0Fh
		db  29h	; )
		db  70h	; p
		db    2
		db    0
		db    0
		db    0
		db  80h	; Ä
		db  20h
		db  73h	; s
		db  98h	; ò
		db  81h	; Å
		db  44h	; D
		db 0FFh
		db  3Fh	; ?
		db  33h	; 3
		db  24h	; $
		db 0F3h	; Û
		db  3Fh	; ?
		db 0FFh
		db  20h
		db    7
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    2
		db  3Fh	; ?
		db 0F0h	; 
		db    5
		db  0Ch
		db    0
		db  95h	; ï
		db 0E5h	; Â
		db  84h	; Ñ
		db  10h
		db    0
		db    1
		db    9
		db    8
		db    0
		db    0
		db  70h	; p
		db  21h	; !
		db  1Fh
		db  24h	; $
		db  92h	; í
		db  49h	; I
		db  26h	; &
		db  4Fh	; O
		db 0F8h	; ¯
		db  80h	; Ä
		db  1Fh
		db 0F8h	; ¯
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0F0h	; 
		db    0
		db  63h	; c
		db  28h	; (
		db  12h
		db  47h	; G
		db  80h	; Ä
		db  8Ch	; å
		db  61h	; a
		db    0
		db    0
		db  80h	; Ä
		db  42h	; B
		db  78h	; x
		db  3Ch	; <
		db  64h	; d
		db  10h
		db    0
		db  10h
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db  9Eh	; û
		db  11h
		db 0ADh	; ≠
		db  4Ah	; J
		db  5Fh	; _
		db 0FCh	; ¸
		db    2
		db    2
		db    0
		db    0
		db    0
		db  40h	; @
		db    1
		db 0AAh	; ™
		db 0AAh	; ™
		db    0
		db  90h	; ê
		db    0
		db  20h
		db    0
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db 0E4h	; ‰
		db  27h	; '
		db 0F8h	; ¯
		db    0
		db    0
		db  7Fh	; 
		db 0FFh
		db 0F8h	; ¯
		db  80h	; Ä
		db 0CAh	;  
		db  51h	; Q
		db  54h	; T
		db 0B0h	; ∞
		db  80h	; Ä
		db  9Ch	; ú
		db    0
		db  80h	; Ä
		db    0
		db    4
		db    5
		db  15h
		db  55h	; U
		db  40h	; @
		db    0
		db    2
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0FFh
		db 0C4h	; ƒ
		db  23h	; #
		db 0FFh
		db  80h	; Ä
		db  9Fh	; ü
		db  92h	; í
		db  49h	; I
		db  3Ch	; <
		db  92h	; í
		db  7Fh	; 
		db 0F3h	; Û
		db  16h
		db  94h	; î
		db  1Eh
		db  6Ch	; l
		db  80h	; Ä
		db    0
		db    0
		db    0
		db  0Dh
		db  55h	; U
		db  5Fh	; _
		db    0
		db  23h	; #
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0F8h	; ¯
		db  47h	; G
		db  84h	; Ñ
		db  93h	; ì
		db  92h	; í
		db  64h	; d
		db 0FFh
		db 0C4h	; ƒ
		db    0
		db    0
		db  21h	; !
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    1
		db 0EDh	; Ì
		db 0F5h	; ı
		db  55h	; U
		db  5Fh	; _
		db  76h	; v
		db 0CFh	; œ
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  20h
		db  14h
		db  10h
		db  10h
		db  43h	; C
		db 0F8h	; ¯
		db  1Ch
		db    0
		db    1
		db 0FFh
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    1
		db 0FFh
		db 0FFh
		db  80h	; Ä
		db    0
		db    0
		db    0
		db    0
		db  20h
		db    0
		db  80h	; Ä
		db 0C9h	; …
		db 0E0h	; ‡
		db 0A9h	; ©
		db  88h	; à
		db    2
		db    0
		db    0
		db    0
		db  80h	; Ä
		db  40h	; @
		db 0F8h	; ¯
		db  1Dh
		db    1
		db  44h	; D
		db 0FFh
		db  3Fh	; ?
		db  33h	; 3
		db  0Ch
		db 0F3h	; Û
		db  3Fh	; ?
		db 0FFh
		db  20h
		db    7
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db    4
		db 0FFh
		db 0E0h	; ‡
		db    5
		db  0Ch
		db    0
		db  91h	; ë
		db 0C8h	; »
		db 0BDh	; Ω
		db  10h
		db    0
		db    1
		db  12h
		db    8
		db  7Fh	; 
		db 0FFh
		db 0F0h	; 
		db  20h
		db  87h	; á
		db  8Eh	; é
		db  12h
		db  4Eh	; N
		db  66h	; f
		db  63h	; c
		db 0E1h	; ·
		db    0
		db  3Fh	; ?
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db    0
		db    0
		db  6Ch	; l
		db    0
		db 0C7h	; «
		db  2Fh	; /
		db 0EAh	; Í
		db  5Fh	; _
		db    4
		db    0
		db  50h	; P
		db  80h	; Ä
		db    0
		db  80h	; Ä
		db  22h	; "
		db 0FFh
		db 0FFh
		db  84h	; Ñ
		db  10h
		db    0
		db  10h
		db    0
		db    0
		db    0
		db    0
		db    0
		db    3
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db  60h	; `
		db 0E7h	; Á
		db 0ADh	; ≠
		db  4Ah	; J
		db  5Fh	; _
		db 0FFh
		db  0Fh
		db  0Eh
		db    0
		db    0
		db    0
		db  20h
		db    0
		db 0FFh
		db 0FCh	; ¸
		db    0
		db  50h	; P
		db    0
		db  40h	; @
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db 0E4h	; ‰
		db  27h	; '
		db 0FCh	; ¸
		db    0
		db    3
		db  80h	; Ä
		db    0
		db  0Fh
		db 0FFh
		db 0CFh	; œ
		db  59h	; Y
		db  54h	; T
		db  98h	; ò
		db  80h	; Ä
		db 0B3h	; ≥
		db  83h	; É
		db    0
		db    0
		db    4
		db  0Ah
		db  2Ah	; *
		db 0AAh	; ™
		db 0A0h	; †
		db    0
		db    2
		db    0
		db    0
		db    0
		db    0
		db    0
		db    3
		db 0FFh
		db 0C4h	; ƒ
		db  23h	; #
		db 0FFh
		db 0C0h	; ¿
		db  9Fh	; ü
		db  92h	; í
		db  43h	; C
		db  3Ch	; <
		db  92h	; í
		db  7Fh	; 
		db 0F3h	; Û
		db  16h
		db  92h	; í
		db  1Eh
		db  93h	; ì
		db    0
		db    0
		db    0
		db    0
		db    3
		db 0AAh	; ™
		db 0BCh	; º
		db 0C0h	; ¿
		db  1Ch
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db  23h	; #
		db  91h	; ë
		db  90h	; ê
		db 0C2h	; ¬
		db  70h	; p
		db 0FFh
		db  88h	; à
		db    0
		db    0
		db  12h
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    3
		db 0F3h	; Û
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  21h	; !
		db  98h	; ò
		db  38h	; 8
		db  70h	; p
		db  43h	; C
		db 0F0h	; 
		db  60h	; `
		db 0FFh
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db  38h	; 8
		db    7
		db 0FFh
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db    0
		db  20h
		db    1
		db    0
		db  90h	; ê
		db 0FCh	; ¸
		db  49h	; I
		db 0F4h	; Ù
		db  7Ah	; z
		db    0
		db    0
		db    0
		db  80h	; Ä
		db  81h	; Å
		db    7
		db 0B2h	; ≤
		db    2
		db  24h	; $
		db 0FFh
		db  1Dh
		db  33h	; 3
		db  8Ch	; å
		db 0F2h	; Ú
		db  3Fh	; ?
		db 0FFh
		db  20h
		db  0Fh
		db 0F0h	; 
		db    0
		db    0
		db    0
		db    0
		db    9
		db 0FFh
		db 0E0h	; ‡
		db  0Dh
		db  94h	; î
		db 0C9h	; …
		db  95h	; ï
		db  70h	; p
		db  87h	; á
		db  70h	; p
		db    0
		db    1
		db  1Ch
		db    8
		db 0A0h	; †
		db  10h
		db 0F0h	; 
		db  20h
		db  60h	; `
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db 0FFh
		db 0FFh
		db    6
		db    0
		db  3Fh	; ?
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db    0
		db    0
		db  63h	; c
		db  83h	; É
		db  8Dh	; ç
		db  2Eh	; .
		db  7Ah	; z
		db 0FEh	; ˛
		db    2
		db    4
		db 0C8h	; »
		db  80h	; Ä
		db    0
		db  80h	; Ä
		db  1Fh
		db 0FFh
		db 0FFh
		db    2
		db  10h
		db    0
		db  10h
		db    0
		db    0
		db    0
		db    0
		db    0
		db    3
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db  1Fh
		db  8Ch	; å
		db 0ADh	; ≠
		db  52h	; R
		db  5Fh	; _
		db 0F3h	; Û
		db 0F0h	; 
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db  20h
		db    0
		db  80h	; Ä
		db  24h	; $
		db    0
		db  30h	; 0
		db    0
		db  40h	; @
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db 0E4h	; ‰
		db  27h	; '
		db 0FCh	; ¸
		db    0
		db  0Ch
		db  1Fh
		db 0FFh
		db 0E0h	; ‡
		db    0
		db    1
		db 0CCh	; Ã
		db  94h	; î
		db  98h	; ò
		db  83h	; É
		db  3Ch	; <
		db  7Ch	; |
		db    0
		db    0
		db    2
		db  0Ch
		db  55h	; U
		db  55h	; U
		db  50h	; P
		db    0
		db    4
		db    0
		db    0
		db    0
		db    0
		db    0
		db    3
		db 0FFh
		db  84h	; Ñ
		db  21h	; !
		db 0FFh
		db 0C0h	; ¿
		db  9Fh	; ü
		db  92h	; í
		db  4Fh	; O
		db  3Ch	; <
		db  92h	; í
		db  7Fh	; 
		db 0F3h	; Û
		db  36h	; 6
		db  92h	; í
		db  0Eh
		db  8Ch	; å
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0F5h	; ı
		db 0FFh
		db  30h	; 0
		db  70h	; p
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  3Fh	; ?
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FCh	; ¸
		db  10h
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db  10h
		db    0
		db    0
		db  0Ch
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    3
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0C0h	; ¿
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  10h
		db  10h
		db  10h
		db  10h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  10h
		db  10h
		db  10h
		db  10h
		db  50h	; P
		db  10h
		db  10h
		db  10h
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  10h
		db  10h
		db  10h
		db  10h
		db  20h
		db  20h
		db  20h
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  10h
		db  10h
		db  50h	; P
		db  10h
		db  50h	; P
		db  50h	; P
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  20h
		db  20h
		db  20h
		db  38h	; 8
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  10h
		db  70h	; p
		db  50h	; P
		db  10h
		db  50h	; P
		db  50h	; P
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  17h
		db  27h	; '
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  10h
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  70h	; p
		db  10h
		db  10h
		db  10h
		db  10h
		db  17h
		db  27h	; '
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  10h
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  17h
		db  27h	; '
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  10h
		db  10h
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  38h	; 8
		db  38h	; 8
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  10h
		db  10h
		db  10h
		db  50h	; P
		db  50h	; P
		db  50h	; P
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db    8
		db  48h	; H
		db  48h	; H
		db    8
		db    8
		db    8
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db    8
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  10h
		db  10h
		db  10h
		db  70h	; p
		db  30h	; 0
		db  30h	; 0
		db  10h
		db  10h
		db  12h
		db  12h
		db  10h
		db  10h
		db    8
		db    8
		db  28h	; (
		db    8
		db    8
		db  28h	; (
		db    8
		db    8
		db  20h
		db  20h
		db  24h	; $
		db  24h	; $
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  12h
		db  12h
		db  10h
		db  10h
		db    8
		db  48h	; H
		db    8
		db  48h	; H
		db  48h	; H
		db    8
		db  48h	; H
		db    8
		db  20h
		db  20h
		db  24h	; $
		db  24h	; $
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  10h
		db  10h
		db    8
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db  10h
		db    8
		db    8
		db    8
		db    8
		db    8
		db    8
		db  48h	; H
		db    8
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  20h
		db  48h	; H
		db  20h
		db  20h
		db  28h	; (
		db  28h	; (
		db  48h	; H
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db    8
		db    8
		db    8
		db  38h	; 8
		db  38h	; 8
		db    8
		db    8
		db    8
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  48h	; H
		db  30h	; 0
		db  30h	; 0
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  2Fh	; /
		db  2Fh	; /
		db  28h	; (
		db  2Dh	; -
		db  2Dh	; -
		db  28h	; (
		db  28h	; (
		db    8
		db  48h	; H
		db    8
		db  38h	; 8
		db  38h	; 8
		db    8
		db  48h	; H
		db    8
		db  30h	; 0
		db  36h	; 6
		db  36h	; 6
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  2Fh	; /
		db  28h	; (
		db  2Dh	; -
		db  2Dh	; -
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  48h	; H
		db  48h	; H
		db    8
		db    8
		db  48h	; H
		db  48h	; H
		db  30h	; 0
		db  37h	; 7
		db  36h	; 6
		db  36h	; 6
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db    8
		db    8
		db    8
		db    8
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  78h	; x
		db  38h	; 8
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  38h	; 8
		db  38h	; 8
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  78h	; x
		db  78h	; x
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  78h	; x
		db  70h	; p
		db  70h	; p
		db  30h	; 0
		db  30h	; 0
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  70h	; p
		db  70h	; p
		db  30h	; 0
		db  30h	; 0
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  78h	; x
		db  78h	; x
		db  70h	; p
		db  70h	; p
		db  70h	; p
		db  70h	; p
		db  30h	; 0
		db  30h	; 0
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  68h	; h
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  50h	; P
		db  50h	; P
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  30h	; 0
		db  70h	; p
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  68h	; h
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  58h	; X
		db  58h	; X
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  30h	; 0
		db  30h	; 0
		db  78h	; x
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  68h	; h
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  48h	; H
		db  30h	; 0
		db  30h	; 0
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  78h	; x
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  28h	; (
		db  50h	; P
		db  70h	; p
		db  70h	; p
		db  70h	; p
		db  50h	; P
		db  50h	; P
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
		db  30h	; 0
unk_DB00:	db  60h	; `		; DATA XREF: RAM:8636o
		db  78h	; x
		db  5Eh	; ^
		db  3Fh	; ?
		db  17h
		db  0Fh
		db    5
		db    2
		db    5
		db  0Bh
		db  0Bh
		db    7
		db    6
		db    8
		db  0Eh
		db  0Fh
		db    0
		db    0
		db    0
		db  80h	; Ä
		db 0E0h	; ‡
		db 0F8h	; ¯
		db  1Eh
		db 0E7h	; Á
		db 0FFh
		db 0FFh
		db  5Fh	; _
		db  3Fh	; ?
		db  3Fh	; ?
		db  1Fh
		db  9Eh	; û
		db  0Eh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  80h	; Ä
		db 0E0h	; ‡
		db 0F8h	; ¯
		db 0FEh	; ˛
		db 0BFh	; ø
		db  7Fh	; 
		db  7Fh	; 
		db 0FEh	; ˛
		db 0FCh	; ¸
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  80h	; Ä
		db 0E0h	; ‡
		db  18h
		db    4
		db    4
		db    2
		db  0Ch
		db  0Eh
		db    7
		db    1
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  11h
		db  5Eh	; ^
		db  9Eh	; û
		db  1Eh
		db  0Fh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FCh	; ¸
		db 0F8h	; ¯
		db 0F8h	; ¯
		db 0F8h	; ¯
		db  78h	; x
		db  38h	; 8
		db  18h
		db    8
		db  0Ch
		db    5
		db    6
		db    3
		db    1
		db    0
		db    0
		db    0
		db  0Ah
		db    6
		db  0Ah
		db  16h
		db  2Ah	; *
		db  16h
		db  2Ah	; *
		db  56h	; V
		db 0ACh	; ¨
		db  54h	; T
		db 0A8h	; ®
		db  50h	; P
		db 0E0h	; ‡
		db    0
		db    0
		db    0
		db  78h	; x
		db 0FEh	; ˛
		db 0FFh
		db  7Fh	; 
		db  3Fh	; ?
		db  1Fh
		db  0Fh
		db    7
		db  0Fh
		db  1Fh
		db  1Fh
		db  1Fh
		db  1Fh
		db  1Fh
		db  1Fh
		db  1Fh
		db    0
		db    0
		db  80h	; Ä
		db 0E0h	; ‡
		db 0F8h	; ¯
		db 0FEh	; ˛
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  80h	; Ä
		db 0E0h	; ‡
		db 0F8h	; ¯
		db 0FEh	; ˛
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db  80h	; Ä
		db 0E0h	; ‡
		db 0F8h	; ¯
		db 0FCh	; ¸
		db 0FEh	; ˛
		db 0FFh
		db  1Fh
		db  1Fh
		db  1Fh
		db  0Fh
		db    7
		db    1
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0DFh	; ﬂ
		db  8Fh	; è
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  7Fh	; 
		db  3Fh	; ?
		db  1Fh
		db  1Fh
		db  0Fh
		db  0Fh
		db    7
		db    3
		db    1
		db    0
		db    0
		db 0FEh	; ˛
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FEh	; ˛
		db 0FEh	; ˛
		db 0FCh	; ¸
		db 0F8h	; ¯
		db 0F0h	; 
		db 0E0h	; ‡
		db    0
		db    0
		db  7Fh	; 
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db 0FEh	; ˛
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0D0h	; –
		db 0BEh	; æ
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db 0F5h	; ı
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0D1h	; —
		db 0F9h	; ˘
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    8
		db 0FFh
		db    0
		db    0
		db    0
		db 0E5h	; Â
		db  5Fh	; _
		db 0E5h	; Â
		db  5Fh	; _
		db 0B1h	; ±
		db  5Fh	; _
		db  26h	; &
		db  60h	; `
		db  98h	; ò
		db  8Fh	; è
		db  92h	; í
		db 0F3h	; Û
		db  10h
		db 0A4h	; §
		db 0C0h	; ¿
		db    4
		db  84h	; Ñ
		db    2
		db 0C0h	; ¿
		db 0F1h	; Ò
		db 0E5h	; Â
		db  5Fh	; _
		db 0E5h	; Â
		db  5Fh	; _
		db 0B1h	; ±
		db  5Fh	; _
		db  26h	; &
		db  60h	; `
		db  9Ch	; ú
		db 0C9h	; …
		db  92h	; í
		db 0F3h	; Û
		db  10h
		db 0A4h	; §
		db 0C0h	; ¿
		db    4
		db  84h	; Ñ
		db    2
		db 0C0h	; ¿
		db 0F1h	; Ò
		db  22h	; "
		db    1
		db 0E5h	; Â
		db  5Fh	; _
		db 0E5h	; Â
		db  5Fh	; _
		db 0B1h	; ±
		db  5Fh	; _
		db 0E5h	; Â
		db  5Fh	; _
		db 0E5h	; Â
		db  5Fh	; _
		db 0B1h	; ±
		db  5Fh	; _
		db  26h	; &
		db  60h	; `
		db  9Ch	; ú
		db 0C9h	; …
		db  92h	; í
		db 0F3h	; Û
		db  10h
		db 0A4h	; §
		db 0C0h	; ¿
		db    4
		db  84h	; Ñ
		db    2
		db 0C0h	; ¿
		db 0F1h	; Ò
		db  22h	; "
		db    1
		db 0A0h	; †
		db 0A4h	; §
		db 0F3h	; Û
		db    4
		db  0Ch
		db  55h	; U
		db 0E5h	; Â
		db  5Fh	; _
		db 0E5h	; Â
		db  5Fh	; _
		db 0B1h	; ±
		db  5Fh	; _
		db  26h	; &
		db  60h	; `
		db  9Ch	; ú
		db 0C9h	; …
		db  92h	; í
		db 0F3h	; Û
		db  10h
		db 0A0h	; †
		db 0C0h	; ¿
		db    4
		db  84h	; Ñ
		db    2
		db  26h	; &
		db  73h	; s
		db  0Ch
		db    1
		db  10h
		db 0A0h	; †
		db 0F3h	; Û
		db    4
		db  0Ch
		db  55h	; U
		db  26h	; &
		db  73h	; s
		db    8
		db  1Ah
		db  1Ah
		db    0
		db  23h	; #
		db 0FCh	; ¸
		db 0D2h	; “
		db    2
		db  48h	; H
		db    7
		db  17h
		db    1
		db    0
		db    0
		db 0F8h	; ¯
		db  0Ah
		db 0A3h	; £
		db  0Dh
		db  81h	; Å
		db  0Ah
		db  2Bh	; +
		db    9
		db  66h	; f
		db 0E0h	; ‡
		db 0DBh	; €
		db  82h	; Ç
		db 0F3h	; Û
		db  6Bh	; k
		db  42h	; B
		db    0
		db  24h	; $
		db  6Bh	; k
		db 0DBh	; €
		db  82h	; Ç
		db 0DBh	; €
		db  62h	; b
		db 0F3h	; Û
		db  62h	; b
		db    1
		db  46h	; F
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db    0
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db  5Eh	; ^
		db  21h	; !
		db    0
		db 0E0h	; ‡
		db  11h
		db    0
		db 0A0h	; †
		db    1
		db    0
		db    1
		db 0EDh	; Ì
		db 0B0h	; ∞
		db 0C3h	; √
		db  0Eh
		db 0A0h	; †
		db 0CDh	; Õ
		db  60h	; `
		db 0A0h	; †
		db 0DBh	; €
		db 0A8h	; ®
		db  47h	; G
		db    8
		db  78h	; x
		db 0E6h	; Ê
		db  30h	; 0
		db  47h	; G
		db 0DBh	; €
		db 0A8h	; ®
		db 0E6h	; Ê
		db 0FCh	; ¸
		db  3Dh	; =
		db  21h	; !
		db    0
		db    0
		db  3Ch	; <
		db 0D3h	; ”
		db 0A8h	; ®
		db  4Fh	; O
		db  7Eh	; ~
		db  2Fh	; /
		db  77h	; w
		db 0BEh	; æ
		db  79h	; y
		db  28h	; (
		db  27h	; '
		db  1Eh
		db    0
		db  79h	; y
		db  0Fh
		db  0Fh
		db 0E6h	; Ê
		db 0C0h	; ¿
		db 0B0h	; ∞
		db 0D3h	; ”
		db 0A8h	; ®
		db  3Ah	; :
		db 0FFh
		db 0FFh
		db  2Fh	; /
		db 0E6h	; Ê
		db 0FCh	; ¸
		db 0B3h	; ≥
		db  32h	; 2
		db 0FFh
		db 0FFh
		db  79h	; y
		db 0D3h	; ”
		db 0A8h	; ®
		db  7Eh	; ~
		db  2Fh	; /
		db  77h	; w
		db 0BEh	; æ
		db  79h	; y
		db  28h	; (
		db    9
		db  1Ch
		db  7Bh	; {
		db 0FEh	; ˛
		db    4
		db  20h
		db 0DEh	; ﬁ
		db  79h	; y
		db  18h
		db 0CEh	; Œ
		db    8
		db 0D3h	; ”
		db 0A8h	; ®
		db    8
		db  4Fh	; O
		db  3Ah	; :
		db 0FCh	; ¸
		db 0FFh
		db 0B1h	; ±
		db  32h	; 2
		db 0FCh	; ¸
		db 0FFh
		db 0C9h	; …
		db 0DBh	; €
		db 0A8h	; ®
		db  47h	; G
		db    8
		db  78h	; x
		db 0E6h	; Ê
		db  30h	; 0
		db  47h	; G
		db 0DBh	; €
		db 0A8h	; ®
		db 0E6h	; Ê
		db 0F3h	; Û
		db 0D6h	; ÷
		db    4
		db  21h	; !
		db    0
		db  40h	; @
		db 0C6h	; ∆
		db    4
		db 0D3h	; ”
		db 0A8h	; ®
		db  4Fh	; O
		db  7Eh	; ~
		db  2Fh	; /
		db  77h	; w
		db 0BEh	; æ
		db  79h	; y
		db  28h	; (
		db  2Bh	; +
		db  1Eh
		db    0
		db  79h	; y
		db  0Fh
		db  0Fh
		db  0Fh
		db  0Fh
		db 0E6h	; Ê
		db 0C0h	; ¿
		db 0B0h	; ∞
		db 0D3h	; ”
		db 0A8h	; ®
		db  3Ah	; :
		db 0FFh
		db 0FFh
		db  2Fh	; /
		db 0E6h	; Ê
		db 0F3h	; Û
		db 0B3h	; ≥
		db  32h	; 2
		db 0FFh
		db 0FFh
		db  79h	; y
		db 0D3h	; ”
		db 0A8h	; ®
		db  7Eh	; ~
		db  2Fh	; /
		db  77h	; w
		db 0BEh	; æ
		db  79h	; y
		db  28h	; (
		db  0Bh
		db  7Bh	; {
		db 0C6h	; ∆
		db    4
		db  5Fh	; _
		db 0FEh	; ˛
		db  10h
		db  20h
		db 0DAh	; ⁄
		db  79h	; y
		db  18h
		db 0C9h	; …
		db    8
		db 0D3h	; ”
		db 0A8h	; ®
		db    8
		db  32h	; 2
		db 0FCh	; ¸
		db 0FFh
		db 0C9h	; …
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
		db 0FFh
End:
