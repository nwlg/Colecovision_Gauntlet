	output "gauntlet_second_loader_test.rom"
	
; WARNING!!!!!!!!!!!!!!!
;this is just for the coleco_sim MSX	
	
	
	
	org	#4000
	
	
romheader:
		byte "AB"
		word BEGIN
		word 0,0,0,0,0,0
	


BEGIN:
		di
		im 		1
		ld 		sp,0xF380
		
		xor		a
		ld		[#6000],a
		inc		a
		ld		[#7000],a

		;set screen 2 !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
		ld		a,2
		call	#005F
		di





;jump here after setting up everything on mem
;#b8e1
;and set sp = D000
; di or ei??????
;----- extra remarks
; #95ed when loading stages ends
; after loading stages ... #9582 tries to set ram everywhere... wrong for COLECOSIMULATOR ..fixed
; #8504 proper game play start
;
;strategy
; page 1 code, page 2 megarom data
; set content in ram3
; 

	call	set_rom_page_2

	call	set_ram_pag3
	
	ld		a,4
	ld		[#7000],a	
	
	ld		hl,#8000
	ld		de,#c000
	ld		bc,#4000-1  ;********* beware of the subslot register at #FFFF
	ldir

; copy data page 2 to ram page 0
; set ram page 2 ... copy ram page 0 to ram page 2
; 
	ld		a,3					;page 2
	ld		[#7000],a	

	call	set_ram_pag0
	ld		hl,#8000
	ld		de,#0000
	ld		bc,#4000
	ldir
	
	call	set_ram_pag2
	ld		hl,#0000
	ld		de,#8000
	ld		bc,#4000
	ldir
	
; set rom page 2 ... set megarom data for page 0
; copy rom page 2 to ram page 0 ... this ram page contents extra code for final operations
;

	call	set_rom_page_2
	ld		a,1					;page 0
	ld		[#7000],a	
	ld		hl,#8000
	ld		de,#0000
	ld		bc,#4000
	ldir


; jmp code ram page 0
; from ram page 0 , set page 2 megarom ready for ram page 1 ... set ram page1
; copy megarom from page2 to page1
; set ram page 2
; set stack
; jump to game!
	ld		hl,at_100h
	ld		de,#100
	ld		bc,at_100h_end - at_100h
	ldir

	;patch ram config at #9582 ;d a.[#fffc]
	ld		a,#ff
	ld		[#fffc],a

	jp		#100



;END

;intended to set at #100

at_100h:
	ld		a,2					;page 1
	ld		[#7000],a	
;set ram page 1
	in	a,[#a8]
	and	11110011b
	or	00001100b		;slot 3
	out	[#a8],a
	;secondary slot
	ld	a,[#ffff]
	cpl
	and	11110011b
	or	00001000b		;subslot 2
	ld	[#ffff],a
	
	ld	a,2
	out	[#fd],a			;set mem page
;;;;;;;;;;;;;
	ld	hl,#8000
	ld	de,#4000
	ld	bc,#4000
	ldir
	
;set ram page 2
	in	a,[#a8]
	and	11001111b
	or	00110000b		;slot 3
	out	[#a8],a
	;secondary slot
	ld	a,[#ffff]
	cpl
	and	11001111b
	or	00100000b		;subslot 2
	ld	[#ffff],a
	
	ld	a,1
	out	[#fe],a			;set mem page
;;;;;;;;;;;;
	ld	sp,#d000
	jp	#b8e1
	
at_100h_end:	
	
	
	
	
	
	


set_ram_pag0:
	;di
	;primary slot
	in	a,[#a8]
	and	11111100b
	or	00000011b		;slot 3
	out	[#a8],a
	;secondary slot
	ld	a,[#ffff]
	cpl
	and	11111100b
	or	00000010b		;subslot 2
	ld	[#ffff],a
	
	ld	a,3
	out	[#fc],a			;set mem page
	
	;ei
	ret
		
set_ram_pag1:
	;di
	;primary slot
	in	a,[#a8]
	and	11110011b
	or	00001100b		;slot 3
	out	[#a8],a
	;secondary slot
	ld	a,[#ffff]
	cpl
	and	11110011b
	or	00001000b		;subslot 2
	ld	[#ffff],a
	
	ld	a,2
	out	[#fd],a			;set mem page
	
	;ei
	ret

set_ram_pag2:
	;di
	;primary slot
	in	a,[#a8]
	and	11001111b
	or	00110000b		;slot 3
	out	[#a8],a
	;secondary slot
	ld	a,[#ffff]
	cpl
	and	11001111b
	or	00100000b		;subslot 2
	ld	[#ffff],a
	
	ld	a,1
	out	[#fe],a			;set mem page
	
	;ei
	ret

set_ram_pag3:
	;di
	;primary slot
	in	a,[#a8]
	and	00111111b
	or	11000000b		;slot 3
	out	[#a8],a
	;secondary slot
	ld	a,[#ffff]
	cpl
	and	00111111b
	or	10000000b		;subslot 2
	ld	[#ffff],a
	
	ld	a,0
	out	[#ff],a			;set mem page
	
	;ei
	ret



set_rom_page_2:
	;di

	in	a,[#a8]
	and	11001111b
	or	00010000b		;slot 1
	out	[#a8],a

	;ei
	ret
	
	
set_rom_page_1:
	;di

	in	a,[#a8]
	and	11110011b
	or	00010000b		;slot 1
	out	[#a8],a

	;ei
	ret



	ds	#8000 - $			;megarom pag 0


	incbin "second_load.out" ; megarom pag 1 2 3 & 4





