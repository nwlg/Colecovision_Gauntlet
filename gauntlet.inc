


unk_41      equ 	#0041
unk_44      equ 	#0044
unk_47      equ 	#0047
unk_4D      equ 	#004D
unk_56      equ 	#0056
unk_59      equ 	#0059
unk_5C      equ 	#005C
unk_69      equ 	#0069
unk_72      equ 	#0072
unk_93      equ 	#0093
unk_96      equ 	#0096
unk_141     equ 	#0141

word_F3C7   equ 	#F3C7
word_F3C9   equ 	#F3C9
word_F3CB   equ 	#F3CB
word_F3CD   equ 	#F3CD
word_F3CF   equ 	#F3CF
unk_FB80    equ 	#FB80	;it is probably a constant
byte_FD9A   equ 	#FD9A	;int vector
word_FD9B   equ 	#FD9B	;int vector
;unk_FD9F    equ 	#FD9F
byte_FFFD   equ 	#FFFD	;selected player 1   0-3 warr valk wiz elf
byte_FFFE   equ 	#FFFE	;selected player 2	 0-3

;--- VDP			------------------------------------------------------ 
VDPCTRL		EQU	#BF
VDPDATA		EQU	#BE

PGMRAM			EQU	#7C00

SYSTEM:				equ		PGMRAM			;1
RG0SAV          	equ     SYSTEM + 1		;1
RG1SAV          	equ     RG0SAV + 1		;1
RG2SAV          	equ     RG1SAV + 1		;1
RG3SAV          	equ     RG2SAV + 1		;1
RG4SAV          	equ     RG3SAV + 1		;1
RG5SAV          	equ     RG4SAV + 1		;1
RG6SAV          	equ     RG5SAV + 1		;1
RG7SAV          	equ     RG6SAV + 1 		;1
int_flags			equ		RG7SAV + 1		;1 b0 - lockout , b7 - NMI happened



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
	
;--- SYSTEM RAM          ------------------------------------------------------ 

VDP_MODE_WORD  EQU      #73c3    ; Copy of the first two VDP regs	



;		* KEYPAD JOYSTICK                                            *
JOYENA          EQU     #C0
STRB_RST        EQU     #C0
KEYENA          EQU     #80
STRB_SET        EQU     #80

JOY1DTA         EQU     #FC
JOY2DTA         EQU     #FF
