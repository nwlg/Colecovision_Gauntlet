	
	output "gauntlet_coleco.rom"
	
	
; BIOS (SOME) ENTRY POINTS
CALC_OFFSET: equ $08c0
LOAD_ASCII: equ $1f7f
MODE_1: equ $1f85
PUT_VRAM: equ $1fbe
TURN_OFF_SOUND: equ $1fd6
WRITE_REGISTER: equ $1fd9
READ_REGISTER: equ $1fdc
WRITE_VRAM: equ $1fdf
LDIR_VRAM      EQU	#1FDF     ; Write VRAM : DE = offset, HL = pointer to data buffer, BC = count
FILL_VRAM      EQU	#1F82     ; Desc.: Writes DE number of time a byte value in vram at HL address
                  	          ; INPUT : HL = INDEX IN VRAM, A = BYTE TO COPY, DE = COUNT
                  	          ; AFFECT AF, DE (reset to 0) and C (equal the input value A)        



; VRAM DEFAULT TABLES
VRAM_PATTERN: equ $0000
VRAM_NAME: equ $1800
VRAM_SPRATTR: equ $1B00
VRAM_COLOR: equ $2000
VRAM_SPRGEN: equ $3800	
	
	
	
	
	
	
;--- SGM / ADAM          ------------------------------------------------------
;                - BITS

SYSADAM         EQU     0
SYSSGM          EQU     1
SYSSGM8         EQU     2
SYSPSG          EQU     3

;                - MASK

SYSADAMM        EQU     1
SYSSGMM         EQU     2
SYSSGM8M        EQU     4
SYSPSGM         EQU     8

;                - EXTRA

SYSCOLEM        EQU     0
	
;--- PSG                 ------------------------------------------------------

PSGCTRL         EQU     #50
PSGWRITE        EQU     #51
PSGREAD         EQU     #52
	
; hardware
PGMRAM			EQU	#7C00	
	
;--- SYSTEM RAM          ------------------------------------------------------ 

VDP_MODE_WORD  EQU      #73c3    ; Copy of the first two VDP regs	

;--- VDP			------------------------------------------------------ 

VDPCTRL		EQU	#BF
VDPDATA		EQU	#BE

;		* KEYPAD JOYSTICK                                            *
JOYENA          EQU     #C0
STRB_RST        EQU     #C0
KEYENA          EQU     #80
STRB_SET        EQU     #80

JOY1DTA         EQU     #FC
JOY2DTA         EQU     #FF
	
	
	
	
	
	
	
	org $8000
    
    ; HEADER
    db $55,$aa 
    dw 0,0,0,0
    dw Start
rst_8:
    reti
    nop
rst_10:
    reti
    nop
rst_18:
    reti
    nop
rst_20:
    reti
    nop
rst_28:
    reti
    nop
rst_30:
    reti
    nop
rst_38:
    JP IRQINT

    jp Nmi
    
    db "PORTED FROM MSX/ GAUNTLET  /2015"	


IRQINT		EI
		RETI

Nmi:
	EI
		push af
		push hl
		in a, ($bf)
		pop hl
		pop af
		retn

