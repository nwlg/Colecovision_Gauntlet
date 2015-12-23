; COLECOVISION - HELLO WORLD!
; By Daniel Bienvenu, 2010
; To be compiled with TNIASM

; BIOS (SOME) ENTRY POINTS
CALC_OFFSET: equ $08c0
LOAD_ASCII: equ $1f7f
FILL_VRAM: equ $1f82
MODE_1: equ $1f85
PUT_VRAM: equ $1fbe
TURN_OFF_SOUND: equ $1fd6
WRITE_REGISTER: equ $1fd9
READ_REGISTER: equ $1fdc
WRITE_VRAM: equ $1fdf

; VRAM DEFAULT TABLES
VRAM_PATTERN: equ $0000
VRAM_NAME: equ $1800
VRAM_SPRATTR: equ $1B00
VRAM_COLOR: equ $2000
VRAM_SPRGEN: equ $3800


; For 128K Megacart (for 256K one I start on $fff0 upto SLOT_15 at $ffff)
SLOT_0: equ $fff0
SLOT_1: equ $fff1
SLOT_2: equ $fff2
SLOT_3: equ $fff3
SLOT_4: equ $fff4
SLOT_5: equ $fff5
SLOT_6: equ $fff6
SLOT_7: equ $fff7
SLOT_8: equ $fff8
SLOT_9: equ $fff9
SLOT_10: equ $fffa
SLOT_11: equ $fffb
SLOT_12: equ $fffc
SLOT_13: equ $fffd
SLOT_14: equ $fffe
SLOT_15: equ $ffff



    output "hello_megacart.rom"   

page0:
	org $C000
    db "HELLO PAGE0!"
	ds	#10000 - $
page1:
	org $C000
    db "HELLO PAGE1!"
	ds	#10000 - $
page2:
	org $C000
    db "HELLO PAGE2!"
	ds	#10000 - $
page3:
	ds	#4000
page4:
	ds	#4000
page5:
	ds	#4000
page6:
	ds	#4000
page7:
	ds	#4000
page8:
	ds	#4000
page9:
	ds	#4000
page10:
	ds	#4000
page11:
	ds	#4000
page12:
	ds	#4000
page13:
	ds	#4000
page14:
	ds	#4000
page15:    
    org $8000
    
    ; HEADER
    db $aa,$55 ; use $55,$aa to avoid the default CV title screen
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
    reti
    nop
    jp Nmi
    
    db "HELLO WORLD!/PRINT ON SCREEN/2010"

    ; PROGRAM
Start:
    im 1
    
	;setup slot0
	ld hl,SLOT_0 ; Default slot of Megacart, but set again because user can do a Colecovision RESET
	call sel_slot

	
    ; CLEAR VIDEO MEMORY
    ld  hl,$0000
    ld  de,$4000
    xor a
    call FILL_VRAM
    
    ; INIT DEFAULT SCREEN GRAPHIC MODE 1
    call MODE_1

    ; NO SOUND
    call TURN_OFF_SOUND

    ; DEFAULT FONT TO VIDEO MEMORY
    call LOAD_ASCII
    
    ; COLOR WHITE ON BLACK BACKGROUND
    ld  hl,VRAM_COLOR ; COLOR TABLE
    ld  de,32
    ld  a,$f0 ; WHITE ON BLACK
    call FILL_VRAM

    ld  de,VRAM_NAME 
    call Write_HelloWorld 
    
	ld hl,SLOT_1
	call sel_slot
    ld  de,VRAM_NAME + 32
    call Write_HelloWorld 
	
	
	ld hl,SLOT_2
	call sel_slot
    ld  de,VRAM_NAME + 32 + 32
    call Write_HelloWorld 
	
	
    ; 16KB VIDEO MEMORY, 16x16 NORMAL SPRITES, AND TURN ON SCREEN
    ld  bc,$01c2 ; $01e2 ; = AND ENABLE NMI EXECUTION
    call WRITE_REGISTER
    
TheEnd:
    jp  TheEnd
    
Static_Offset:
    ld  de,VRAM_NAME+10 ; VRAM NAME TABLE + OFFSET
    ret 

    
Write_HelloWorld:
    ld  hl,#c000
    ld  bc,12 ; COUNT
    jp WRITE_VRAM


Nmi:
    ; RANDOM COLOR ON BLACK BACKGROUND
    ld  hl,VRAM_COLOR ; COLOR TABLE
    ld  de,32
    ld  a,r ; REFRESH MEMORY STATE USED AS A RANDOM VALUE
    and $f0 ; BLACK BACKGROUND
    call FILL_VRAM

    ; ABSOLUTELY NEEDED
    call READ_REGISTER
    retn
	
	
; general routines
; Slot selection
sel_slot:
	ld (slot),hl ; Saves current slot, useful because in NMI routine sometimes I switch slots to play music from OTHER slot
	ld a,(hl)
	ret

	
	ds	#c000 - $
	
PGMRAM			EQU	#7C00
slot				equ			PGMRAM ; 1