Start:
				DI

                IM      1
                
                CALL    TURN_OFF_SOUND

                LD      H,#20
                CALL    CHKRAM
                JP      NC,INITSGM
                LD      A,%00000001
                OUT     (#53),A
                LD      H,#20
                CALL    CHKRAM
                JP      NC,INITSGM

                ;- EPIC FAIL! NO SGM FOUND

                LD      HL,#0000
                LD      DE,#4000
                XOR     A
                CALL    FILL_VRAM
                CALL    MODE_1
                CALL    LOAD_ASCII
                LD      HL,#2000
                LD      DE,32
                LD      A,#F0
                CALL    FILL_VRAM
                LD      HL,NOTEXT
                LD      DE,#1800 + 10 * 32 + 7
                LD      BC,18
                CALL    LDIR_VRAM
                LD      HL,NOTEX2
                LD      DE,#1800 + 12 * 32 + 7
                LD      BC,18
                CALL    LDIR_VRAM
                LD      HL,NOTEX3
                LD      DE,#1800 + 14 * 32 + 7
                LD      BC,18
                CALL    LDIR_VRAM
                LD      A,(VDP_MODE_WORD + 1)
                OR      %01000000
                LD      C,A
                LD      B,1
                CALL    WRITE_REGISTER
                JP      $

NOTEXT          db    "THIS GAME REQUIRES"
NOTEX2          db    " THE COLECOVISION "
NOTEX3          db    "SUPER GAME MODULE!"
    
    
    


INITSGM         LD      SP,#8000;PGMRAM + PGMRAMS

				;we still have BIOS
				 
				

                ; SET LOW 8K EXTRA MEMORY

                LD      A,%00001101
                OUT     (#7F),A
    
				
				call	init_bios_redirection
    
    
				ld		hl,msx_bit_start
				ld		de,#0144
				ld		bc,msx_bit_end-msx_bit_start
				ldir
				
				ei
				jp		#0144
    
				;JP      $
    
    
    
    
    
    
init_bios_redirection:    
				;install hooks				
				;nmi
				ld		a,#c3
				ld		hl,Nmi
				ld		[#66],a
				ld		[#67],hl


				ld		a,#c3
				ld		hl,bios_41
				ld		[#41],a
				ld		[#42],hl

				;ld		a,#c3
				ld		hl,bios_44
				ld		[#44],a
				ld		[#45],hl

				;ld		a,#c3
				ld		hl,wrtvdp
				ld		[#47],a
				ld		[#48],hl

				;ld		a,#c3
				ld		hl,wrtvrm
				ld		[#4d],a
				ld		[#4e],hl

				;ld		a,#c3
				ld		hl,FILVRM
				ld		[#56],a
				ld		[#57],hl

				;ld		a,#c3
				ld		hl,ldirmv
				ld		[#59],a
				ld		[#5a],hl

				;ld		a,#c3
				ld		hl,LDIRVM
				ld		[#5c],a
				ld		[#5d],hl

				;ld		a,#c3
				ld		hl,clrspr
				ld		[#69],a
				ld		[#6a],hl

				;ld		a,#c3
				ld		hl,SCRMODE2
				ld		[#72],a
				ld		[#73],hl

				;ld		a,#c3
				ld		hl,WRTPSG
				ld		[#93],a
				ld		[#94],hl

				;ld		a,#c3
				ld		hl,RDPSG
				ld		[#96],a
				ld		[#97],hl

				;ld		a,#c3
				ld		hl,SNSMAT
				ld		[#141],a
				ld		[#142],hl

				ret
    
    
    
NMI_HOOK:	
	
				ret
    
    
    
    
bios_41:
				LD      A,(RG1SAV)
                AND     10111111b
.GEN            OUT     (VDPCTRL),A
                LD      (RG1SAV),A
                LD      A,#80 + 1
                OUT     (VDPCTRL),A
                RET

bios_44:
				LD      A,(RG1SAV)
                OR      01000000b
                JR      bios_41.GEN    




wrtvdp:
                di
                res     7,c             
                ld      a,b
                out     (VDPCTRL),a
                ld      a,c
                or      $80
                out     (VDPCTRL),a
                ei

                push    hl
                ld      hl,RG0SAV        
wrtvdp_sav:
                ld      a,b
                ld      b,0
                add     hl,bc
                ld      (hl),a
wrtvdp_nosav:
                pop     hl
                ret






wrtvrm:
                push    af
                call    setwrt
                pop     af
                out     (VDPDATA),a
                ret
                
setwrt:
                di
                ld      a,l
                out     (VDPCTRL),a
                ld      a,h
                and     $3F
                or      $40
                out     (VDPCTRL),a
                ei
                ret                
                
                
                
;- FILVRM --------------
;- FILL VRAM FAST
;- HL: POINTER
;- BC: LENGHT
;- A: DATA

FILVRM			push	hl
				PUSH	BC
				
                LD      C,VDPCTRL
                OUT     (C),L
                SET     6,H
                NOP
                NOP
                OUT     (C),H
				POP		DE
                LD      C,VDPDATA
                LD      H,A
.LOOP			OUT		(C),H
				DEC		DE
				LD		A,D
				OR		E
				JP		NZ,.LOOP
				pop		hl
				RET                

    
    
    
ldirmv:
                call    setrd
                push    hl
                ex      de,hl
                dec     bc
                inc     c
                ld      a,b
                ld      b,c
                inc     a
                ld      c,VDPDATA
ldirmv_lp:
                ; wait (at least) 29 t-states between VRAM accesses
                ini
                jp nz, ldirmv_lp
                dec     a
                jr      nz,ldirmv_lp
                pop     hl
                ret
    
    
    
setrd:
                di
                ld      a,l
                out     (VDPCTRL),a
                ld      a,h
                and     $3F
                out     (VDPCTRL),a
                ei
                ret    
    
    

;- LDIRVM --------------
;- TRANSFER TO VRAM FROM MEMORY
;- HL: DATA		
;- DE: VRAM POINTER
;- BC: BYTES	
;-

LDIRVM          PUSH    BC
                LD      C,VDPCTRL
                OUT     (C),E
                SET     6,D
                NOP
                NOP
                OUT     (C),D
				POP	BC
                LD      D,B
                LD      B,C
                LD      C,VDPDATA
                LD      A,B
                AND     A
                LD      A,D 
                JP      Z,.LOOP
.LOW	        OUTI
				JP      NZ,.LOW
                AND     A
                RET     Z
.LOOP           LD      B,0
.HIGH           OUTI    
                JP      NZ,.HIGH
                DEC     A
                JP      NZ,.LOOP
                RET
    

    
    
clrspr:
                ret    
    
    
    




SCRMODEM	LD	HL,DATAMODM
			JR	SCRMOD

;- SCRMODE2 ------------
;- SET SCREEN 2
;- 16X16 SPRITES NO MAG
;- SCREEN DISABLED
;- 

SCRMODE2	LD	HL,DATAMOD2


;- SCRMOD --------------
;- SET SCREEN MODE
;- HL: MODE DATA
;- 
SCRMOD 			LD      DE,RG0SAV
				LD	BC,#0880
.LOOP			LD	A,(HL)
				OUT	(VDPCTRL),A
                LD      (DE),A
				INC	HL
                INC     DE
				LD	A,C
				OUT	(VDPCTRL),A
				INC	C
				DJNZ	.LOOP

;                - INIT VRAM -> 0

                LD      HL,#0000
                LD      BC,#4000
                XOR     A
                CALL    FILVRM

;                - INIT SCR ATT
                
                LD      HL,VRAM_SPRATTR
                CALL    setwrt
                LD      B,0
                LD      C,VDPDATA
                LD      HL,#300
.SCRATT         OUT     (C),B
                INC     B
                DEC     HL
                LD      A,H
                OR      L
                JP      NZ,.SCRATT


;                - INIT SPR ATT

                LD      HL,VRAM_SPRATTR
                CALL    setwrt
                LD      B,32
                LD      C,VDPDATA
                LD      DE,#0000
                LD      HL,#D100
.SPRATT         OUT     (C),H
                NOP
                NOP
                NOP
                NOP
                OUT     (C),D
                INC     D
                NOP
                NOP
                NOP
                OUT     (C),E
                LD      A,E
                ADD     A,4
                LD      E,A
                LD      A,#0F
                OUT     (C),A
                DJNZ    .SPRATT
                RET


;		- DATA FOR GRAPHIC MODES

;DATAMOD1    db  #00, #82, #06, #80, #00, #36, #07, #00
DATAMOD2	db	#02, #82, #06, #FF, #03, #36, #07, #00
DATAMODM	db	#02, #82, #06, #9F, #00, #36, #07, #00



/*
PSGCTRL         EQU     #50 PSG_REGS
PSGWRITE        EQU     #51 PSG_DATA
PSGREAD         EQU     #52 PSG_STAT
*/


WRTPSG:
				;ret
				cp		15
				ret		z
				
				di
                out     (PSGCTRL),a
                push    af
                ld      a,e
                out     (PSGWRITE),a
                ei
                pop     af
                ret
    
RDPSG:
			cp		14
			jp		nz,.read_psg_music
			;ret		nz
			
			OUT     (JOYENA),A
			nop
			nop
			IN      A,(JOY1DTA)
			CPL
			
			ld		b,a
			and		#01				;keep up   ... bit 0 done
			bit		1,b
			jr		z,.check_2
			;bit 1		col right  .... 
			or		00001000b
.check_2:
			bit		2,b
			jr		z,.check_3
			;bit 2 coleco down
			or		00000010b
.check_3:
			bit		3,b
			jr		z,.check_6
			;bit 3  coleco left
			or		00000100b
.check_6:
			bit		6,b
			jr		z,.end
			;bit 6  coleco fire 1
			or		00010000b						
.end:
			cpl
			ret
    
    
    
.read_psg_music:    
			out     (PSGCTRL),a
			in      a,(PSGREAD)
			ret
    
    
    
    
SNSMAT:		
			cp		8		;row 8 holds space , bit 0
			jr		nz,.not_pressed
			
			OUT (JOYENA),A
			nop
			nop
			IN A,(JOY1DTA)
			
			bit		6,a
			jr		nz,.not_pressed
			ld		a,11111110b		;space pressed in MSX keyboard
;			call	always
			;ld		a,#ff
			ret
.not_pressed:
			ld		a,#ff
			ret
    
    
    
;;;;;;;;;;;;;;;;;;;;;;;;;; routines    
    
    
;--- SGM                 ------------------------------------------------------


;- SGMSEAR -------------
;- SEARCH SGM 
;- OUTPUT A, STORED IN (SYSTEM):
;-       BIT 0 -> 0 COLECO 1 ADAM
;-       BIT 1 -> SGM FOUND (24K)
;-       BIT 2 -> SGM 8K EXTRA FOUND
;-       BIT 3 -> PSG FOUND
;- 

SGMSEAR         LD      E,SYSCOLEM

                ;- SEARCH ADAM SYSTEM

                CALL    ADAMSEAR
                JP      C,.SGM
                LD      E,SYSADAMM | SYSSGM8M | SYSSGMM
                JP      .PSG
                
                ;- SEARCH SGM MODULE

.SGM            LD      A,%00000001
                OUT     (#53),A
                LD      H,#20
                CALL    CHKRAM
                LD      A,0
                OUT     (#53),A
                JP      C,.PSG
                LD      A,E
                OR      SYSSGMM
                LD      E,A
              
                ;- CHECK LOW 8K (#0000 - #1FFF)

.SGM8           LD      A,00001101b
                OUT     (#7F),A
                LD      H,#00
                CALL    CHKRAM
                LD      A,00001111b
                OUT     (#7F),A
                JP      C,.PSG
                LD      A,E
                OR      SYSSGM8M
                LD      E,A


                ;- CHECK PSG

.PSG            LD      A,7
                OUT     (PSGCTRL),A
                IN      A,(PSGREAD)
                OR      00111111b
                OUT     (PSGWRITE),A
                LD      A,8
                OUT     (PSGCTRL),A
                IN      A,(PSGREAD)
                XOR     00000011b
                LD      C,A
                OUT     (PSGWRITE),A
                IN      A,(PSGREAD)
                CP      C
                JP      NZ,.END
                XOR     A
                OUT     (PSGWRITE),A
                LD      A,E
                OR      SYSPSGM
                LD      E,A
.END            LD      A,E
                LD      (SYSTEM),A 
                RET





;--- ADAM                ------------------------------------------------------


;- ADAMSEAR ------------
;- SEARCH ADAM
;- CY = 1 ERROR
;- 

ADAMSEAR        LD      H,#20
                JP      CHKRAM


;--- MEMORY ADAM / SGM   ------------------------------------------------------


;- SETMEM24 ------------
;- SET SGM MEM #2000 - #7FFF
;-

SETMEM24        POP     HL 
                LD      A,(SYSTEM)
                BIT     SYSADAM,A
                JP      NZ,.RETURN
                AND     SYSSGMM
                JP      Z,.RETURN
                LD      A,%00000001
                OUT     (#53),A
.RETURN         JP      (HL)

                IF      0
;- SETMEM8K -----------
;- SET SGM / ADAM MEM #0000 - #1FFF
;- 

SETMEM8K        LD      A,(SYSTEM)
                AND     SYSSGM8M
                RET     Z
                LD      A,00001101b
                OUT     (#7F),A
                RET

;- SETMEMCO -----------
;- SET COLECOVISION MEM (#2000 - #7FFFF)
;-

SETMEMCO        POP     HL 
                LD      A,(SYSTEM)
                BIT     SYSADAM,A
                JP      NZ,$RETURN
                AND     SYSSGMM
                JP      Z,.RETURN
                XOR     A
                OUT     (#53),A
.RETURN         JP      (HL)

;- SETBIOS -------------
;- SET BIOS (#0000 - #1FFF)
;- 

SETBIOS         LD      A,(SYSTEM)
                AND     SYSSGM8M
                RET     Z
                LD      A,00001111b
                OUT     (#7F),A
                RET

                ENDIF

;--- GENERIC             ------------------------------------------------------


;- CHKRAM --------------
;- H: HIGH ADRESS BYTE 
;- OUTPUT:
;- CY = 1 ROM
;- 

CHKRAM			LD	L,#10
.LOOP			LD      A,(HL)
                CPL
                LD      C,A
                LD      (HL),A
                LD      A,(HL)
                LD      B,A
                CPL
                LD      (HL),A
                LD      A,B
                CP      C
                JP      NZ,.ROM
                DEC     L
                JP      NZ,.LOOP
                AND     A
                RET
.ROM            SCF
		RET



msx_bit_start:
		incbin "gauntlet_selection.bin"
msx_bit_end:





;vars
SYSTEM:				equ		PGMRAM			;1
RG0SAV          	equ     SYSTEM + 1		;1
RG1SAV          	equ     RG0SAV + 1		;1
RG2SAV          	equ     RG1SAV + 1		;1
RG3SAV          	equ     RG2SAV + 1		;1
RG4SAV          	equ     RG3SAV + 1		;1
RG5SAV          	equ     RG4SAV + 1		;1
RG6SAV          	equ     RG5SAV + 1		;1
RG7SAV          	equ     RG6SAV + 1 		;1
