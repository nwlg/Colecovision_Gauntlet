	output	"gauntlet_second_loader_buildup.rom"
	
	
	
	
	
byte_FFFD_P1		equ #0002		;P1
byte_FFFE_P2		equ #0003		;P2
	
	
sub_38				equ	#0038		;ISR
loc_39				equ	#0039		;2 bytes
	
	
	
mem_start		equ		#120 - 16 -1	;because loc_8420 has to finish as #20

	
;those two guys are directly related with 
;		ld	hl, unk_C300
;		ld	de, loc_4000 
;		ld	bc, 600h
;		ldir
;it's probably static data



loc_433C		equ		unk_C300 + #33C
loc_4372		equ		unk_C300 + #372; static data?	well.. probably!
loc_43E6		equ		unk_C300 + #3E6; static data?	well.. probably!
loc_43A2		equ		unk_C300 + #3A2
loc_43A3		equ		unk_C300 + #3A3
loc_43AE		equ		unk_C300 + #3AE
loc_43BA		equ		unk_C300 + #3BA
loc_43D2		equ		unk_C300 + #3D2
loc_43E2		equ		unk_C300 + #3E2
loc_4422		equ		unk_C300 + #422
loc_444F		equ		unk_C300 + #44F
loc_4456		equ		unk_C300 + #456
loc_4461		equ		unk_C300 + #461
loc_4469		equ		unk_C300 + #469; static data?	well.. probably!
loc_446D		equ		unk_C300 + #46D
loc_4474		equ		unk_C300 + #474
loc_4481		equ		unk_C300 + #481
loc_448D		equ		unk_C300 + #48D
loc_4499		equ		unk_C300 + #499
loc_44A4		equ		unk_C300 + #4A4
loc_44B1		equ		unk_C300 + #4b1
loc_44C0		equ		unk_C300 + #4c0
loc_44CF		equ		unk_C300 + #4cf
loc_44DE		equ		unk_C300 + #4de
loc_450B		equ		unk_C300 + #50b
loc_451C		equ		unk_C300 + #51c
loc_4529		equ		unk_C300 + #529
loc_453A		equ		unk_C300 + #53a


unk_7F1B		equ		mem_start ;16 bytes . it's a buffer and it's cleared to 0
	
	


byte_8403		equ		unk_7F1B + 16;1


loc_8420		equ		byte_8403 + 1;2 not sure
loc_8421		equ		loc_8420 + (#21 - #20)
loc_8422		equ		loc_8420 + (#22 - #20)
loc_8423		equ		loc_8420 + (#23 - #20)
loc_8424		equ		loc_8420 + (#24 - #20)
loc_8427		equ		loc_8420 + #7
loc_842A		equ		loc_8420 + (#2A- #20)
loc_842B		equ		loc_8420 + (#2b - #20)
loc_842C		equ		loc_8420 + #c
loc_8430		equ		loc_8420 + (#30 - #20)
loc_8434		equ		loc_8420 + #14
loc_8440		equ			loc_8420 + #20
loc_8441		equ		loc_8420 + (#41 - #20)
loc_8443		equ		loc_8420 + (#43 - #20)
loc_8447		equ			loc_8420 + #27
loc_844A		equ		loc_8420 + (#4A- #20)
loc_844C		equ			loc_8420 + #2c
loc_8450		equ		loc_8420 + (#50 - #20)
loc_8457		equ		loc_8420 + (#57 - #20)
loc_847D		equ			loc_8420 + (#7d - #20)
loc_847E		equ			loc_8420 + (#7e - #20)
loc_848B		equ			loc_8420 + (#8B - #20)
loc_848C		equ		loc_8420 + (#8c - #20)
loc_848D		equ		loc_8420 + (#8d - #20)
loc_848E		equ		loc_8420 + (#8e - #20)
loc_8491		equ		loc_8420 + (#91 - #20)
loc_8492		equ			loc_8420 + (#92 - #20)
loc_8493		equ		loc_8420 + (#93 - #20)
loc_8494		equ		loc_8420 + (#94 - #20)


loc_8496		equ		loc_8420 + (#96 - #20)
loc_8497		equ			loc_8420 + (#97 - #20)
loc_849A		equ		loc_8420 + (#9a - #20)
loc_849C		equ		loc_8420 + (#9c - #20)
loc_849E		equ		loc_8420 + (#9e - #20)
loc_849F		equ		loc_8420 + (#9f - #20)
loc_84A0		equ		loc_8420 + (#a0 - #20)
loc_84A2		equ		loc_8420 + (#A2- #20)
loc_84A6		equ		loc_8420 + (#a6 - #20)
loc_84A8		equ		loc_8420 + (#a8 - #20)
loc_84A9		equ		loc_8420 + (#a9 - #20)
loc_84AC		equ		loc_8420 + (#AC- #20)
loc_84AD		equ		loc_8420 + (#ad - #20)
loc_84B2		equ		loc_8420 + (#b2 - #20)
loc_84B3		equ		loc_8420 + (#b3 - #20)
loc_84B6		equ		loc_8420 + (#b6 - #20)
loc_84B8		equ			loc_8420 + (#b8 - #20)
loc_84B9		equ		loc_8420 + (#b9 - #20)
loc_84BA		equ			loc_8420 + (#ba - #20)
loc_84BB		equ			loc_8420 + (#bb - #20)
loc_84BD		equ		loc_8420 + (#bd - #20)
loc_84C0		equ			loc_8420 + (#c0 - #20)
loc_84C1		equ		loc_8420 + (#c1 - #20)
loc_84C2		equ		loc_8420 + (#c2 - #20)
loc_84C5		equ			loc_8420 + (#c5 - #20)
aRoazpo:
loc_84C6		equ			loc_8420 + (#c6 - #20)
loc_84C7		equ		loc_8420 + (#C7- #20)
loc_84C8		equ			loc_8420 + (#c8 - #20)
loc_84C9		equ			loc_8420 + (#c9 - #20)
loc_84CC		equ		loc_8420 + (#CC- #20)
loc_84D3		equ		loc_8420 + (#d3 - #20)
loc_84D9		equ		loc_8420 + (#d9 - #20)
loc_84DA		equ		loc_8420 + (#da - #20)
loc_8433		equ		loc_8420 + (#33 - #20)
loc_8435		equ		loc_8420 + (#35 - #20)
loc_842F		equ		loc_8420 + (#2f - #20)
loc_8453		equ		loc_8420 + (#53 - #20)
loc_8455		equ		loc_8420 + (#55 - #20)
loc_844F		equ		loc_8420 + (#4f - #20)
loc_847F		equ		loc_8420 + (#7f - #20)
loc_8489		equ		loc_8420 + (#89 - #20)
loc_8499		equ		 loc_8420 + (#99 - #20);? ... inside ISR	
loc_84D5		equ		 loc_8420 + (#d5 - #20);? ... inside ISR	
loc_84DB		equ		loc_8420 + (#db - #20) ;2 bytes



word_8B08		equ		loc_84DB + 2	
unk_8B0A		equ		word_8B08 + (#0A - #08)			;2 bytes
byte_8B0D		equ		word_8B08 + (#0d - #08)
unk_8B16		equ		word_8B08 + (#16 - #08)			;2 bytes needs init??
byte_8B17		equ		word_8B08 + (#17 - #08)   	
byte_8B18		equ		word_8B08 + (#18 - #08)
word_8B19		equ		word_8B08 + (#19 - #08)				;#d bytes
byte_8B1B		equ		word_8B08 + (#1b - #08)
byte_8B22		equ		word_8B08 + (#22 - #08)
unk_8B23		equ		word_8B08 + (#23 - #08)
byte_8B25		equ		word_8B08 + (#25 - #08)
word_8B26		equ		word_8B08 + (#26 - #08)		;#d bytes
byte_8B28		equ		word_8B08 + (#28 - #08)
byte_8B2F		equ		word_8B08 + (#2f - #08)
byte_8B32		equ		word_8B08 + (#32 - #08)
word_8B33		equ		word_8B08 + (#33 - #08)		;#d bytes
byte_8B35		equ		word_8B08 + (#35 - #08)
byte_8B3C		equ		word_8B08 + (#3c - #08)
byte_8B3F		equ		word_8B08 + (#3f - #08)
byte_8B40		equ		word_8B08 + (#40 - #08)
byte_8B41		equ		word_8B08 + (#41 - #08)
byte_8B42		equ		word_8B08 + (#42 - #08)
byte_8B43		equ		word_8B08 + (#43 - #08) ;??? maybe just +1







unk_8DB2		equ		byte_8B43 + 1;16bytes... temporary!!	;TODO: data and it's variable... it writes several positions (like 4)


   ;unk_8DB2 + 16; 2 bytes	;TODO: are not used at all , this one and the previous!!!
loc_D022		equ		unk_8DB2 + 16
loc_D045		equ		loc_D022 + (#45 - #22)
 
loc_D323		equ		unk_8DB2 + 16 + (#180*2)   ;word_8BDB + 2 + (#180*2) ;#18 * 16 bytes = #180 bytes  (go backwards) 
loc_D330		equ		loc_D323 + (#D330 - #D323)		;TODO!!!!!
byte_D380		equ		loc_D330 + (#D380 - #D330)    ;#48 bytes

byte_F3E0		equ		loc_D323 + (#180*2)	+ 2+ 2	;TODO F3E0 RG1SAV Content of VDP(1) register (R#1)



unk_7FFF		equ		byte_F3E0 + 1; 1??????????????????????????
loc_600			equ		unk_7FFF + 1;#80 bytes readonly??? I think it's not readonly. Color attribs are changed after loading


loc_2000		equ		loc_600 + #80; 8 bytes
loc_2008		equ		loc_2000 + #8; #60 bytes

sub_2200		equ		loc_2008 + #60; #58 bytes

loc_2800		equ		sub_2200 + #58 ; #8
loc_2808		equ		loc_2800 + #8; #60 bytes porque lo mismo que el anterior .. NO CONFUNDIR!!!	
loc_28E8		equ		loc_2808 + #60; #18 bytes por la misma razon que lo anterior
loc_2970		equ		loc_28E8 + (#970 - #8E8) ; up to #3000 -> #3000 - #2970 = #690 


loc_5B00		equ		loc_28E8 + #690; buffer until #bc00
loc_5B20		equ		loc_5B00 + #20
loc_5B60		equ		loc_5B00 + #60
loc_5B61		equ		loc_5B00 + #61
loc_5B90		equ		loc_5B00 + #90
loc_5B91		equ		loc_5B00 + #91
loc_5BD0		equ		loc_5B00 + #D0
loc_5BE8		equ		loc_5B00 + #E8

/*
loc_5B60		equ		loc_28E8 + #18;#70 es un buffer escritura de #70 bytes ... razones...lo de antes arriba
loc_5B61		equ		loc_5B60 + 1
loc_5B90		equ		loc_5B60 + (#90 - #60)
loc_5B91		equ		loc_5B60 + (#91 - #60)
*/

loc_5C00		equ		loc_5B60 + #70; #118 bytes ... razon ... mirar arriba ... el scaner!
loc_5C3E		equ		loc_5C00 + #3e


				
loc_2A88		equ		 loc_5C00 + #118;#8 because of scanner
sub_20E8		equ		 loc_2A88 + #8  ;#18 because of scanner
loc_2288		equ		 sub_20E8 + #18 ;#8


loc_D378	equ		loc_2288 + #8;2?
loc_D37A	equ		loc_D378 + 2;#4c?
loc_D37C	equ		loc_D330 + #4c;2?
loc_D37F	equ		loc_D37C + 2;I don't know!! ... few bytes more???? let's say 1!!! if score table corrupted ... we know why!





score_table		equ		loc_D37F + 1; #f0 bytes



self_modifyng_code_area		equ		score_table + #f0 ; end_self_modifying_code - begin_self_modifying_code



byte_B1E5		equ		loc_B1E3 + 2; 	;SELF modifying code!!!!! is a cp ;TODO: not implemented yet!!!!

loc_7A0			equ		loc_680 + (#7a0 - #680)	 ;#58  bytes 

			
;loc_4000		equ		#4000	;#600 bytes ... MUST BE MOVED!


unk_C800		equ		#2000		;Beware of this!! data_block0 must be patched at #7d #7e

word_C000		equ		#8000	;first stack pointer (it should be #8000)


loc_4800		equ		#4800   ;Beware of this ... tape load!!!!!!!!!!!!!!!



;word_8BDB		equ		loc_8BDA + 1; 2

loc_640			equ		loc_600_67f + #40

unk_50AF		equ		0000		;TODO: TAPE crap
sub_8000		equ		#1400		;original buffer #8000 needs #400 bytes
loc_8001		equ		sub_8000 + 1


loc_2170		equ		0000		;TODO code writes but not writing access on scanning
	
	
	
pointer_05AAh	equ		loc_328 + #282
pointer_05C8h	equ		pointer_05AAh + (#5C8 - #5AA)
pointer_05E4h	equ		pointer_05AAh + (#5E4 - #5AA)
	
	
pointer_0436h	equ		pointer_05AAh - (#5AA - #436)
pointer_0440h	equ		pointer_0436h + (#440 - #436)
pointer_046Eh	equ		pointer_0436h + (#46E - #436)
	
	
	
	
/*
*********************************** MEGAROM PAGE 0 ********************
*/		

	
	org	#4000
	
	
romheader:
		byte "AB"
		word BEGIN
		word 0,0,0,0,0,0
	


BEGIN:
begin_for_msx_page_1:
		di
		im 		1
		ld 		sp,0xF380
		
		;init ASC16 ROM mapper
		xor		a
		ld		[#6000],a
		
		ld		[#7000],a			;both same megarom pages

		;set screen 2 !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
		ld		a,2
		call	#005F
		
		ld		a,01100010b
		out		[#99],a
		ld		a,#81		
		out		[#99],a
		
		di	
		
		

		;rom page 1 already set
		;call	set_rom_page_2
		call	set_rom_page_2_from_msxpage1

		jp		begin_msx_page_2
		
		
set_rom_page_2_from_msxpage1:
	;di

	in	a,[#a8]
	and	11001111b
	or	00010000b		;slot 1
	out	[#a8],a

	;ei
	ret
		
end_for_msx_page_1:


			

;		to be called from msx page 1 and this page set in msx pag 1 and page 2 ...but this code should be in page 2		
		org #8000 + (end_for_msx_page_1 - romheader)

begin_msx_page_2:		

		;set up ram
		;interrupts must be disabled!!!
		ld		a,1
		out		[#fd],a				;ram page 1
		inc		a
		out		[#fe],a				;ram page 2
		inc		a
		out		[#ff],a				;ram page 3



		;copy to msx page3 code (first faked coleco megarom page)
		ld		a,2				;megarom page 2 on msx page 1
		ld		[#6000],a
		ld		hl,#4000
		ld		de,#C000
		ld		bc,end_for_msx_page_3 - begin_for_msx_page_3
		ldir
		;set more pages on the coleco megarom if needed

		;;;;;;;;;;;;; adding more blocks
		ld		a,4
		out		[#ff],a
		
		ld		a,3			;megarom page 3
		ld		[#6000],a
		ld		hl,#4000
		ld		de,#c000
		ld		bc,end_megarom_page_3 - begin_megarom_page_3
		ldir	
		
		ld		a,2				;before was 2
		ld		[#6000],a		
		ld		a,3
		out		[#ff],a
		;;;;;;;;;;;;;;;;;;;;;




		;set ram visible for Z80 on msxpage1
		call	set_ram_pag1_from_msxpage2		
		;set msx page 0 with ram
		call	set_ram_pag0_from_msxpage2				
		xor		a
		out		[#fc],a				;ram page 0



		;copy self modifying code to msxpage1
		ld		hl,end_msx_page_2		;begin of the self modifying code
		ld		de,#6000			;ram should be activated there
		ld		bc,end_self_modifying_code - begin_self_modifying_code
		ldir

	
		call	set_rom_page_1_msxpage2
		
		ld		hl,launch_off_routine
		ld		de,#3000					;it will be overwritten later
		ld		bc,end_launch_off_routine - launch_off_routine
		ldir
		
		
		jp		#3000
	

launch_off_routine:
		ld		a,1					;megarom page 1
		ld		[#7000],a			;selected
	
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
		
		
		;party time!
		jp		#8000
end_launch_off_routine:

		


set_rom_page_1_msxpage2:
	;di

	in	a,[#a8]
	and	11110011b
	or	00000100b		;slot 1
	out	[#a8],a

	;ei
	ret

set_ram_pag1_from_msxpage2:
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




set_ram_pag0_from_msxpage2:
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



end_msx_page_2:




;SELF MODIFYING CODE!!!!!! ... meant to be loaded on RAM	
	
		
;to set in memory from #4000		
		
		
		org  #6000					
		;so this guy will start at #6000
begin_self_modifying_code:	


;called plenty of times!!!
sub_B4E1:				
		push	hl
		push	de

loc_B4E3:				;initial value????
		ld	hl, 0D431h ;SELF MODIFYING CODE!!!!!!
		dec	hl
		ld	a, l
		ld	d, a
		dec	l
		ld	a, h
		add	a, l
		ld	e, a
		sbc	hl, de
		ld	(loc_B4E3+1), hl
		ld	a, r
		sub	l
		pop	de
		pop	hl
		ret		
	
	
	
sub_99C1:				
		bit	7, (ix+14h)
		ret	nz
		ld	a, (byte_8403)
		bit	6, (iy-1)
		jr	z, loc_99D0
		sub	a

loc_99D0:				
		ld	(ix+0Ch), a
		ld	(ix+0Dh), 0FFh
		ld	(ix+0Eh), 1
		call	sub_AA6E
		push	ix
		ld	a, ixl
		and	20h ; ' '
		ld	ix, loc_8420
		jr	z, loc_99EE
		ld	ix, loc_8440

loc_99EE:				
		ld	a, (ix+0)
		and	7Ch ; '|'
		ld	c, a
		ld	a, (ix+1)
		and	7Ch ; '|'
		ld	b, a
		pop	ix
		ld	a, b
		or	c
		jr	nz, loc_9A04
		ld	bc, (loc_8492)

loc_9A04:				
		call	sub_AD6C
		ld	a, 80h ; '€'
		ld	(loc_B1E4+1), a    ; SELF MODIFING CODE !!!!!!!!!!!!!!!!!!!!!!
		call	loc_B1E3
		ex	af, af'
		rla
		jr	c, sub_9A2D
		push	hl
		call	sub_B1B6		;TODO!!!!!!!!!!!!!!!!
		pop	hl
		ex	af, af'
		and	55h ; 'U'
		scf
		jr	z, loc_9A41
		ld	e, a
		and	4
		jr	nz, loc_9A24
		ld	a, e

loc_9A24:				
		call	sub_B215
		call	sub_9D90
		call	sub_B13B

sub_9A2D:				
		ld	(ix+0),	c
		ld	(ix+1),	b
		bit	7, (ix+14h)
		jr	nz, loc_9A41
		ld	a, (ix+0Bh)
		and	3Fh ; '?'
		ld	(ix+0Bh), a

loc_9A41:				
		ld	a, 36h ; '6'
		ld	(loc_B1E4+1), a
		ret







sub_9DE4:				
		ld	a, (ix+2)
		rra
		rra
		rra
		and	7
		cp	3
		jr	c, loc_9DF2
		sub	3

loc_9DF2:				
		ld	de, 0
		or	a
		jr	z, loc_9DFF
		ld	e, 60h 
		dec	a
		jr	z, loc_9DFF
		ld	e, 0C0h	

loc_9DFF:				
		ld	hl, loc_EE0			;table base
		add	hl, de
		push	de
		ld	de, loc_2808
		ld	bc, 60h	
		ldir
		ld	a, (ix+2)
		and	38h ; '8'
		rrca
		rrca
		rrca
		ld	e, a
		ld	d, 0
		ld	hl, unk_9E76
		add	hl, de
		ld	a, (hl)
		and	0F0h 
		ld	(loc_9E6C+1), a
		rrca
		rrca
		rrca
		rrca
		ld	(loc_9E5B+1), a
		ld	a, (hl)
		and	0Fh
		ld	(loc_9E57+1), a
		rrca
		rrca
		rrca
		rrca
		ld	(loc_9E68+1), a
		ld	c, (hl)
		pop	de

loc_9E37:							;HERE shit is comming .... BE AWARE it's modifying loaded data (for color patterns table)
		ld	hl, loc_680
		add	hl, de
		ld	de, loc_2008			;This is RAM address
		ld	b, 60h ; '`'
		call	loc_9E4B  
		ld	hl, loc_7A0
		ld	de, sub_2200
		ld	b, 58h ; 'X'

loc_9E4B:
		ld	c, 0
		ld	a, (hl)
		and	0Fh
		jr	z, loc_9E5E
		cp	7
		ld	a, c
		jr	z, loc_9E5B
loc_9E57: 
        or      0
        jr      loc_9E5D
loc_9E5B:                               
		or      0
loc_9E5D:               
        ld      c, a

loc_9E5E:                              
        ld      a, (hl)
        and     0F0h ; '­'
        jr      z, loc_9E6F
        cp      70h ; 'p'
        ld      a, c
        jr      z, loc_9E6C
loc_9E68:
        or      0              
        jr      loc_9E6E
loc_9E6C:                               
        or      0
loc_9E6E:                               
		ld      c, a
loc_9E6F:              
		ld	a, c
		ld	(de), a
		inc	hl
		inc	de
		djnz	loc_9E4B
		ret









loc_8673:				
		ld	a, (loc_848B)							;scroll x on map
		add	a, a
		ld	h, (iy+0Dh)								;scroll y on map
		srl	h
		srl	h
		srl	h
		rra
		srl	h
		rra
		scf											;here is forcing #8000 ish address ... no way!
		
		CCF											;we want it clear now!
		
		rr	h
		rra
		
		;we've got a base address
		ld		de,sub_8000								;it will be added to this
		add		hl,de									;hl has the right value
		
		ld	l, a
		ld	a, h
		sub	4
		;cp	80h 										;check h never greater than  #84
		cp	d
		jp	nz, loc_8692
		ld	h, a

loc_8692:				
		ld	(loc_84D5+2), hl
		ld	de, loc_D022+1
		ld	c, 0Ah
		ld	a, (loc_848C)
		and	2
		jr	z, loc_86A5
		ld	de, loc_D045
		inc	c

loc_86A5:				
		ld	a, (loc_848B)
		and	2
		ld	a, 10h
		jr	z, loc_86B1
		inc	de
		ld	a, 11h

loc_86B1:				
		ld	(loc_86BC+1), a									;self modifying code !!!!!!!!!!!!!!!!!!!!!! WARNING!!!
		ld	(loc_84D3), de
		ld	ix,loc_D022+1

loc_86BC:                               
                ld      b, 10h				;this 10h should be in RAM!!!!!
                ld      (loc_8707+2), ix ; self modifying code!!!!!!!!!!!!!!!!!!!!!!
                ld      a, l
                ex      af, af'

loc_86C4:                               
                ld      a, (hl)
                or      a
                jr      z, loc_86E8
                cp      30h
                call    z, sub_B059   
                exx
                dec     a
                add     a, a
                
                add		a, a				;a=a*4
                ;ld      l, a
                
                ld		d,0
                ld		e,a
                ld		hl,unk_C300						;loc_2000
                add		hl,de
                
                ;ld      h, 20h								;ojo aqui! is referencing #2000 as tiles map base. Each byte on map is 2x2 block... here is the translation
                ;add     hl, hl
                ld      a, (hl)
                inc     hl									;OJO!!!!! era solo inc l *************************
                ld      (ix+0), a
                ld      a, (hl)
                inc     hl									;OJO!!!!! era solo inc l *************************
                ld      (ix+1), a
                ld      a, (hl)
                inc     hl
                ld      (ix+22h), a
                ld      a, (hl)
                ld      (ix+23h), a
                exx

loc_86E8:                              
                inc     l
                ld      a, l
                and     1Fh
                jr      nz, loc_86F2
                ld      a, l
                sub     20h
                ld      l, a

loc_86F2:                               
                inc     ix
                inc     ix
                djnz    loc_86C4
                ex      af, af'
                add     a, 20h
                ld      l, a
                jr      nc, loc_8707
                inc     h
                ld      a, h
                sub     4
                cp      80h
                jr      nz, loc_8707 ;-----------------------doesn't pass through ... .first tests
                ld      h, a

loc_8707:                               
                ld      ix, 0           ; self modifying code!!!!!!!!!!!!!!!!!!!!!!!
                ld      de, 44h 
                add     ix, de
                dec     c
                jr      nz, loc_86BC
                ret







sub_8714:				
		ex	af, af'
		ld	a, c
		add	a, 3
		sub	(iy+0Ch)
		and	7Fh ; ''
		cp	44h ; 'D'
		ret	nc
		cp	3
		jr	c, loc_8727
		sub	43h ; 'C'
		ret	nc

loc_8727:				
		ld	a, b
		add	a, 3
		sub	(iy+0Dh)
		and	7Fh ; ''
		cp	44h ; 'D'
		ret	nc
		cp	3
		jr	c, loc_8739
		sub	2Bh ; '+'
		ret	nc
		; here !!! selfmodifying code ???? ***************************************************
loc_8739:				
		nop					;call is gonna be written here call loc_AAFE  ...enemies related!!!!
loc_873A:				 ;****************************************
		nop
		nop
		call	loc_B4B4		;Self modifying code
		push	hl
		pop	ix
		ex	af, af'
		dec	a
		ld	l, a
		ld	h, 10h
		add	hl, hl
		add	hl, hl
		ld	a, (hl)
		inc	l
		ld	(ix+0),	a
		ld	a, (hl)
		inc	l
		ld	(ix+1),	a
		ld	a, (hl)
		inc	l
		ld	(ix+22h), a
		ld	a, (hl)
		ld	(ix+23h), a
		ret






loc_B4B4:				
		push	de
		ld	a, b
		add	a, 2
		sub	(iy+0Dh)
		and	7Eh ; '~'
		ld	(loc_B4D9+1), a
		rlca
		ld	l, a
		ld	h, 0
		add	hl, hl
		add	hl, hl
		add	hl, hl
		ld	de, (loc_84D3)
		add	hl, de
		ld	de, 0FFDDh
		add	hl, de
		ld	a, c
		add	a, 2
		sub	(iy+0Ch)
		and	7Eh ;
		rra
loc_B4D9:                              
                add     a, 0
                add     a, l
                ld      l, a
                pop     de
                ret     nc
                inc     h
                ret







sub_9093:				
		ld	ix, loc_8430
		call	loc_90AD
		jr	c, loc_90A0
		ld	(ix+2),	0FFh

loc_90A0:				
		ld	ix, loc_8450
		call	loc_90AD
		ret	c
		ld	(ix+2),	0FFh
		ret

loc_90AD:				
		ld	a, (ix+2)
		cp	20h ; ' '
		jr	nz, loc_90BE
		ld	a, 0FFh
		ld	(ix+2),	a
		bit	7, (ix+3)
		ret	nz

loc_90BE:				
		bit	7, (ix+3)
		jr	nz, loc_9106
		bit	4, (ix-9)
		jr	z, loc_9100
		inc	a
		jr	nz, loc_9100
		bit	6, (ix+4)
		jr	nz, loc_9100
		ld	a, (ix-2)
		and	3
		jr	nz, loc_9100
		bit	6, (ix-5)
		jr	nz, loc_9100
		ld	(iy+39h), 0
		ld	a, (ix-10h)
		ld	(ix+0),	a
		ld	a, (ix-0Fh)
		ld	(ix+1),	a
		ld	a, (ix+3)
		add	a, (ix-3)
		or	80h ; ''
		ld	(ix+2),	a
		ld	a, 4
		call	sub_8787

loc_9100:				
		ld	a, (ix+2)
		inc	a
		scf
		ret	z

loc_9106:				
		bit	6, (ix+3)
		jr	z, loc_9149
		ld	a, (ix+2)
		ld	e, a
		rrca
		and	3
		bit	0, e
		jr	z, loc_911E
		bit	0, (ix+3)
		jr	nz, loc_911E
		inc	a

loc_911E:				
		bit	3, e
		jr	z, loc_9124
		neg

loc_9124:				
		add	a, (ix+0)
		ld	c, a
		ld	a, e
		rlca
		rlca
		rlca
		and	3
		bit	4, e
		jr	z, loc_9139
		bit	0, (ix+3)
		jr	nz, loc_9139
		inc	a

loc_9139:				
		bit	7, e
		jr	z, loc_913F
		neg

loc_913F:				
		add	a, (ix+1)
		ld	b, a
		ld	a, 1
		ex	af, af'
		jp	loc_916F
loc_9149:				
		ld	a, 2
		bit	7, (ix+3)
		jr	nz, loc_9158
		bit	4, (ix+4)
		jr	z, loc_9158
		inc	a

loc_9158:				
		ex	af, af'
		ld	hl, loc_43BA
		ld	a, (ix+2)
		and	7
		add	a, a
		add	a, l
		ld	l, a
		ld	a, (hl)
		add	a, (ix+0)
		ld	c, a
		inc	l
		ld	a, (hl)
		add	a, (ix+1)
		ld	b, a

loc_916F:	
		and	a
		bit	6, (ix+3)
		call	nz, sub_9411
		ld	e, 0Bh
		bit	7, (ix+3)
		jr	nz, loc_9182
		ld	e, (ix-1)

loc_9182:		
		res	7, c
		res	7, b
		ld	(ix+0),	c
		ld	(ix+1),	b
		jp	c, loc_91FA
		push	de
		call	sub_9298
		pop	de
		jr	nc, loc_919C
		res	1, b
		res	1, c
		jr	loc_91F0

loc_919C:				
		bit	7, (ix+3)
		jr	z, loc_91A8
		bit	6, (ix+3)
		jr	nz, loc_91B2

loc_91A8:				
		bit	7, (ix+2)
		res	7, (ix+2)
		jr	nz, loc_91FA

loc_91B2:				
		push	de
		call	loc_924D
		pop	de
		jr	nc, loc_91E9
		dec	l
		dec	l
		dec	l
		ld	c, (hl)
		inc	l
		ld	b, (hl)
		inc	l
		ld	a, (hl)
		cp	0A0h ; ' '
		call	c, sub_944A
		bit	7, (ix+3)
		jr	nz, loc_91F0
		and	0E0h 
		ld	e, 10h
		jr	z, loc_91E4
		ld	e, 5
		cp	0A0h ; ' '
		jr	nz, loc_91E4
		ld	e, 1
		call	sub_B4E1
		and	70h ; 'p'
		add	a, 10h
		ld	(loc_84B3), a

loc_91E4:			
		call	sub_94A0
		jr	loc_91F0

loc_91E9:				
		push	de
		call	sub_936B
		pop	de
		jr	nc, loc_91FA
loc_91F0:
		ld	(ix+2),	20h
		ld	e, 0Ah
		res	6, (ix+3)
loc_91FA:
		ld	a, b
		sub	(iy+0Dh)
		call	sub_AC36
		cp	23h 
		ret	nc
		add	a, a
		add	a, a
		ld	(loc_9243+4), a
		ld	a, c
		sub	(iy+0Ch)
		call	sub_AC36
		cp	3Dh 
		ret	nc
		add	a, a
		add	a, a
		ld	(loc_9243+1), a
		ld	a, (ix+2)
		cp	20h ; ' '
		jr	z, loc_9224
		ex	af, af'
		dec	a
		jp	nz, loc_9158

loc_9224:				
		ld	a, (ix+2)
		bit	6, (ix+3)
		call	nz, sub_9403
		cp	8
		jr	nc, loc_9237
		ld	a, (loc_8491)
		and	7

loc_9237:				
		ld	hl, (loc_84DB)
		dec	l
		ld	(hl), e
		dec	l
		add	a, 8
		add	a, a
		add	a, a
		ld	(hl), a
		dec	l
loc_9243:                              
                ld      (hl), 0					;self modifying code here!!!!!!!!!!!!!!!!!!!!!!!!!!!!
                dec     l
loc_9246:
                ld      (hl), 0					;self modifying code here!!!!!!!!!!!!!!!!!!!!!!!!!!!!
                ld      (loc_84DB), hl
                scf
                ret





loc_924D:                               
                ld      d, b
                push    de
                ld      de, 4
                ld      hl, loc_5C00
                dec     c
                dec     c
                res     7, c
                ld      a, b
                sub     2
                and     7Fh
                ld      (loc_9284+1), a		;self modifying code here **************************
                ld      a, (loc_8496)
                or      a
                jr      z, loc_9272
                ld      b, a
loc_9268:                               
                ld      a, (hl)
                sub     c
                and     78h
                jr      z, loc_9279
loc_926E:                               
                add     hl, de
                djnz    loc_9268
                and     a
loc_9272:                        
                pop     de
                inc     c
                inc     c
                res     7, c
                ld      b, d
                ret
loc_9279:                             
                ld      a, (hl)
                sub     c
                and     7Fh
                cp      5
                jr      nc, loc_926E
                inc     l
                ld      a, (hl)
                dec     l
loc_9284:                               ;self modifying code here **************************
                sub     0
                and     7Fh ; ''
                cp      5
                jr      nc, loc_926E
                inc     l
                inc     l
                inc     l
                bit     3, (hl)
                jr      z, loc_9272
                dec     l
                dec     l
                dec     l
                jr      loc_926E









loc_A8C1:			
		exx
		ld	de, loc_433C
		exx
		ld	hl, (loc_84D5+2)
		ld	a, (loc_848B)
		and	3
		ld	a, 11h
		jr	nz, loc_A8D3
		dec	a
loc_A8D3:			
		ld	(loc_A8E0+1), a						;self modifying code ***************************-
		ld	c, 0Bh
		ld	a, (loc_848C)
		and	3
;warning!! something weird happened here
		jr	nz, loc_A8E0
		dec	c
loc_A8E0:				
		ld	b, 0		;self modifying code ***************************- modified by code!!
		push	hl
loc_A8E3:				
		ld	a, (hl)
		sub	20h 
		jr	c, loc_A950
		cp	0Fh
		jr	nc, loc_A950
		ex	af, af'
		bit	3, (iy-1)
		jr	z, loc_A90A
		ld	a, (hl)
		sub	1Dh
loc_A8F6:				
		sub	3
		cp	3
		jr	nc, loc_A8F6
sub_A8FC:				
		cp	(iy+24h)
		jr	nc, loc_A905
		ld	(hl), 0
		jr	loc_A950
loc_A905:				
		ld	a, (hl)
		sub	(iy+24h)
		ld	(hl), a
loc_A90A:				
		ld	a, (loc_8496)
		cp	0C0h 
		jr	nc, loc_A950
		rra
		rra
		rra
		and	0Fh
		neg
		add	a, (iy+21h)
		ld	e, a
		call	sub_B4E1
		cp	e
		ld	e, a
		jr	nc, loc_A950
		push	bc
		push	hl
		call	sub_A95D
		jr	nz, loc_A94E
		call	sub_9D96
		ld	c, b
		ld	b, a
		call	loc_A87E
		jr	c, loc_A94E
		call	sub_A98B
		jr	c, loc_A94E
		ld	hl, (loc_8494)
		ld	(hl), c
		inc	l
		ld	(hl), b
		inc	l
		call	sub_A981
		ld	(hl), a
		inc	l
		ld	(hl), 4
		inc	hl
		inc	(iy+17h)
		ld	(loc_8494), hl
loc_A94E:	
		pop	hl
		pop	bc
loc_A950:	
		call	sub_9D58
		djnz	loc_A8E3
		pop	hl
		call	sub_9D68
		dec	c
		jr	nz, loc_A8E0
		ret










sub_8555:                              
                call    sub_85ED
                call    sub_8589
                call    sub_8589
                call    sub_8589
                ld      a, (loc_8491)
                rra
                ret     c
                ld      b, 30h
                and     3
                dec     a
                jr      z, loc_8575
                ld      b, 38h
                sub     2
                jr      z, loc_8575
                ld      b, 28h

loc_8575:                               
                ld      a, b
                ld      (loc_85BB+2), a ; SELF MODIFING CODE HERE!!!!!!!!!!!!!!!!!!!!!
                ld      de, 0C8h
                ld      b, 20h
                call    loc_85BB
                ld      de, 1A0h
                ld      b, 40h
                jp      loc_85BB
sub_8589:   

                ld      a, (loc_84D9)
                inc     a
                cp      6
                jr      nz, loc_85AB
                ld      a, (loc_84DA)
                add     a, 8
                and     18h
                ld      (loc_84DA), a
                cp      10h
                jr      c, loc_85A5
                sub     10h
                jr      z, loc_85A5
                ld      a, 10h

loc_85A5:                               
                add     a, 28h
                ld      (loc_85BB+2), a ; SELF MODIFING CODE here  !!!!!!!!!!!!!!!!!!
                sub     a

loc_85AB:                             
                ld      (loc_84D9), a
                ld      b, 20h
                ld      de, 2E0h
                jr      z, loc_85BB
                add     a, 2
                ld      d, a
                ld      e, 0
                ld      b, e


loc_85BB:                               ; CODE XREF: sub_8555+29p
                                        ; sub_8555+31j ...
                ld      hl, 2800h       ; SELF MODIFING CODE here  !!!!!!!!!!!!!!!!!!
                add     hl, de          ; VRAM
                push    hl
                ld      c, 98h
                push    bc
                call    sub_B43F		;set vram pointer
                pop     bc
                ld      a, b

loc_85C8:                               
                outi
                jp      nz, loc_85C8
                ld      b, a
                push    bc
                set     3, d
                call    sub_B43F
                res     3, d
                pop     bc
                pop     hl
                push    hl
                ld      a, b

loc_85DA:                              
                outi
                jp      nz, loc_85DA
                ld      c, a
                or      a
                jr      nz, loc_85E4
                inc     b

loc_85E4:                            
                ld      hl, word_C000
                add     hl, de
                ex      de, hl
                pop     hl
                ldir
                ret






loc_8BDA:   
                ld      hl, 0							;self modifying code!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
                ld      bc, 35h 
                add     hl, bc
                push    hl
                ld      bc, 6
                add     hl, bc
                ex      (sp), hl
                ld      c, e
                ld      a, c
                ld      b, 0
                pop     de
                or      a
                jr      z, loc_8BF1
                lddr
loc_8BF1:                              
                pop     de
                ld      hl, unk_8DB2
                ld      bc, 6
                ldir
                jr.      loc_8BC8









loc_9606:				
		ld	de, 1430h
		ld	c, (iy+49h)
		ld	a, ixl
		and	20h ; ' '
		jr	nz, loc_9618
		ld	de, 14B8h
		ld	c, (iy+4Ah)

loc_9618:				
		ld	a, c
		ld	(loc_9664+1), a  ; self modifying code here!!!!!!!!!!!!!!!!!!!!!!!!!!
		bit	7, (ix+0Eh)
		jr.	z, loc_966D
		push	de
		ld	hl, 0FFD0h		;JUST TO SUBSTRACT AND GENERATE NEW VRAM ADDRESS
		add	hl, de
		ex	de, hl
		exx
		call	sub_B6C1
		exx
		pop	de
		exx
		ld	b, 3

loc_9631:				; CODE XREF: sub_97C0-18Aj
		ld	a, 41h ; 'A'
		call	sub_B6EB
		djnz	loc_9631
		ld	(ix+0Eh), 2
		ld	(ix+19h), 0
		call	sub_9719
		ld	a, (ix+4)
		ld	(hl), a
		inc	hl
		ld	a, (ix+5)
		ld	(hl), a
		inc	hl
		ld	a, (ix+6)
		ld	(hl), a
		inc	hl
		ld	(ix+17h), l
		ld	(ix+18h), h
		ld	bc, 341h

loc_965B:				; CODE XREF: sub_97C0-163j
		ld	(hl), c
		inc	hl
		djnz	loc_965B
		ld	a, (ix+13h)
		ld	(hl), a
		inc	hl

loc_9664:
		 ld      (hl), 0         ;self modifying code !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
         ld      a, (loc_8497)
         ld      (ix+1Ah), a
         ret







sub_B1B6:				
		call	sub_9D3D
		call	loc_B1E3
		call	sub_9D52
		call	loc_B1E3
		call	sub_9D62
		call	loc_B1E3
		call	sub_9D62
		call	loc_B1E3
		call	sub_9D76
		call	loc_B1E3
		call	sub_9D76
		call	loc_B1E3
		call	sub_9D3D
		call	loc_B1E3
		call	sub_9D3D

loc_B1E3:                               
                ld      a, (hl)

loc_B1E4:                               
                cp      36h             ; SELF MODIFING CODE !!!!!!!!!!!!!!!!!!!!!!
                jr      z, loc_B20B
                or      a
                jr      nz, loc_B210
                ld      de, (loc_8420)
                bit     6, (iy-54h)
                call    z, sub_B246
                jr      c, loc_B210
                ld      de, (loc_8440)
                bit     6, (iy-34h)
                call    z, sub_B246
                jr      c, loc_B210
                ld      a, (loc_B1E4+1)
                rla
                jr      c, loc_B20B
loc_B20B:                               
                ex      af, af'
                scf
                rra
                ex      af, af'
                ret
loc_B210:                             
                                    
                ex      af, af'
                and     a
                rra
                ex      af, af'
                ret









loc_B4F8:                                                                    
                ld      hl, loc_848B
                ld      a, (loc_848D)
                sub     22h
                jr      nc, loc_B505
loc_B502:                                 
                sub     a				;self modifying code here !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
                and     7Fh ; ''
loc_B505:                             
                add     a, 2
                and     7Fh
                cp      42h
                jr      c, loc_B50F
; ---------------------------------------------------------------------------
word_B50D:      dw 423Eh               ;TODO: WARNING??? SELF MODIFYING CODE???? it looks just a word mem pos (dirty programming ... nothing else!)
                                       
; ---------------------------------------------------------------------------
loc_B50F:                              
                sub     (hl)
                jr      z, loc_B520
                and     7Fh
                cp      40h
                ld      a, (hl)
                jr      c, loc_B51B
                sub     4
loc_B51B:                              
                add     a, 2
                and     7Fh
                ld      (hl), a
loc_B520:                               
                inc     hl
                ld      a, (loc_848E)
                sub     14h
                jr      nc, loc_B52B
loc_B528:                                  
                sub     a					;self modifying code !!!!!!!!!!!!!!!!!!!!!!!!!!!!!
                and     7Fh ; ''
loc_B52B:                              
                add     a, 2
                and     7Fh
                cp      5Ah
                jr      c, loc_B535
; ---------------------------------------------------------------------------
word_B533:      dw 5A3Eh               ;TODO: WARNING??? SELF MODIFYING CODE????
                                      
; ---------------------------------------------------------------------------
loc_B535:                              
                sub     (hl)
                ret     z
                and     7Fh
                cp      40h
                ld      a, (hl)
                jr      c, loc_B540
                sub     4
loc_B540:                              
                add     a, 2
                and     7Fh
                ld      (hl), a
                ret











loc_A8AC:                               
                ld      a, (hl)
                sub     c
                and     7Fh 
                cp      7
                jr.     z, loc_A8A0
                inc     l
                ld      a, (hl)
                dec     l

loc_A8B7:                               
                sub     0					;SELF MODIFYING CODE HERE!!!!!!!!!!!!!!!!
                jr.      c, loc_A8A0
                cp      7
                jr.      nc, loc_A8A0
                jr.      loc_A8A4














loc_AB88:
				ld      (ix+1), 0							;SELF MODIFYING CODE !!!!!!!!!!!!!!!!!!!
loc_AB8C:                              
                ld      c, (ix+0)
                ld      b, (ix+1)
                ld      a, (ix+3)
                bit     5, a
                jr      z, loc_AB9B
                xor     10h
loc_AB9B:                               
                or      20h ; ' '
                ld      (ix+3), a
                ld      a, e
                and     0F8h ; '°'
                ld      e, a
                ex      af, af'
                or      e
                ld      e, a
loc_ABA7:                               
                ld      a, e
                and     0E0h ; 'Ó'
                cp      80h ; 'Ç'
                jp      nz, loc_ABC1
                ld      a, (ix+3)
                cp      0C0h ; '+'
                jr      c, loc_ABB8
                xor     8
loc_ABB8:                              
                bit     5, a
                jr      z, loc_ABBE
                and     0F7h ; '¸'
loc_ABBE:                               ;
                ld      (ix+3), a
loc_ABC1:                                                                   
                ld      a, e
                and     0E0h ; 'Ó'
                cp      40h ; '@'
                jr      c, loc_ABCD
                cp      80h ; 'Ç'
                call    c, loc_AE8E
loc_ABCD:                               
                bit     2, (iy-1)
                jp      z, loc_ABF1
                ld      a, e
                and     0E0h ; 'Ó'
                jr      z, loc_ABE3
                cp      60h ; '`'
                jr      z, loc_ABE3
                bit     5, (ix+3)
                jr      nz, loc_ABF1
loc_ABE3:                               
                ld      a, (ix+3)
                add     a, 40h ; '@'
                ld      d, a
                and     3
                jr      z, loc_ABEE
                dec     d
loc_ABEE:                              
                ld      (ix+3), d
loc_ABF1:                              
                ld      (ix+2), e
                ld      a, e
                and     0E0h 
                rra
                ld      c, a
                rra
                add     a, c
                ld      c, a
                ld      a, e
                and     7
                or      40h 
                add     a, c
                bit     6, (ix+3)
                jr      z, loc_AC12
                add     a, 8
                bit     7, (ix+3)
                jr      z, loc_AC12
                add     a, 8
loc_AC12:                                                    
                ex      af, af'
                exx
                bit     3, (ix+3)
                ret     z
                pop     af
                ret









loc_AC50:                               
                jr      loc_AC52		;This jump is coming from SELF MODIFYING CODE !!!!!!!!!!!!!!!!!!

loc_AC52:
                call    sub_B4E1
                ld      d, e
                dec     d
                cp      55h ; 'U'
                jr      c, loc_AC61
                inc     d
                cp      0AAh ; '¬'
                jr      c, loc_AC61
                inc     d
loc_AC61:                              
                ld      a, d
                and     7
                ld      d, a
                ld      a, 0Dh
                ld      (loc_AC91+1), a
                ret
; ---------------------------------------------------------------------------
                ld      hl, (loc_8440)
                call    sub_AC1B
                ld      (loc_AC91+1), a
                jr      loc_AC9A
; ---------------------------------------------------------------------------
                ld      hl, (loc_8420)
                call    sub_AC1B
                ld      (loc_AC91+1), a
                jr      loc_AC9A
; ---------------------------------------------------------------------------
                ld      hl, (loc_8420)
                call    sub_AC1B
                push    hl
                ld      (loc_AC91+1), a
                ld      hl, (loc_8440)
                call    sub_AC1B

loc_AC91:                               
                cp      0					;SELF MODIFYING CODE !!!!!!!!!!!!!!!!!!!!!!! byte_AC92!!!!!!!!!!!
                jr      nc, loc_AC99
                ld      (loc_AC91+1), a
                ex      (sp), hl
loc_AC99:                               
                pop     hl

loc_AC9A:                              
                sub     a
                cp      h
                jp      nz, loc_ACA7
                ld      d, 2
                bit     7, l
                ret     nz
                ld      d, 6
                ret




end_self_modifying_code:	
	
	;end megarom pag 0

	ds	#4000 - ((end_for_msx_page_1 - romheader) + (end_msx_page_2 - begin_msx_page_2) + (end_self_modifying_code - begin_self_modifying_code))

		
		
		
		
		
		
		
		
		
		
/*
*********************************** MEGAROM PAGE 1 ********************
*/		
		
		
		
;megarom page 1 
;this should visible by Z80 on page 2 (from #8000)
		
		org #8000
		
		;call	set_ram_pag1
	
		;load self_modifying code in RAM
		;ld		hl,begin_self_modifying_code
		;ld		de,self_modifyng_code_area
		;ld		bc, end_self_modifying_code - begin_self_modifying_code
		;ldir
	
	
		;set players
		ld		a,1
		ld		[byte_FFFD_P1],a
		ld		a,2
		ld		[byte_FFFE_P2],a
	
	
		;clean mem
		ld		hl,mem_start
		ld		de,mem_start+1
		xor		a
		ld		[hl],a
		ld		bc,#4000 -1 - mem_start
		ldir
	
		ld		a,#80
		ld		[loc_8434],a
		ld		[loc_8440+#14],a
	
		
		;save VDP R#1 current value
		;ld		a,[#F3E0]
		ld		a,#E2
		ld		[byte_F3E0],a
	
	
		;init iy
		ld	iy, loc_847F
	
	
		;load default score table
		ld		hl,default_score_table
		ld		de,score_table
		ld		bc,#f0
		ldir
	
	
		ld	de, 1A00h
		call	sub_B444	; set VRAM pointer
		ld	a, 0

loc_B966:				; CODE XREF: sub_E0F4-278Bj
		out	(98h), a
		inc	a
		jr	nz, loc_B966						;cleans vram first third names table
		ld	de, 3900h
		call	sub_B444	; set VRAM pointer
		ld	hl, loc_A00							;some sprite data (#a00 to #e80)(#480 bytes) (VRAM from #3900 until #3d80)
		ld	a, 5
		ld	bc, 8098h	; port and counter
		call	sub_B587						;load some sprites generation data 
												;no from #3800, it's from #3900
		call	sub_BA55						;load more sprite data (#800 to #940) (vram up to #3ec0) 
												;then load last sprites and begining of tiles definition(this is probably wrong!) 
												;from #bc00 to #c000
		ld	de, 3300h							;setting some tiles color (5)!!!!
		call	sub_B444	; set VRAM pointer
		ld	a, 5

loc_B987:				; CODE XREF: sub_E0F4-276Aj
					; sub_E0F4-2767j
		out	(c), e								;setting some tiles color(5)!!!!
		nop
		djnz	loc_B987						
		dec	a
		jr	nz, loc_B987	
	
	
		ld	a, (byte_FFFD_P1)	; player 1 value
		call	sub_B9E6
		ld	(loc_8433), a
		ld	a, c
		ld	(loc_8435), a
		ld	a, b
		ld	(loc_842F), a
		ld	a, (byte_FFFE_P2)	; player 2 value
		call	sub_B9E6
		ld	(loc_8453), a
		ld	a, c
		ld	(loc_8455), a
		ld	a, b
		ld	(loc_844F), a
		
;		ld	de, loc_7A0
;		ld	hl, sub_2200
;		ld	bc, 58h			;probably some graphics
;		ldir

;		ld	hl, unk_C300
;		ld	de, loc_4000	;????????????????????????
;		ld	bc, 600h
;		ldir

		ld	a, 0C3h		; setting interrupt service routine vector
		ld	(sub_38), a
		ld	hl, loc_B45B	; interrupt service routine address here
		ld	(loc_39), hl;----------------------------------------;----------------------------------------
		
		ld		a,1
		ld		[loc_84D5],a	;inits internal ISR call
		
		ld	a, 0D0h
		ld	(byte_D380), a
		call	sub_94C2	; Cleans memory	buffer .. #48 bytes with #f0
		call	sub_BA26	; relocates several  small memory chunks
		ld	sp, word_C000	; Stack	pointer	.... set it at #8000
		call	sub_B483
		jp	loc_B258	




		;GAP!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!





loc_B258:						
		sub	a
		ld	hl, unk_7F1B	; after	basic setup , mem allocated ,etc
		ld	b, 10h

loc_B25E:	
		ld	(hl), a
		inc	hl				;modified!!*****************************************************
		djnz	loc_B25E	; clean	buffer
		ld	(loc_84C8), a	; init few variables
		ld	(loc_84C9), a
		inc	a
		ld	(byte_8403), a
		ld	(loc_842C), a
		ld	(loc_844C), a
		call	sub_B34C	;UP TO HERE!!! WAITING to press fire!
		;fire pressed
		call	sub_B4E1	;random number here!!! ... and selfmodiying code .... REVIEW!!!!!!!!!!!!! it's not probably right!!!!!!!!!!!!
		and	3
		add	a, 2
		ld	(loc_84BA), a

loc_B27F:				
		call	sub_B590		
		di
		call	sub_B2CA          ;original ....load from tape    
		
		ld	(iy+18h), 0
		ld	(iy+20h), 40h 
		



		
		
		
		ei							
		call	loc_8F81			;LEVEL X
		call	sub_B546			

		;assorted patches ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
		;load ram variables a this very moment 
		ld		hl,original_ram_8420_8480_init		
		ld		de,loc_8420
		ld		bc,#60
		ldir
		
		;ld		a,#c0
		;ld		[loc_847F-#31],a	
		;ld		a,#0c
		;ld		[loc_8420],a
		;ld		a,#08
		;ld		[loc_8420+1],a
		
		;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


		call	sub_8504			;STARTS THE GAME!!!! (finally!) @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
		

		jr		$		

		;**********************
		;
		; END  ... so far
		;
		;
		;***********************


sub_B34C:			
		ei
		call	sub_B590
		;
		;Activates video & stuff
		ld		a,01100010b
		out		[#99],a
		ld		a,#81		
		out		[#99],a	
		;
		;
		;
		di
		ld	(iy+18h), 0
		call	sub_B5F4
		ei

loc_B359:			
		call	loc_8B44	

loc_B35C:		
		call	sub_979C	; save controllers status
		ld	a, (loc_8434)
		and	(iy-2Bh)
		rla
		jr	nc, loc_B370	; it will fork when fire is pressed to start
		ld	a, (loc_8497)
		or	a
		jr	nz, loc_B35C
		jr	loc_B359	; looping here to show score table
; ---------------------------------------------------------------------------

loc_B370:				; CODE XREF: sub_B34C+1Aj
		ld	de, 0
		ld	b, 0
		call	sub_B5D9
		ld	de, 2000h
		ld	b, 0F0h	
		call	sub_B5D9
		bit	7, (iy+4Dh)   ;TODO: remove this one
		;not needed
		;ret	nz
/*
		;NO FOR COLECO!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
		;Cassete motor on!!! & more stuff (caps on,....)
		ld	a, 0Fh
		out	(0AAh),	a
		
		;writes rewind tape to start of side 2.....
		ld	ix, 0B3AFh
		ld	de, 500h
		call	sub_8EA0
		ld	de, 700h
		call	sub_8EA0
		ld	de, 900h
		call	sub_8EA0
		ld	de, 0B00h
		call	sub_8EA0


loc_B3A5:				
		call	sub_B40B		;checks keyboard & joysticks!!!!!!!!!!!!!!!!!!! :-)
		bit	0, (iy+8)
		jr	nz, loc_B3A5		;until is pressed (space) (row 8 bit 0)
		;NO FOR COLECO!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
*/
		ret












































































































loc_ACA7:
                cp      l
                jp      nz, loc_ACB3
                ld      d, 0
                bit     7, h
                ret     z
                ld      d, 4
                ret
loc_ACB3:
                jp      p, loc_ACBE
                ld      d, 5
                bit     7, h
                ret     nz
                ld      d, 7
                ret
loc_ACBE: 
                ld      d, 3
                bit     7, h
                ret     nz
                ld      d, 1
                ret








loc_A70F:			
		ld	a, 9
		call	sub_8787
		push	bc
		exx
		ld	c, 0
		exx
		ld	hl, sub_8000
loc_A71C:			
		ld	a, (hl)
		cp	2Fh ; '/'
		jr	nz, loc_A723
		ld	(hl), 0
loc_A723:			
		cp	80h ; ''
		call	nc, sub_9C92
		inc	hl
		ld	a, h
		cp	84h ; ''
		jr	nz, loc_A71C
		pop	bc
		ret






loc_A6E8:			
		ex	de, hl
		ld	hl, loc_5BE8
		ld	b, (iy+41h)
loc_A6EF:			
		ld	a, (hl)
		inc	l
		cp	e
		jr	nz, loc_A6F8
		ld	a, (hl)
		cp	d
		jr	z, loc_A6FC
loc_A6F8:				
		inc	l
		inc	l
		djnz	loc_A6EF
loc_A6FC:				
		inc	l
		ld	a, ixl
		and	20h ; ' '
		ld	a, (hl)
		ex	de, hl
		jr	z, loc_A70A
		ld	(loc_84C1), a
		jr.	sub_A6D6
loc_A70A:				
		ld	(loc_84C2), a
		jr.	sub_A6D6







loc_A609:				
		set	7, (iy+3Ah)
		ld	(loc_84B3+1), ix
		ld	a, (ix+14h)
		and	3Fh ; '?'
		jr	nz, loc_A633
		ld	a, (ix+9)
		or	a
		jr	z, loc_A62B
		bit	5, (ix+0Bh)
		jr	nz, loc_A62B
		dec	(ix+9)
		set	5, (ix+0Bh)
loc_A62B:				
		call	sub_A6D6
		ld	d, 99h ; ''
		jp	sub_B86D
loc_A633:				
		call	sub_B4E1
		and	7
		cp	6
		jr	nc, loc_A633
		inc	a
		ld	b, a
		ld	e, 40h ; '@'
loc_A640:
		rlc	e
		djnz	loc_A640
loc_A644:				
		rlc	e
		ld	a, (ix+14h)
		and	e
		jr	z, loc_A644
		xor	(ix+14h)
		ld	(ix+14h), a
		call	sub_B63C
		jr.	sub_A6D6















sub_875D:				
		ld	a, 0B8h	; '¸'
		ld	(byte_8B18), a
		ld	c, a
		ld	a, 7
		call	sub_88F2
		inc	a
		ld	c, 0
		call	sub_88F2
		inc	a
		call	sub_88F2
		inc	a
		call	sub_88F2
		ld	hl, word_8B08
		ld	de, word_8B08 + 1
		ld	bc, 10h
		sub	a
		ld	(hl), a
		ldir
		ld	(byte_8B40), a
		ret





sub_9719:				
		ld	hl, aRoazpo ;7F2Bh
		ld	a, (iy+47h)
		inc	(iy+47h)
		or	a
		ret	z
		ld	b, a
		ld	de, 8
loc_9728:				
		add	hl, de
		djnz	loc_9728
		ret




sub_9E7E:				
		ld	hl, loc_5B60
		ld	de, loc_5B61
		ld	bc, 2Fh	; '/'
		ld	(hl), 0

loc_9E89:				
		ldir

		ld	hl, loc_5C00
		push	hl
		pop	ix
		ld	a, (iy+17h)
		or	a
		ret	z
		ld	b, a

loc_9E97:				
		ld	a, (ix+2)
		and	0E0h ; 'à'
		cp	0A0h ; ' '
		jr	nz, loc_9EC4
		ld	a, (ix+0)
		ld	c, (hl)
		ld	(ix+0),	c
		ld	(hl), a
		inc	l
		ld	a, (ix+1)
		ld	c, (hl)
		ld	(ix+1),	c
		ld	(hl), a
		inc	l
		ld	a, (ix+2)
		ld	c, (hl)
		ld	(ix+2),	c
		ld	(hl), a
		inc	l
		ld	a, (ix+3)
		ld	c, (hl)
		ld	(ix+3),	c
		ld	(hl), a
		inc	l

loc_9EC4:				
		inc	ix
		inc	ix
		inc	ix
		inc	ix
		djnz	loc_9E97
		ret







sub_9F79:				
		ld	a, c
		sub	19h
		rlca
		push	af
		rlca

sub_9F7F:			
		rlca
		rlca
		add	a, 80h ; ''
		ld	l, a
		ld	h, 0Eh
		ld	de, loc_2970
		ld	bc, 10h
		ldir
		pop	af
		ld	c, a
		ld	hl, loc_9FA6
		add	hl, bc

loc_9F94:				
		ld	de, loc_2170
		ld	a, (hl)
		inc	hl
		ld	b, 4
		call	sub_9FA1
		ld	a, (hl)
		ld	b, 0Ch

sub_9FA1:			
		ld	(de), a
		inc	de
		djnz	sub_9FA1
		ret








sub_A066:	
		call	sub_A079
		ret	nc
		ld	c, a
		and	85h ; ''
		bit	3, c
		jr	z, loc_A073
		or	2

loc_A073:	
		bit	1, c
		ret	z
		or	8
		ret









loc_9FA6:             
                and     b
                sub     b
                sub     b
                ret     nc
                jr      nz, $ ;loc_9F6B+1			;I don't think this is used at all ... 
                sub     b
                add     a, b
                or      b
                ret     po
                ld      d, b
                ld      b, b

sub_9FB2:				
		bit	1, (iy+48h)
		ret	z
		ld	hl, sub_8000
		ld	b, 20h ; ' '

loc_9FBC:				
		push	bc
		push	hl
		ld	b, 10h

loc_9FC0:				
		ld	a, (hl)
		call	sub_A066
		ld	e, a
		ld	d, l
		ld	a, l
		xor	1Fh
		ld	l, a
		ld	a, (hl)
		call	sub_A066
		ld	(hl), e
		ld	l, d
		ld	(hl), a
		inc	l
		djnz	loc_9FC0
		ld	b, 20h ; ' '
		ld	a, (hl)

loc_9FD7:				
		ld	c, a
		call	sub_9D58
		ld	a, (hl)
		ld	(hl), c
		djnz	loc_9FD7
		pop	hl
		call	sub_9D68
		pop	bc
		djnz	loc_9FBC
		ld	de, 7Fh	; ''

loc_9FE9:				
		ld	hl, loc_8492
		ld	a, (hl)
		xor	e
		inc	a
		and	7Ch ; '|'
		ld	(hl), a
		inc	l
		ld	a, (hl)
		xor	d
		inc	a
		and	7Ch ; '|'
		ld	(hl), a
		ld	hl, loc_5C00
		ld	a, (iy+17h)
		or	a
		ret	z

loc_A001:				
		ld	b, a

loc_A002:				
		ld	a, (hl)
		xor	e
		inc	a
		and	7Ch ; '|'
		ld	(hl), a
		inc	hl
		ld	a, (hl)
		xor	d
		inc	a
		and	7Ch ; '|'

loc_A00E:				
		ld	(hl), a
		inc	hl
		inc	hl
		inc	hl
		djnz	loc_A002
		ret






unk_9001:
		jr		$			;TODO

unk_8FF9:	
		db		#0a, #0b,#0c,#0b, #0a,#00,#0d,#00		;offsets to write "level :"
		;DATA!! for screen showing level number
		;jr		$			;TODO
	


unk_9E76:       db 0A6h ; ª            ;Just readonly data??!!!
                db  3Ch ; <
                db  74h ; t
                db 0D5h ; i
                db 0A9h ; ®
                db 0FEh ; ¦
                db 0A6h ; ª
                db 0A9h ; ®









sub_A9F4:				
		res	3, (iy-51h)
		ld	bc, (loc_8420)
		ld	ix, loc_8440
		ld	a, (loc_8427)
		jr	loc_AA14


sub_AA05:				
		res	3, (iy-31h)
		ld	bc, (loc_8440)
		ld	ix, loc_8420
		ld	a, (loc_8447)

loc_AA14:				
		bit	0, (iy+12h)
		ret	nz
		ld	e, a
		and	0Fh
		ret	z
		ld	a, (ix+7)
		and	0Fh
		ret	nz
		set	4, (ix+0Eh)
		bit	0, e
		jr	z, loc_AA39
		ld	a, b
		sub	4
		and	7Fh ; ''
		cp	(ix+1)
		jr	nz, loc_AA39
		set	0, (ix+7)

loc_AA39:				
		bit	1, e
		jr	z, loc_AA4B
		ld	a, b
		add	a, 4
		and	7Fh ; ''
		cp	(ix+1)
		jr	nz, loc_AA4B
		set	1, (ix+7)

loc_AA4B:				;
		bit	2, e
		jr	z, loc_AA5D
		ld	a, c
		sub	4
		and	7Fh ; ''
		cp	(ix+0)
		jr	nz, loc_AA5D
		set	2, (ix+7)

loc_AA5D:				
		bit	3, e
		ret	z
		ld	a, c
		add	a, 4
		and	7Fh ; ''
		cp	(ix+0)
		ret	nz
		set	3, (ix+7)
		ret





sub_AC1B:                               
                ld      a, c
                sub     l
                call    sub_AC36
                ld      l, a
                cp      80h ; 'Ç'
                jr      c, loc_AC27
                neg
loc_AC27:                               
                ld      d, a
                ld      a, b
                sub     h
                call    sub_AC36
                ld      h, a
                cp      80h ; 'Ç'
                jr      c, loc_AC34
                neg
loc_AC34:                               
                add     a, d
                ret







sub_B86D:				
		ld	a, ixl
		and	20h 
sub_B871:			
		jr	z, loc_B87C
		ld	hl, loc_8423
		set	0, (iy-54h)
		jr	sub_B883

loc_B87C:				
		ld	hl, loc_8443
		set	0, (iy-34h)
sub_B883:				
		ld	a, (hl)
		sub	d
		daa
		ld	(hl), a
		dec	l
		ld	a, (hl)
		sbc	a, 0
		daa
		ld	(hl), a
		ret	nc
		ld	(hl), 0
		inc	l
		ld	(hl), 0
		dec	l
		ret








sub_B146:		
		ld	(iy+31h), 0
		ex	af, af'
		ld	l, (ix+1Eh)
		ld	h, (ix+1Fh)
		call	sub_9D90
		ld	(iy+30h), 0FFh
		ld	h, 84h ; ''
		ld	de, loc_5BD0

loc_B15D:				
		ld	a, (de)
		sub	c
		call	sub_AC46
		srl	a
		srl	a
		add	a, 69h ; 'i'
		ld	l, a
		ld	a, (hl)
		push	af
		inc	e
		ld	a, (de)
		sub	b
		call	sub_AC46
		srl	a
		srl	a
		add	a, 69h ; 'i'
		ld	l, a
		pop	af
		add	a, (hl)
		jr	c, loc_B1AD
		jr	z, loc_B1AD
		cp	(iy+30h)
		jr	nz, loc_B190
		inc	(iy+31h)
		inc	ix
		inc	ix
		inc	ix
		inc	ix
		jr	loc_B19D
loc_B190:				
		jr	nc, loc_B1AD
		ld	(iy+30h), a
		ld	ix, loc_5B00
		ld	(iy+31h), 1
loc_B19D:	
		dec	e
		ld	a, (de)
		ld	(ix+0),	a
		inc	e
		ld	a, (de)
		ld	(ix+1),	a
		inc	e
		ld	a, (de)
		ld	(ix+2),	a
		dec	e
loc_B1AD:	
		inc	e
		inc	e
		inc	e
		ex	af, af'
		dec	a
		ret	z
		ex	af, af'
		jr	loc_B15D










loc_B095:			
		bit	1, (ix+0Eh)
		ret	z
		bit	2, (ix+0Eh)
		jr	nz, loc_B11D
		ld	a, (loc_84AC)
		or	a
		jr	z, loc_B118
		push	ix
		call	sub_B146
		ld	ix, loc_5B00
		ld	a, (iy+31h)
		or	a
		jr	z, loc_B116
		ld	c, a
		dec	a
		jr	z, loc_B0CC
loc_B0B9:			
		call	sub_B4E1
		and	7
		cp	c
		jr	nc, loc_B0B9
		or	a
		jr	z, loc_B0CC
		ld	de, 4
loc_B0C7:				
		add	ix, de
		dec	a
		jr	nz, loc_B0C7
loc_B0CC:				
		ld	c, (ix+0)
		ld	b, (ix+1)
		ld	e, (ix+2)
		pop	ix
		call	sub_AD6C
		ld	a, (ix+0Dh)
		and	7
		ld	c, 80h ; ''
		jr	z, loc_B0E8

loc_B0E3:				
		rlc	c
		dec	a
		jr	nz, loc_B0E3

loc_B0E8:				
		rlc	c
		ld	a, e
		and	c
		jr	z, loc_B0E8
		call	sub_B215
		ld	e, (hl)
		call	sub_9D90
		call	sub_A823
		jr	c, loc_B118
		call	sub_A843
		jr	c, loc_B118
		ld	(ix+1Dh), e
		ld	(ix+0),	c
		ld	(ix+1),	b
		set	2, (ix+0Eh)

loc_B10C:				
		ld	(ix+16h), 4
		ld	a, 0Bh
		call	sub_8787
		ret

loc_B116:				
		pop	ix

loc_B118:				
		res	1, (ix+0Eh)
		ret

loc_B11D:			
		dec	(ix+16h)
		ret	nz
		res	2, (ix+0Eh)
		res	1, (ix+0Eh)
		ld	c, (ix+0)
		ld	b, (ix+1)
		call	sub_B13B
		ld	a, (ix+1Dh)
		sub	36h ; '6'
		ret	nz
		jp	loc_A59A

sub_B13B:				
		call	loc_A87E
		ret	nc
		inc	l
		inc	l
		call	sub_A554
		jr	sub_B13B








sub_AFD6:			
		ld	a, l
		dec	a
		rrca
		rrca
		rrca
		rrca
		inc	a
		and	7
		jr	z, loc_AFFC
		ld	d, a
		srl	a
		add	a, l
		ld	l, 0FFh
loc_AFE7:			
		inc	l
		sub	d
		jr	nc, loc_AFE7
		bit	4, l
		jr	z, loc_AFF1
		ld	l, 0Fh
loc_AFF1:			
		ld	a, l
		srl	a
		add	a, h
		ld	h, 0FFh

loc_AFF7:			
		inc	h
		sub	l
		jr	nc, loc_AFF7
		ret
loc_AFFC:				
		pop	af
		ret





loc_AF61:				
		ld	a, r
		cp	7
		ret	nc
		rra
		jr	c, loc_AF77
		bit	7, (iy-54h)
		ret	nz
		ld	hl, (loc_8420)
		ld	a, (loc_842A)
		or	a
		jr	z, loc_AF84
loc_AF77:				
		bit	7, (iy-34h)
		ret	nz
		ld	hl, (loc_8440)
		ld	a, (loc_844A)
		or	a
		ret	nz
loc_AF84:				
		ld	(iy+2Ch), 0
		ld	a, l
		sub	c
		call	sub_AC46
		jr	c, loc_AF93
		set	3, (iy+2Ch)
loc_AF93:				
		add	a, a
		ld	l, a
		ld	a, h
		sub	b
		call	sub_AC46
		jr	c, loc_AFA0
		set	7, (iy+2Ch)
loc_AFA0:				
		add	a, a
		ld	h, a
		cp	l
		jr	nc, loc_AFAA
		call	sub_AFD6
		jr	loc_AFB2
loc_AFAA:				
		ld	h, l
		ld	l, a
		call	sub_AFD6
		ld	a, h
		ld	h, d
		ld	d, a

loc_AFB2:			
		ld	a, h
		add	a, a
		add	a, a
		add	a, a
		add	a, a
		or	d
		or	(iy+2Ch)
		ld	d, a
		ld	a, l
		or	0C0h ; 'À'
		ld	hl, (loc_84A9)
		ld	(hl), c
		inc	l
		ld	(hl), b
		dec	(hl)
		inc	l
		ld	(hl), d
		inc	l
		ld	(hl), a
		inc	l
		ld	(loc_84A9), hl
		inc	(iy+29h)
		ld	a, 0Ch
		jp	sub_8787




loc_AE8E:				
		bit	4, (iy+29h)
		ret	nz
		cp	60h ; '`'
		jp	z, loc_AF61
		ld	l, 0
		ld	a, e
		and	3
		jr	z, loc_AEE6
		cp	2
		jr	z, loc_AF18
		bit	7, (iy-54h)
		jr	nz, loc_AEC6
		ld	a, (loc_8420)
		sub	c
		call	sub_AC46
		ld	h, a
		ld	a, (loc_8421)
		sub	b
		call	sub_AC46
		sub	h
		add	a, 2
		cp	5
		jr	nc, loc_AEC6
		sub	2
		add	a, h
		add	a, h
		jp	loc_AF4A
loc_AEC6:				
		bit	7, (iy-34h)
		ret	nz
		ld	a, (loc_8440)
		sub	c
		call	sub_AC46
		ld	h, a
		ld	a, (loc_8441)
		sub	b
		call	sub_AC46
		sub	h
loc_AEDB:
		add     a, 2				;??????????????????????????????????

		cp	5
		ret	nc
		sub	2
		add	a, h
		add	a, h
		jr	loc_AF48

loc_AEE6:				; CODE XREF: RAM:AE9Dj
		bit	7, (iy-54h)
		jr	nz, loc_AF00
		ld	a, (loc_8420)
		sub	c
		call	sub_AC46
		cp	3
		jr	nc, loc_AF00
		ld	a, (loc_8421)
		sub	b
		call	sub_AC46
		jr	loc_AF4A
; ---------------------------------------------------------------------------

loc_AF00:				
		bit	7, (iy-34h)
		ret	nz
		ld	a, (loc_8440)
		sub	c
		call	sub_AC46
		cp	3
		ret	nc
		ld	a, (loc_8441)
		sub	b
		call	sub_AC46
		jr	loc_AF48
; ---------------------------------------------------------------------------

loc_AF18:				
		bit	7, (iy-54h)
		jr	nz, loc_AF32
		ld	a, (loc_8421)
		sub	b
		call	sub_AC46
		cp	3
		jr	nc, loc_AF32
		ld	a, (loc_8420)
		sub	c
		call	sub_AC46
		jr	loc_AF4A
; ---------------------------------------------------------------------------

loc_AF32:				
		bit	7, (iy-34h)
		ret	nz
		ld	a, (loc_8441)
		sub	b
		call	sub_AC46
		cp	3
		ret	nc
		ld	a, (loc_8440)
		sub	c
		call	sub_AC46

loc_AF48:				
		set	5, l

loc_AF4A:				
		ld	a, e
		and	7
		add	a, a
		add	a, a
		add	a, 90h ; ''
		add	a, l
		ld	l, a
		ld	h, 5Bh ; '['
		cp	(hl)
		ret	nc
		ld	(hl), a
		inc	l
		ld	(hl), c
		dec	(hl)
		inc	l
		ld	(hl), b
		dec	(hl)
		inc	l
		ld	(hl), e
		ret
























loc_AE71:
		ld	a, (loc_84A2)
		add	a, 1
		daa
		ld	(loc_84A2), a
		ld	a, e
		ld	d, (iy+25h)
		cp	20h ; ' '
		jr	c, loc_AE85
		ld	d, (iy+26h)
loc_AE85:				
		and	18h
		sub	d
		jr.	c, loc_AE6A
		ld	a, e
		sub	d
		ld	e, a
		ret
		


loc_ACF0:	
		ld	a, b
		or	a
		ld	a, 19h
		ret	z
		sub	a
		ret




loc_ACD9:				
		ld	a, c
		or	a
sub_ACDB:
		jr	nz, loc_ACF0
		bit	7, (iy-54h)
		jr	nz, loc_ACF0
		ld	a, b
		or	a
		ld	a, 24h ; '$'
		ret	nz
		bit	7, (iy-34h)
		ret	nz
		ld	a, 2Fh ; '/'
		ret





sub_B823:				;
		ld	a, (ix+3)
		add	a, e
		daa
		ld	(ix+3),	a
		ld	a, (ix+2)
		adc	a, d
		daa
		ld	(ix+2),	a
		set	0, (ix+0Bh)
		ret	nc
		ld	(ix+2),	99h ; ''
		ld	(ix+3),	99h ; ''
		ret





sub_A730:	
		ld	a, (ix+8)
		add	a, (ix+9)
		bit	1, (ix+14h)
		jr	nz, loc_A73F
		cp	0Ah
		ret
loc_A73F:			
		cp	0Fh
		ret






loc_A657:				
		cp	13h
		jr	nz, loc_A66C
		bit	6, (iy-1)
		jr	z, sub_A6D6
		ld	a, (ix+0Ch)
		add	a, 1
		daa
		ld	(ix+0Ch), a
		jr	sub_A6D6

loc_A66C:				
		cp	16h
		jr	nc, loc_A678
		ld	de, 100h
		call	sub_B823
		jr	sub_A6D6

loc_A678:				
		cp	18h
		jr	nc, loc_A68E

loc_A67C:				
		call	sub_A730
		ret	nc
		bit	4, (ix+0Bh)
		ret	nz
		inc	(ix+9)
		set	4, (ix+0Bh)
		jr	sub_A6D6

loc_A68E:				
		jr	nz, loc_A69B
		ld	(ix+0Ah), 8Ch ;	''
		ld	a, 4
		call	sub_8787
		jr	loc_A6E1

loc_A69B:				
		cp	1Fh
		jr	nz, loc_A6B6
		call	sub_A730
		ret	nc
		bit	2, (ix+0Bh)
		ret	nz
		inc	(ix+8)
		set	2, (ix+0Bh)
		ld	a, 7
		call	sub_8787
		jr	loc_A6DB

loc_A6B6:				
		ld	e, 80h ; ''
		sub	18h

loc_A6BA:				
		rlc	e
		dec	a
		jr	nz, loc_A6BA
		ld	a, e
		and	(ix+14h)
		jr	nz, loc_A67C
		ld	a, e
		ld	(iy+3Ah), a
		ld	(loc_84B3+1), ix
		or	(ix+14h)
		ld	(ix+14h), a
		call	sub_B63C


sub_A6D6:			
		ld	a, 11h
		call	sub_8787
loc_A6DB:			
		ld	de, 100h
		call	sub_B841
loc_A6E1:			
		ld	(hl), 0
		ld	(iy+39h), 0
		ret







loc_A5E7:			
		ld	a, (loc_849E)
		and	88h ; ''
		ret	nz
		bit	3, (ix+0Bh)
		ret	nz
		dec	(ix+8)
		set	3, (ix+0Bh)
		ld	(loc_849A), hl
		ld	(loc_849C), hl
		ld	(iy+1Fh), 0FDh 
		ld	a, 0Eh
		call	sub_8787
		ret





sub_A9C3:				
		ld	a, ixl
		and	20h ; ' '
		jr	nz, loc_A9D4
		bit	6, (iy-54h)
		ret	nz
		ld	de, (loc_8420)
		jr	loc_A9DD

loc_A9D4:				
		bit	6, (iy-34h)
		ret	nz
		ld	de, (loc_8440)

loc_A9DD:			
		ld	a, e
		add	a, 3
		sub	c
		and	7Fh ; ''
		cp	7
		ret	nc
		ld	a, d
		add	a, 3
		sub	b
		and	7Fh ; ''
		cp	7
		ret	nc
		set	3, (ix+0Eh)
		ret






sub_A823:			
		ld	a, ixl
		and	20h ; ' '
		jr	nz, loc_A839
		bit	7, (iy-54h)
		ret	nz
		ld	a, (loc_8420)

loc_A831:			
		sub	c
		call	sub_AC46
		cp	3Dh ; '='
		ccf
		ret

loc_A839:				
		bit	7, (iy-34h)
		ret	nz
		ld	a, (loc_8440)
		jr	loc_A831






sub_A742:				
		inc	c
		inc	c
		res	7, c
		call	sub_A823
		jr	c, loc_A760
		bit	1, c
		ret	z
		call	sub_9D58
		call	sub_A7E6
		jr	c, loc_A760
		bit	1, b
		ret	z
		call	sub_9D68
		call	sub_A7E6
		ret	nc

loc_A760:				
		dec	c
		dec	c
		res	7, c
		ld	(ix+1Dh), 0
		res	3, e
		ret


sub_A76B:                               
                dec     c
                dec     c
                res     7, c
                call    sub_A823
                jr      c, loc_A789
                bit     1, c
                ret     z
                call    sub_9D7C
                call    sub_A7E6
                jr      c, loc_A789
                bit     1, b
                ret     z
                call    sub_9D68
                call    sub_A7E6
                ret     nc

loc_A789:                              
                inc     c
                inc     c
                res     7, c
                ld      (ix+1Dh), 0
                res     2, e
                ret











sub_A794:				
		inc	b
		inc	b
		res	7, b
		call	sub_A843
		jr	c, loc_A7B2
		bit	1, b
		ret	z
		call	sub_9D68
		call	sub_A7E6
		jr	c, loc_A7B2
		bit	1, c
		ret	z
		call	sub_9D58
		call	sub_A7E6
		ret	nc

loc_A7B2:				
		dec	b
		dec	b
		res	7, b
		ld	(ix+1Dh), 0
		res	1, e
		ret
		
		



sub_A7E6:				
		ld	a, (hl)
		and	7Fh ; ''
		ret	z
		cp	11h
		ret	c
		cp	13h
		jr	nc, loc_A7FB
		ld	a, (ix+8)
		sub	1
		ret	c
		ld	a, 12h
		jr	loc_A818

loc_A7FB:				
		cp	20h ; ' '
		jr	c, loc_A818
		cp	2Fh ; '/'
		jr	nc, loc_A811
		bit	5, (ix+14h)
		jr	nz, loc_A818
		bit	3, (ix+15h)
		jr	nz, loc_A818
		scf
		ret

loc_A811:				
		cp	33h ; '3'
		jr	c, loc_A818
		cp	36h ; '6'
		ret	c

loc_A818:				
		ld	(ix+1Eh), l
		ld	(ix+1Fh), h
		ld	(ix+1Dh), a
		and	a
		ret




sub_A843:				
		ld	a, ixl
		and	20h ; ' '
		jr	nz, loc_A859
		bit	7, (iy-54h)
		ret	nz
		ld	a, (loc_8421)
loc_A851:			
		sub	b
		call	sub_AC46
		cp	23h ; '#'
		ccf
		ret
loc_A859:				
		bit	7, (iy-34h)
		ret	nz
		ld	a, (loc_8441)
		jr	loc_A851








sub_A7BD:				
		dec	b
		dec	b
		res	7, b
		call	sub_A843
		jr	c, loc_A7DB
		bit	1, b
		ret	z
		call	sub_9D43
		call	sub_A7E6
		jr	c, loc_A7DB
		bit	1, c
		ret	z
		call	sub_9D58
		call	sub_A7E6
		ret	nc

loc_A7DB:				
		inc	b
		inc	b
		res	7, b
		ld	(ix+1Dh), 0
		res	0, e
		ret







loc_A491:				
		ld	a, (ix+7)
		bit	4, a
		jr	z, loc_A49F
		bit	4, (ix+0Eh)
		jr	nz, loc_A49F
		sub	a

loc_A49F:				
		and	0Fh
		ret	z
		ld	e, a
		ld	c, (ix+0)
		ld	b, (ix+1)
		call	sub_AD6C
		ld	a, e
		and	3
		jr	z, loc_A4C1
		cp	3
		jr	z, loc_A4C1
		rra
		call	c, sub_A7BD
		bit	1, e
		call	nz, sub_A794
		call	sub_AD6C

loc_A4C1:				
		ld	a, (ix+1Dh)
		cp	36h ; '6'
		jr	z, loc_A4EB
		push	af
		ld	(ix+1Dh), 0
		ld	a, e
		and	0Ch
		cp	0Ch
		jr	z, loc_A4E7
		bit	2, e

sub_A4D6:	
		call sub_A76B

		bit	3, e
		call	nz, sub_A742
		ld	a, (ix+1Dh)
		or	a
		jr	z, loc_A4E7
		pop	af
		jr	loc_A4EB

loc_A4E7:			
		pop	af
		ld	(ix+1Dh), a

loc_A4EB:			
		ld	a, e
		or	a
		jr	z, loc_A503
		bit	0, (iy+12h)
		jr	z, loc_A503
		bit	4, (ix+0Eh)
		jr	nz, loc_A503
		ld	a, (ix+0Eh)
		add	a, 40h ; '@'
		ld	(ix+0Eh), a

loc_A503:				
		call	loc_A87E
		jr	nc, loc_A529
		inc	l
		inc	l
		ld	a, (hl)
		ld	e, a
		and	0E0h ; 'à'
		jr	z, loc_A53A
		cp	0A0h ; ' '
		ret	z
		ld	a, (iy+12h)
		and	3
		ret	nz
		ld	a, e
		sub	8
		ld	(hl), a
		cpl
		and	18h
		call	z, sub_A554
		ld	de, 25h	; '%'
		jp	sub_B841

loc_A529:				
		call	sub_A9C3
		ret	c
		ld	a, (ix+1Dh)
		or	a
		jr	nz, loc_A570
		ld	(ix+0),	c
		ld	(ix+1),	b
		ret

loc_A53A:	
		ld	d, (ix+18h)
		bit	3, (hl)
		jr	nz, loc_A54B
		ld	d, (ix+19h)
		bit	4, (hl)
		jr	nz, loc_A54B
		ld	d, (ix+17h)

loc_A54B:		
		push	hl
		call	sub_B86D
		pop	hl
		sub	a
		call	sub_8787

sub_A554:				
		inc	l
		ld	de, (loc_8494)
		dec	de
		ld	a, (de)
		ld	(hl), a
		dec	l
		dec	e
		ld	a, (de)
		ld	(hl), a
		dec	l
		dec	e
		ld	a, (de)
		ld	(hl), a
		dec	l
		dec	e
		ld	a, (de)
		ld	(hl), a
		ld	(loc_8494), de
		dec	(iy+17h)
		ret


loc_A570:				
		ld	l, (ix+1Eh)
		ld	h, (ix+1Fh)
		cp	13h
		jr.	c, loc_A5E7
		cp	20h ; ' '
		jp	c, loc_A657 
		cp	2Fh ; '/'
		jr	c, loc_A5C8
		jp	z, loc_A70F
		cp	30h ; '0'
		jr	z, loc_A5C3
		cp	32h ; '2'
		jr.	c, loc_A609
		jp	z, loc_A6E8
		sub	36h ; '6'
		ret	c
		ld	(ix+0),	c
		ld	(ix+1),	b

loc_A59A:	
		set	6, (ix+0Bh)
		ld	(ix+0Eh), 0
		ld	(ix+0Dh), 0
		ld	(ix+16h), 18h
		bit	6, (iy-1)
		jr	nz, loc_A5BD
		or	a
		jr	z, loc_A5BA
		add	a, a
		add	a, a
		ld	(ix+0Ch), a
		jr	loc_A5BD

loc_A5BA:				
		inc	(ix+0Ch)
loc_A5BD:				
		ld	a, 6
		call	sub_8787
		ret

loc_A5C3:				
		set	1, (ix+0Eh)
		ret
loc_A5C8:	
		bit	0, (iy+12h)
		ret	z
		ld	de, loc_43AE
		call	sub_A863
sub_A5D3:				
		ld	e, a
		ld	a, (hl)
		sub	1Dh
loc_A5D7:		
		sub	3
		cp	3
		jr	nc, loc_A5D7
		cp	e
		jr	c, loc_A5E4
		ld	a, (hl)
		sub	e
		ld	(hl), a
		ret
loc_A5E4:				
		ld	(hl), 0
		ret










sub_A863:				
		ld	a, (ix+15h)
		rra
		and	6
		bit	5, (ix+14h)
		jr	z, loc_A871
		add	a, 4
loc_A871:		
		add	a, e
		ld	e, a
		ld	a, (de)
		srl	a
		ret	nc
		bit	1, (iy+12h)
		ret	z
		inc	a
		ret










sub_A079:				
		cp	7Fh ; ''
		jr	nc, loc_A080
		cp	10h
		ret
loc_A080:	
		cp	90h ; ''
		ret


sub_A054:			
		call	sub_A079
		ret	nc
		ld	c, a
		and	8Ah ; ''
		bit	2, c
		jr	z, loc_A060
		inc	a

loc_A060:				
		bit	0, c
		ret	z
		or	4
		ret






loc_A015:				
		bit	0, (iy+48h)
		ret	z
		ld	hl, sub_8000
		ld	b, 20h ; ' '

loc_A01F:				
		push	bc
		push	hl
		ld	b, 10h

loc_A023:				
		ld	a, (hl)
		call	sub_A054
		ld	e, a
		push	hl
		ld	a, l
		xor	0E0h ; 'à'
		ld	l, a
		ld	a, h
		xor	3
		ld	h, a
		ld	a, (hl)
		call	sub_A054
		ld	(hl), e
		pop	hl
		ld	(hl), a
		call	sub_9D68
		djnz	loc_A023
		ld	b, 20h ; ' '
		ld	a, (hl)

loc_A040:				
		ld	c, a
		call	sub_9D68
		ld	a, (hl)
		ld	(hl), c
		djnz	loc_A040
		pop	hl
		call	sub_9D58
		pop	bc
		djnz	loc_A01F
		ld	de, 7F00h
		jr.	loc_9FE9
		
		




sub_94D0:	
		call	sub_B4E1
		and	0Fh
		cp	0Bh
		jr	nc, sub_94D0
		add	a, 0
		daa
		add	a, 20h ; ' '
		daa
		ld	(iy+37h), a
		ld	(iy+38h), 0Ch
		ret





sub_9D76:				
		ld	a, c
		sub	4
		and	7Fh 
		ld	c, a

sub_9D7C:		
		dec	l
		ld	a, l
		cpl
		and	1Fh
		ret	nz
		ld	a, l
		add	a, 20h 
		ld	l, a
		ret






sub_9D62:				
		ld	a, b
		add	a, 4
		and	7Fh 
		ld	b, a

sub_9D68:			
		ld	a, l
		add	a, 20h 
		ld	l, a
		ret	nc
		inc	h
		ld	a, h
		sub	4
		cp	80h 
		ret	nz
		ld	h, a
		ret






sub_9D52:	
		ld	a, c
		add	a, 4
		and	7Fh 
		ld	c, a
sub_9D58:				
		inc	l
		ld	a, l
		and	1Fh
		ret	nz
		ld	a, l
		sub	20h 
		ld	l, a
		ret





sub_9D3D:				
		ld	a, b
		sub	4
		and	7Fh 
		ld	b, a
sub_9D43:		
		ld	a, l
		sub	20h 
		ld	l, a
		ret	nc
		dec	h
		ld	a, h
		cp	7Fh 
		ret	nz
		ld	a, h
		add	a, 4
		ld	h, a
		ret




sub_B454:				
		ld	a, e
		out	(99h), a
		ld	a, d
		out	(99h), a
		ret



sub_B44E:				
		di
		call	sub_B454
		ei
		ret



loc_966D:			
		ld	a, (loc_8497)
		sub	(ix+1Ah)
		cp	8
		jr	nc, loc_9682
		ld	a, (ix+7)
		and	20h ; ' '
		ld	(ix+7),	a
		jr	loc_9688

loc_9682:				
		ld	a, (loc_8497)
		ld	(ix+1Ah), a

loc_9688:				
		ld	c, 0
		ld	a, (ix+19h)
		bit	2, (ix+7)
		jr	z, loc_9698
		or	a
		jr	z, loc_9698
		inc	c
		dec	a

loc_9698:				
		bit	3, (ix+7)
		jr	z, loc_96A4
		cp	2
		jr	z, loc_96A4
		inc	c
		inc	a

loc_96A4:			
		push	af
		ld	a, (ix+17h)
		add	a, (ix+19h)
		ld	l, a
		ld	h, (ix+18h)
		exx
		set	5, d
		set	0, d
		call	sub_B44E   
		res	0, d
		in	a, (98h)
		ld	c, a
		exx
		ld	a, c
		exx
		or	a
		jr	nz, loc_96C8
		ld	a, c
		rrca
		rrca
		rrca
		rrca
		ld	c, a

loc_96C8:				
		ld	a, (ix+19h)
		add	a, a
		add	a, a
		add	a, a
		add	a, e
		ld	e, a
		call	sub_B43F
		res	5, d
		ld	a, c
		ld	c, 8

loc_96D8:				
		out	(98h), a
		dec	c
		jr	nz, loc_96D8
		exx
		ld	a, (hl)
		cp	20h ; ' '
		jr	nz, loc_96E5
		ld	a, 40h 

loc_96E5:				
		bit	0, (ix+7)
		jr	z, loc_96F2
		inc	a
		cp	5Bh ; '['
		jr	nz, loc_96F2
		ld	a, 40h ; '@'

loc_96F2:				
		bit	1, (ix+7)
		jr	z, loc_96FF
		dec	a
		cp	3Fh ; '?'
		jr	nz, loc_96FF
		ld	a, 5Ah 

loc_96FF:		
		cp	40h ; '@'
		jr	nz, loc_9705
		ld	a, 20h ; ' '

loc_9705:			
		ld	(hl), a
		call	sub_B6EB
		pop	af
		ld	(ix+19h), a
		bit	5, (ix+7)
		ret	z
		ld	(ix+0Eh), 0
		jp	sub_980C










loc_8BC8:                               
                pop     ix
                ld      bc, 8
                add     ix, bc
                pop     bc
                dec     b
                jp      nz, loc_8B50
                ld      (iy+47h), 0
                jr      loc_8C0C



sub_8BFC:      
                sub     40h
                jr      nc, loc_8C01
                sub     a

loc_8C01:  
                sla     c
                rla
                sla     c
                rla
                rrca
                rrca
sub_8C09:           
                ld      (hl), a
                inc     hl
                ret

loc_8C0C:                               ;
                ld      de, 158h        ; VRAM address
                ld      hl, 50h         ; countdown counter
                ld      b, 0            ; value to fill
                call    sub_B5DC        ; fill VRAM with B value
                ld      a, 0F8h
                ld      b, (iy+4Ch)
                inc     b
                ld      (iy+4Ch), b
                res     2, (iy+4Ch)
                call    sub_8CB4
                call    sub_B8C4
                push    bc
                push    ix
                push    hl
                pop     ix
                ld      de, 100h
                call    sub_8EA0
                pop     ix
                pop     bc
                ld      b, c
                ld      de, 2000h       ; VRAM address set
                call    sub_B5D9
                ld      de, 438h        ; VRAM address
                sub     a

loc_8C44:   
                push    af
                call    sub_8C4F
                pop     af
                inc     a
                cp      0Ah
                jr      nz, loc_8C44
                ret









sub_B215:				
					
		rrca
		jp	c, sub_9D43
		rrca
		jr	nc, loc_B222
		call	sub_9D43
		jp	sub_9D58

loc_B222:				
		rrca
		jp	c, sub_9D58
		rrca
		jr	nc, loc_B22F
		call	sub_9D68
		jp	sub_9D58

loc_B22F:				
		rrca
		jp	c, sub_9D68
		rrca
		jr	nc, loc_B23C
		call	sub_9D68
		jp	sub_9D7C

loc_B23C:				
		rrca
		jp	c, sub_9D7C
		call	sub_9D43
		jp	sub_9D7C

sub_B246:       
                ld      a, e
                add     a, 3
                sub     c
                and     7Fh
                cp      7
                ret     nc
                ld      a, d
                add     a, 3
                sub     b
                and     7Fh
                cp      7
                ret






sub_864B:			
		bit	6, (iy-1)
		ret	nz
		bit	5, (iy+4)
		ret	nz
		ld	(iy+56h), 0
		call	sub_8665
loc_865C:			
		call	sub_B40B
		bit	5, (iy+4)
		jr	nz, loc_865C

sub_8665:				
		call	sub_B40B
		bit	5, (iy+4)
		jr	z, sub_8665
		ld	(iy+56h), 1
		ret






sub_A083:				
		inc	(iy+12h)
		sub	a
		bit	3, (iy-1)
		jr	z, loc_A08F
		ld	a, 0Fh

loc_A08F:				
		call	sub_B4A6
		ld	hl, (loc_84D3)
		ld	de, 220h
		add	hl, de
		ld	b, 66h 

loc_A09B:		
		rlc	(hl)
		rlc	(hl)
		rlc	(hl)
		inc	hl
		djnz	loc_A09B
		sub	a
		ld	(loc_84D5), a
		call	sub_B468
		ld	de, 1800h
		call	sub_B43F
		ld	hl, (loc_84D3)
		ld	bc, 98h	
		halt
		ld	a, 1
		ld	(loc_84D5), a

loc_A0BD:		
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		inc	hl
		inc	hl
		jp	nz, loc_A0BD
		ld	de, 1000h
		call	sub_B43F
		ld	hl, (loc_84D3)
		ld	de, 220h
		add	hl, de
		ex	de, hl
		ld	a, 3
		ld	b, 0

loc_A114:		
		ex	af, af'

loc_A115:		
		ld	a, (de)
		and	7
		or	0C0h 
		ld	h, a
		ld	a, (de)
		and	0F8h 
		ld	l, a
		inc	de
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		jp	nz, loc_A115
		inc	de
		inc	de
		ex	af, af'
		dec	a
		jp	nz, loc_A114
		ld	de, 1B00h
		call	sub_B43F
		ld	hl, 0D330h
		ld	b, 49h ; 'I'
		outi

loc_A147:				
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		outi
		jp	nz, loc_A147
		ld	b, 8

loc_A170:				
		outi
		jp	nz, loc_A170
		ld	de, 1900h
		call	sub_B43F
		ld	hl, (loc_84D3)
		ld	de, 110h
		add	hl, de
		ld	bc, 98h	; 

loc_A185:			
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		inc	hl
		inc	hl
		jp	nz, loc_A185
		ld	de, 3000h
		call	sub_B43F
		ld	hl, (loc_84D3)
		ld	de, 220h
		add	hl, de
		ex	de, hl
		ld	a, 3
		ld	b, 0
loc_A21A:			
		ex	af, af'
loc_A21B:				
		ld	a, (de)
		and	7
		or	20h 
		ld	h, a
		ld	a, (de)
		and	0F8h 
		ld	l, a
		inc	de
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		bit	0, a
		outi
		jp	nz, loc_A21B
		inc	de
		inc	de
		ex	af, af'
		dec	a
		jp	nz, loc_A21A
		ld	a, (byte_F3E0)
		ld	b, a
		ld	a, 1
		call	sub_B4A9

sub_A257:		
		bit	2, (iy-2)
		jp	z, sub_B483
		res	2, (iy-2)
		ld	b, 82h 
		bit	5, (iy-2)
		jr	nz, loc_A271
		ld	a, 10h
		call	sub_8787
		ld	b, 32h ; '2'

loc_A271:				
		push	bc
		call	sub_979C	; save controllers status
		halt
		halt
		pop	bc
		djnz	loc_A271
		jp	sub_B483		








sub_85ED:
                ld      ix, loc_8420
                ld      de, 3800h       ; VRAM
                call    sub_85FE
                ld      ix, loc_8440
                ld      de, 3820h       ; VRAM


sub_85FE:				
		bit	7, (ix+0Bh)
		ret	nz
		
		ld	a, (ix+13h)
		srl	a
		add	a, 10h
		ld	h, a
		call	sub_B43F
		ld	l, 0
		ld	d, l
		bit	6, (ix+0Bh)
		jr	z, loc_8622
		ld	a, (ix+16h)
		cp	7
		jr	nc, loc_8622
		ld	d, 3
		jr	loc_8630

loc_8622:				
		bit	6, (ix+0Eh)
		jr	z, loc_8630
		inc	d
		bit	7, (ix+0Eh)
		jr	z, loc_8630
		inc	d

loc_8630:				
		ld	a, (ix+0Dh)
		bit	0, (ix+0Eh)
		jr	z, loc_863B
		ld	a, 4

loc_863B:			
		rrca
		rrca
		rrca
		and	0E0h 
		ld	e, a
		add	hl, de
		ld	bc, 2098h			;couter + port

loc_8645:				
		outi
		jp	nz, loc_8645
		ret







sub_A32E:				
		ld	ix, loc_8420
		ld	hl, loc_D37C
		ld	b, 0
		call	sub_A343
		ld	ix, loc_8440
		ld	hl, loc_D378
		ld	b, 4

sub_A343:				
		bit	7, (ix+0Bh)
		jp	nz, loc_A3D2
		bit	6, (ix+0Bh)
		jr	nz, loc_A38C
		bit	0, (ix+0Eh)
		jr	nz, loc_A38C
		bit	0, (iy+12h)
		jr	z, loc_A370
		ld	a, (ix+0Ah)
		or	a
		jr	z, loc_A370
		dec	a
		ld	(ix+0Ah), a
		cp	32h ; '2'
		jr	nc, loc_A3D2
		bit	1, (iy+12h)
		jr	nz, loc_A3D2

loc_A370:				
		bit	6, (ix+14h)
		jr	nz, loc_A38C
		bit	4, (ix+0Eh)
		jr	nz, loc_A38C
		ld	a, (ix+7)
		and	0Fh
		jr	z, loc_A38C
		add	a, 4Ah 
		ld	e, a
		ld	d, 43h 
		ld	a, (de)
		ld	(ix+0Dh), a

loc_A38C:				
		res	4, (ix+0Eh)
		bit	2, (ix+0Eh)
		jr	nz, loc_A3D2
		ld	a, (ix+1)
		sub	(iy+0Dh)
		and	7Eh ; '~'
		add	a, a
		add	a, a
		ld	(hl), a
		ld	e, a
		inc	l
		ld	a, (ix+0)
		sub	(iy+0Ch)
		and	7Eh ; '~'
		add	a, a
		add	a, a
		ld	(hl), a
		ld	d, a
		inc	l
		ld	(hl), b
		bit	0, (ix+0Eh)
		ret	z
		inc	l
		ld	a, (ix+0Dh)
		cp	2
		jr	nc, loc_A3C0
		ld	(hl), 0

loc_A3C0:				
		add	a, 36h 
		add	a, a
		add	a, a
		ld	b, a
		ld	a, l
		sub	0Bh
		ld	l, a
		ld	(hl), e
		inc	l
		ld	(hl), d
		inc	l
		ld	(hl), b
		inc	l
		ld	(hl), 0Eh
		ret
		
loc_A3D2:		
		inc	l
		inc	l
		inc	l
		ld	(hl), c
		ret





sub_8DB8:				
		bit	6, (iy-1)
		jr	z, loc_8DD1
		bit	7, (iy-2)
		jr	z, loc_8DD1
		ld	a, (loc_8434)
		and	(iy-2Bh)
		rla
		jr	c, loc_8DD1
		set	6, (iy+3Ah)
loc_8DD1:				
		ld	a, (loc_84B9)
		or	a
		ret	z
		ex	af, af'
		call	sub_B590
		ld	ix, (loc_84B3+1)
		ex	af, af'
		bit	7, a
		jr	nz, loc_8E27
		and	3Fh ; '?'
		jr	nz, loc_8E00
		call	sub_875D
		ld	ix, loc_8420
		ld	de, 700h
		call	sub_8E40
		ld	ix, loc_8440
		ld	de, 0A00h
		call	sub_8E40
		jr	loc_8E32
loc_8E00:   
                exx
                ld      bc, loc_44B1
                ld      de, loc_446D
                rra
                jr      c, loc_8E2E
                ld      de, loc_4474
                rra
                jr      c, loc_8E2E
                ld      de, loc_4481
                rra
                jr      c, loc_8E2E
                ld      de,  loc_448D+1
                rra
                jr      c, loc_8E2E
                ld      de, loc_4499
                rra
                jr      c, loc_8E2E
                ld      de, loc_44A4
                jr      loc_8E2E

loc_8E27:                               
                exx
                ld      bc, loc_44C0
                ld      de, loc_44CF				
						
loc_8E2E:
		exx
		call	sub_8E81
loc_8E32:				
		set	2, (iy-2)
		ld	(iy+3Ah), 0
		call	sub_A257
		jp	sub_B546
sub_8E40:				
		bit	7, (ix+14h)
		ret	nz
		ld	a, (ix+0Ch)
		ld	c, a
		bit	6, (ix+0Bh)
		jr	nz, loc_8E50
		sub	a

loc_8E50:				
		push	de
		ld	d, a
		ld	e, 0
		call	sub_B841
		ld	a, d
		pop	de
		push	af
		call	sub_B8C1
		push	hl
		pop	ix
		push	de
		call	sub_8EA0
		ld	ix, loc_44DE
		pop	de
		inc	d
		pop	af
		ld	c, a
		rrca
		rrca
		rrca
		rrca

sub_8E70:				
		and	0Fh
		add	a, 30h ; '0'
		ld	(ix+1),	a
		ld	a, c
		and	0Fh
		add	a, 30h ; '0'
		ld	(ix+2),	a
		jr	sub_8EA0

sub_8E81:				
		call	sub_B8C1
		push	hl
		pop	ix
		ld	de, 700h
		call	sub_8EA0
		exx
		push	bc
		exx
		pop	ix
		ld	de, 900h
		call	sub_8EA0
		exx
		push	de
		exx
		pop	ix
		ld	de, 0B00h

sub_8EA0:				
		ex	de, hl
		ld	b, (ix+0)
		ld	a, 20h ; ' '
		sub	b
		srl	a
		add	a, a
		add	a, a
		add	a, a
		ld	l, a
		ex	de, hl

loc_8EAE:				
		inc	ix
		ld	a, (ix+0)
		push	bc
		exx
		call	sub_B6EB
		exx
		pop	bc
		djnz	loc_8EAE
		inc	ix
		ret









sub_972C:			
		ld	ix, loc_8420
		call	sub_9737
		ld	ix, loc_8440

sub_9737:		
		bit	7, (ix+14h)
		ret	nz
		ld	a, (ix+2)
		or	(ix+3)
		ret	nz
		dec	(ix+2)
		call	sub_9AB4
		inc	(ix+2)
		ld	(ix+0Eh), 80h 
		ld	a, (ix+0Bh)
		or	0C3h 
		ld	(ix+0Bh), a
		set	7, (ix+14h)
		ld	a, (ix+0)
		and	7Ch 
		ld	c, a
		ld	a, (ix+1)
		and	7Ch 
		ld	b, a
		call	sub_B13B
		call	sub_AD6C
		ld	c, 22h ; '"'
		ld	a, (ix+8)
		dec	a
		jp	m, loc_9795
		ld	c, 1Fh
		jr	z, loc_9795
		ld	c, 32h ; '2'
		ld	de, loc_5BE8
		ld	a, (loc_84C0)
		ld	b, a
		add	a, a
		add	a, b
		add	a, e
		ld	e, a
		ex	de, hl
		ld	(hl), e
		inc	l
		ld	(hl), d
		inc	l
		ld	a, (ix+8)
		ld	(hl), a
		ex	de, hl
		inc	(iy+41h)

loc_9795:				; CODE XREF: sub_9737+3Dj sub_9737+42j
		ld	(hl), c
		ld	a, 0Fh
		call	sub_8787
		ret






sub_A95D:			
		ld	a, e
		and	7
		ld	e, a
		add	a, 18h
		exx
		ld	l, a
		ld	h, 84h 
		ld	a, (hl)
		exx
		ld	d, a
		rrc	d
		call	c, sub_9D43
		rrc	d
		call	c, sub_9D68
		rrc	d
		call	c, sub_9D7C
		rrc	d
		call	c, sub_9D58
		ld	a, (hl)
		or	a
		ret

sub_A981:
		exx
		ex	af, af'
		ld	l, a
		ld	h, 0
		add	hl, de
		ld	a, (hl)
		exx
		or	e
		ret

sub_A98B:		
		bit	7, (iy-54h)
		jr	nz, loc_A9A8
		ld	a, (loc_8420)
		add	a, 3
		sub	c
		and	7Fh 
		cp	7
		jr	nc, loc_A9A8
		ld	a, (loc_8421)
		add	a, 3
		sub	b
		and	7Fh 
		cp	7
		ret	c

loc_A9A8:			
		bit	7, (iy-34h)
		ret	nz
		ld	a, (loc_8440)
		add	a, 3
		sub	c
		and	7Fh 
		cp	7
		ret	nc
		ld	a, (loc_8441)
		add	a, 3
		sub	b
		and	7Fh 
		cp	7
		ret





sub_AC46:				
		call	sub_AC36
		cp	80h 
		ret	c
		neg
		ccf
		ret




sub_AFFE:	
		ld	a, (iy+17h)
		or	a
		ret	z
		ld	b, a
		ld	a, (loc_848B)
		add	a, 20h ; ' '
		ld	e, a
		ld	a, (loc_848C)
		add	a, 14h
		ld	d, a
		ld	hl, loc_5C00
		ld	c, 5
loc_B015:		
		ld	a, (hl)
		inc	l
		sub	e
		call	sub_AC46
		cp	38h 
		jr	nc, loc_B02E
		ld	a, (hl)
		sub	d
		call	sub_AC46
		cp	32h 
		jr	nc, loc_B02E
		inc	l
		inc	l
loc_B02A:	
		inc	hl
loc_B02B:	
		djnz	loc_B015
		ret
loc_B02E:			
		inc	l
		inc	l
		bit	2, (hl)
		jr	z, loc_B02A
		push	de
		ld	de, (loc_8494)
		dec	de
		ld	a, (de)
		ld	(hl), a
		dec	e
		dec	l
		ld	a, (de)
		ld	(hl), a
		dec	e
		dec	l
		ld	a, (de)
		ld	(hl), a
		dec	e
		dec	l
		ld	a, (de)
		ld	(hl), a
		ld	(loc_8494), de
		pop	de
		dec	(iy+17h)
		dec	b
		ret	z
		dec	c
		jr	nz, loc_B02B
		ret











sub_9825:			
		bit	3, (iy-2)
		jr	nz, loc_9848
		ld	a, (loc_842B)
		and	(iy-34h)
		rla
		jr	nc, loc_984D
		bit	6, (iy-1)
		jr	nz, loc_9848
		ld	a, (loc_842C)
		cp	(iy-33h)
		jr	nc, loc_9845
		ld	a, (loc_844C)
loc_9845:
		ld	(byte_8403), a
loc_9848:	
		set	7, (iy-2)
nullsub_1:                              
        ret
loc_984D:			
		ld	ix, loc_8420
		call	sub_9858
		ld	ix, loc_8440

sub_9858:	
		bit	6, (ix+0Bh)
		ret	z
		bit	7, (ix+0Bh)
		ret	nz
		ld	c, (ix+0)
		ld	b, (ix+1)
		call	sub_AD6C
		ld	a, (hl)
		cp	36h ; '6'
		jr	c, loc_9878
		call	sub_98CB
		call	sub_98DD
		jr	loc_98B5
loc_9878:	
		ld	a, c
		and	3
		jr	z, loc_988D
		call	sub_9D58
		ld	a, (hl)
		cp	36h 
		jr	c, loc_988D
		call	sub_98D1
		call	sub_98DD
		jr	loc_98B5

loc_988D:			
		ld	a, b
		and	3
		jr	z, loc_98B5
		call	sub_9D68
		ld	a, (hl)
		cp	36h ; '6'
		jr	c, loc_98A2
		call	sub_98D1
		call	sub_98D7
		jr	loc_98B5
loc_98A2:			
		ld	a, c
		and	3
		jr	z, loc_98B5
		call	sub_9D7C
		ld	a, (hl)
		cp	36h ; '6'
		jr	c, loc_98B5
		call	sub_98CB
		call	sub_98D7
loc_98B5:			
		ld	(ix+0),	c
		ld	(ix+1),	b
		inc	(ix+0Dh)
		res	3, (ix+0Dh)
		dec	(ix+16h)
		ret	nz
		set	7, (ix+0Bh)
		ret

sub_98CB:
		ld	a, c
		and	3
		ret	z
		dec	c
		ret

sub_98D1:	
		ld	a, c
		and	3
		ret	z
		inc	c
		ret

sub_98D7:	
		ld	a, b
		and	3
		ret	z
		inc	b
		ret

sub_98DD:	
		ld	a, b
		and	3
		ret	z
		dec	b
		ret








sub_9AB4:	
		bit	7, (iy-4Bh)
		jr	nz, loc_9AC6
		ld	a, (loc_8433)
		ld	b, (iy-5Dh)
		ld	hl, loc_D37F
		call	sub_9AD4
loc_9AC6:	
		bit	7, (iy-2Bh)
		ret	nz
		ld	a, (loc_8453)
		ld	b, (iy-3Dh)
		ld	hl, loc_D37A+1
sub_9AD4:		
		ld	e, 8
		sub	8
		jr	c, loc_9AE8
		ld	e, 4
		sub	8
		jr	c, loc_9AE8
		ld	e, 0Ah
		sub	8
		jr	c, loc_9AE8
		ld	e, 2
loc_9AE8:		
		ld	a, b
		cp	2
		jr	nc, loc_9AF4
		bit	4, (iy+18h)
		jr	z, loc_9AF4
		inc	e
loc_9AF4:	
		ld	(hl), e
		ret







sub_9A47:	
		bit	6, (iy-1)
		ret	nz
		ld	a, (loc_84B8)
		bit	0, (iy-2)
		jr	z, loc_9A87
		bit	1, (iy-2)
		ret	nz
		cp	8Ch 
		ret	c
		ld	hl, sub_8000
loc_9A60:		
		ld	a, (hl)
		and	7Fh 
		jr	z, loc_9A73
		cp	11h
		jr	c, loc_9A71
		cp	33h 
		jr	c, loc_9A73
		cp	36h 
		jr	nc, loc_9A73
loc_9A71:				
		ld	(hl), 36h
loc_9A73:			
		inc	hl
		ld	a, h
		cp	84h 
		jr	nz, loc_9A60
		set	1, (iy-2)
		ld	(iy+39h), 0
		ld	a, 10h
		call	sub_8787
		ret
loc_9A87:				
		cp	17h
		ret	c
		set	0, (iy-2)
		ld	hl, sub_8000

loc_9A91:	
		ld	a, (hl)
		cp	11h
		jr	c, loc_9AA4
		cp	13h
		jr	c, loc_9AA2
		cp	1Fh
		jr	z, loc_9AA2
		cp	32h ; '2'
		jr	nz, loc_9AA4

loc_9AA2:				
		ld	(hl), 0

loc_9AA4:				
		inc	hl
		ld	a, h
		cp	84h 
		jr	nz, loc_9A91
		ld	(iy+39h), 0
		ld	a, 0Eh
		call	sub_8787
		ret





sub_B7E7:			
		exx
		add	a, a
		add	a, a
		add	a, a
		add	a, e
		sub	50h ; 'P'
		ld	e, a
		inc	d
		set	5, d
		call	sub_B43F
		res	5, d
		exx
		ld	a, b
		ld	b, 8

loc_B7FB:				
		out	(98h), a
		nop
		djnz	loc_B7FB
		ret







sub_B6D9:				
		and	0Fh
		add	a, 30h ; '0'
		bit	0, c
		jr	nz, sub_B6EB
		set	0, c
		cp	30h ; '0'
		jr	nz, sub_B6EB
		ld	a, 20h ; ' '
		res	0, c

sub_B6EB:		
		exx
		ld	bc, loc_77B0
		sub	20h

loc_B6F1:			
		add	a, a
		ld	l, a
		ld	h, 0
		add	hl, hl
		add	hl, hl
		add	hl, bc
		call	sub_B43F
		ld	bc, 898h	; counter and port

loc_B6FE:			
		outi
		jp	nz, loc_B6FE
		ld	a, e
		add	a, 8
		ld	e, a
		exx
		ret







loc_B801:			
		ld	c, 0
		bit	1, (iy+12h)
		jr	z, loc_B80D
		ld	a, l
		add	a, 20h ; ' '
		ld	l, a

loc_B80D:			
		ld	a, (hl)
		rrca
		rrca
		rrca
		rrca
		call	sub_B6D9
		ld	a, b
		dec	a
		jr	nz, loc_B81B
		set	0, c

loc_B81B:				
		ld	a, (hl)
		call	sub_B6D9
		inc	hl
		djnz	loc_B80D
		ret








loc_B709:	
		ld	a, (loc_8497)
		and	0C0h 
		cp	(iy+20h)
		jr	nz, loc_B73D
		add	a, 40h 
		ld	(loc_849F), a
		inc	(iy+39h)
		ld	d, 1
		bit	6, (iy-54h)
		jr	nz, loc_B72D
		ld	hl, loc_8423
		call	sub_B883
		set	0, (iy-54h)

loc_B72D:				
		bit	6, (iy-34h)
		jr	nz, loc_B73D
		ld	hl, loc_8443  
		call	sub_B883
		set	0, (iy-34h)
loc_B73D:				
		ld	ix, loc_8420
		exx
		ld	de, 1648h
		exx
		bit	1, (iy+12h)
		jr	z, loc_B755
		ld	ix, loc_8440
		exx
		ld	de, 16D0h
		exx
loc_B755:	
		bit	0,(iy+12h)
		jr	nz, loc_B76D
		bit	0, (ix+0Bh)
		jr	z, loc_B785
		res	0, (ix+0Bh)
		ld	hl, loc_8422
		ld	b, 2
		jp	loc_B801
loc_B76D:			
		bit	1, (ix+0Bh)
		jr	z, loc_B785
		res	1, (ix+0Bh)
		exx
		ld	a, e
		sub	40h 
		ld	e, a
		exx
		ld	hl, loc_8424
		ld	b, 3
		jp	loc_B801
loc_B785:				
		ld	c, (ix+0Bh)
		ld	a, c
		cpl
		and	0Ch
		jr	nz, loc_B792
		res	2, c
		res	3, c
loc_B792:				
		ld	a, c
		cpl
		and	30h ; '0'
		jr	nz, loc_B79C
		res	4, c
		res	5, c
loc_B79C:				
		ld	(ix+0Bh), c
		ld	b, 0A0h	
		ld	a, (ix+8)
		bit	2, (ix+0Bh)
		jr	z, loc_B7B7
		res	2, (ix+0Bh)
		ld	c, 21h 
loc_B7B0:			
		call	sub_B7E7
		ld	a, c
		jp	sub_B6EB
loc_B7B7:				
		bit	3, (ix+0Bh)
		jr	z, loc_B7C6
		res	3, (ix+0Bh)
		inc	a
loc_B7C2:		
		ld	c, 20h ; ' '
		jr	loc_B7B0
loc_B7C6:				
		ld	b, 70h 
		ld	a, 10h
		sub	(ix+9)
		bit	4, (ix+0Bh)
		jr	z, loc_B7DB
		res	4, (ix+0Bh)
		ld	c, 22h ; '"'
		jr	loc_B7B0
loc_B7DB:	
		bit	5, (ix+0Bh)
		ret	z
		res	5, (ix+0Bh)
		dec	a
		jr	loc_B7C2







sub_8F1E:				
		ld	a, (byte_8B40)
		or	a
		jr	nz, loc_8F27
		call	sub_8913

loc_8F27:				
		ld	a, (loc_842B)
		and	(iy-34h)
		and	40h ; '@'
		jr	nz, loc_8F43
		dec	(iy+38h)
		jr	nz, loc_8F43
		ld	(iy+38h), 0Ch
		ld	a, (loc_84B6)
		sub	1
		daa
		ld	(loc_84B6), a

loc_8F43:				
		exx
		ld	de, unk_50AF
		exx
		ld	hl, loc_D330
		ld	(hl), 1
		inc	l
		ld	(hl), 70h ; 'p'
		inc	l
		ld	a, (loc_84B6)
		ld	c, a
		rrca
		rrca
		rrca
		rrca
		and	0Fh
		add	a, 2Ch ; ','
		add	a, a
		add	a, a
		ld	(hl), a
		inc	l
		ld	(hl), 0Fh
		inc	l
		ld	(hl), 1
		inc	l
		ld	(hl), 80h ; ''
		inc	l
		ld	a, c
		and	0Fh
		add	a, 2Ch ; ','
		add	a, a
		add	a, a
		ld	(hl), a
		inc	l
		ld	(hl), 0Fh
		ld	a, c
		or	a
		ret	nz
		set	3, (iy-2)
		set	7, (iy-2)
		ret




sub_9327:				
		ld	de, (loc_84A9)
		ld	a, (loc_8491)
		and	7
		add	a, a
		add	a, a
		add	a, a
		add	a, 90h 
		ld	l, a
		ld	h, 5Bh 
		ld	b, 2

loc_933A:				
		ld	a, (iy+29h)
		cp	10h
		jr	z, loc_9366
		ld	a, (hl)
		inc	a
		jr	nz, loc_934A
		inc	l
		inc	l
		inc	l
		jr	loc_9363

loc_934A:				
		inc	(iy+29h)
		inc	l
		ld	a, (hl)
		inc	a
		ld	(de), a
		inc	e
		inc	l
		ld	a, (hl)
		inc	a
		ld	(de), a
		inc	e
		inc	l
		ld	a, (hl)
		and	7
		or	90h 
		ld	(de), a
		inc	e
		ld	a, 80h 
		ld	(de), a
		inc	e

loc_9363:				
		inc	l
		djnz	loc_933A

loc_9366:				
		ld	(loc_84A9), de
		ret








sub_9403:		
		ld	e, 0Ah
		ld	a, (ix+3)
		rlca
		rlca
		rlca
		rlca
		and	3
		add	a, 21h ; '!'
		ret



sub_AC36:
		cp	80h
		jr	nc, loc_AC40
		cp	40h 
		ret	c
		xor	80h
		ret
loc_AC40:	
		cp	0C0h 
		ret	nc
		xor	80h 
		ret



sub_936B:
		bit	6, (iy-54h)
		jr	nz, loc_9397
		ld	a, (loc_8420)
		add	a, 2
		sub	c
		and	7Fh 
		cp	5
		jr	nc, loc_9397
		ld	a, (loc_8421)
		add	a, 2
		sub	b
		and	7Fh 
		cp	5
		jr	nc, loc_9397
		call	sub_93F0
		push	ix
		ld	ix, loc_8420
		ld	hl, loc_8423
		jr	loc_93BE
loc_9397:
		bit	6, (iy-34h)
		ret	nz
		ld	a, (loc_8440)
		add	a, 2
		sub	c
		and	7Fh 
		cp	5
		ret	nc
		ld	a, (loc_8441)
		add	a, 2
		sub	b
		and	7Fh 
		cp	5
		ret	nc
		call	sub_93F0
		push	ix
		ld	ix, loc_8440
		ld	hl, loc_8443

loc_93BE:				
		jr	nz, loc_93D8
		bit	4, (iy-1)
		jr	z, loc_93D0
		set	6, (ix+14h)
		ld	(ix+1Dh), 1Eh
		jr	loc_93D8
loc_93D0:	
		bit	5, (iy-1)
		jr	z, loc_93D8
		ld	d, 5
loc_93D8:
		ld	a, d
		or	a
		jr	z, loc_93E7
		set	0, (ix+0Bh)
		call	sub_B883
		ld	(iy+39h), 0

loc_93E7:
		pop	ix
		ld	a, 8
		call	sub_8787
		scf
		ret
sub_93F0:
		ld	d, 0
		bit	7, (ix+3)
		ret	z






sub_944A:				
		push	af
		ld	a, 8
		bit	7, (ix+3)
		ld	de, loc_43A2
		call	z, sub_9479
		ld	e, a
		rra
		ld	a, 0
		jr	nc, loc_9465
		bit	0, (iy+12h)
		jr	z, loc_9465
		ld	a, 8

loc_9465:				
		add	a, e
		and	18h
		ld	e, a
		ld	a, (hl)
		and	18h
		sub	e
		jr	nc, loc_9474
		call	sub_A554
		jr	loc_9477
loc_9474:				
		ld	a, (hl)
		sub	e
		ld	(hl), a
loc_9477:				
		pop	af
		ret

sub_9479:				
		ld	a, (ix+2)
		and	0F8h ; 'ø'
		cp	(iy-#4c)
		jr	nz, loc_948E
		ld	a, (loc_8435)
		and	3
		bit	3, (iy-#4b)
		jr	loc_9497

loc_948E:				
		ld	a, (loc_8455)
		and	3
		bit	3, (iy+~2Ah)

loc_9497:				
		jr	z, loc_949B
		add	a, 2

loc_949B:		
		add	a, a
		add	a, e
		ld	e, a
		ld	a, (de)
		ret
		
		





sub_94A0:				
				
		ld	a, (ix-0Ah)
		add	a, e
		daa
		ld	(ix-0Ah), a
		ld	a, (ix-0Bh)
		adc	a, 0
		daa
		ld	(ix-0Bh), a
		ld	a, (ix-0Ch)
		adc	a, 0
		daa
		ld	(ix-0Ch), a
		call	c, sub_B85F
		set	1, (ix-5)
		ret





sub_9298:	
		push	bc
		bit	0, (ix+2)
		jr	z, loc_92B3
		ld	a, (ix+2)
		and	7
		dec	a
		cp	3
		jr	nc, loc_92AB
		inc	c
		inc	c
loc_92AB:				
		sub	2
		cp	3
		jr	nc, loc_92B3
		inc	b
		inc	b
loc_92B3:				
		call	sub_AD6C
		ld	a, (hl)
		and	7Fh 
		jr	nz, loc_92BD
		pop	bc
		ret
loc_92BD:			
		pop	de
		cp	14h
		jr	z, loc_930C
		cp	16h
		jr	z, loc_9310
		cp	18h
		ret	c
		ret	z
		cp	1Fh
		jr	c, loc_9310
		ret	z
		cp	2Fh ; '/'
		ret	z
		cp	30h ; '0'
		ret	z
		cp	32h ; '2'
		ret	z
		cp	36h ; '6'
		ret	nc
		cp	20h ; ' '
		ret	c
		cp	2Fh ; '/'
		jr	nc, loc_92FD
		ld	e, 0Ah
		call	sub_94A0
		ld	de, loc_43A3
		call	sub_9479
		srl	a
		jr	nc, loc_92F8
		bit	0, (iy+12h)
		jr	nz, loc_92F8
		inc	a

loc_92F8:				
		call	sub_A5D3
		scf
		ret

loc_92FD:			
		cp	31h ; '1'
		jr	z, loc_930C
		cp	33h ; '3'
		ret	c
		cp	36h ; '6'
		ret	nc
		inc	(hl)
		ld	a, (hl)
		cp	36h ; '6'
		ret	c

loc_930C:			
		ld	(hl), 0
		ccf
		ret
		
loc_9310:				
		set	0, (iy-1)
		ld	(iy+24h), 0
		ld	(iy+25h), 1
		ld	(iy+26h), 1
		ld	a, 5
		call	sub_8787
		jr	loc_930C
		
		
		
		
		
		
sub_9411:	
		ld	a, (ix+3)
		dec	a
		ld	e, a
		and	0Fh
		cp	0Fh
		jr	nz, loc_9427
		res	6, (ix+3)
		ld	(ix+2),	20h ; ' '
		inc	b
		scf
		ret
loc_9427:			
		bit	0, e
		jr	z, loc_9441
		cp	5
		ld	a, e
		jr	c, loc_9439
		cp	0E0h ; 'à'
		jr	nc, loc_9440
		dec	b
		add	a, 10h
		jr	loc_9440

loc_9439:			
		cp	0CFh ; 'Ï'
		jr	c, loc_9440
		inc	b
		sub	10h

loc_9440:			
		ld	e, a

loc_9441:				
		ld	(ix+3),	e
		and	0Fh
		cp	3
		ccf
		ret		
		
		
		
sub_B841:				
		ld	a, (ix+6)
		add	a, e
		daa
		ld	(ix+6),	a
		ld	a, (ix+5)
		adc	a, d
		daa
		ld	(ix+5),	a
		ld	a, (ix+4)
		adc	a, 0
		daa
		ld	(ix+4),	a
		set	1, (ix+0Bh)
		ret	nc
sub_B85F:				
		ld	a, ixl
		and	20h 
		jr	z, loc_B869
		inc	(iy+49h)
		ret
loc_B869:
		inc	(iy+4Ah)
		ret		
		
		
		
		
sub_9017:				
		call	sub_94C2	; Counter
		bit	3, (iy-1)
		jr	z, loc_9051
		bit	0, (iy-1)
		jr	nz, loc_9051
		ld	ix, (loc_84A6)
		ld	b, 0Ah
		ld	de, 0
		ld	c, (iy+23h)

loc_9032:				
		ld	a, e
		add	a, c
		daa
		ld	e, a
		ld	a, d
		adc	a, 0
		daa
		ld	d, a
		djnz	loc_9032
		call	sub_B841
		ld	a, (iy+33h)
		or	a
		jr	z, loc_9051
		ld	b, a
		ld	e, 0
		ld	d, (iy+34h)

loc_904C:				
		call	sub_B841
		djnz	loc_904C

loc_9051:		
		res	0, (iy-1)
		call	sub_9093
		call	sub_9327
		ld	a, (loc_84A8)
		or	a
		ret	z
		ld	b, a
		ld	ix, loc_5B20

loc_9065:				
		push	bc
		call	loc_90AD
		jr	c, loc_908A
		ld	hl, (loc_84A9)
		dec	l
		ld	a, (hl)
		ld	(ix+3),	a
		dec	l
		ld	a, (hl)
		ld	(ix+2),	a
		dec	l
		ld	a, (hl)
		ld	(ix+1),	a
		dec	l
		ld	a, (hl)
		ld	(ix+0),	a
		ld	(loc_84A9), hl
		dec	(iy+29h)
		jr	loc_908F
loc_908A:				
		ld	de, 4
		add	ix, de
loc_908F:			
		pop	bc
		djnz	loc_9065
		ret		
		
		
		

sub_AE48:			
		bit	3, (ix+2)
		jr	nz, loc_AE55
		bit	4, (ix+2)
		jr	z, loc_AE56
		inc	hl
loc_AE55:				
		inc	hl
loc_AE56:				
		bit	0, d
		ld	d, (hl)
		jp	sub_B871



sub_AD9F:				
		bit	7, (iy-54h)
		jr	nz, loc_ADC4
		ld	a, (loc_8420)
		add	a, 3
		sub	c
		and	7Fh ; ''
		cp	7
		jr	nc, loc_ADC4
		ld	a, (loc_8421)
		add	a, 3
		sub	b
		and	7Fh ; ''
		cp	7
		jr	nc, loc_ADC4
		ld	hl, 8437h
		ld	d, 1
		jr	loc_ADE4

loc_ADC4:			
		bit	7, (iy-34h)
		ret	nz
		ld	a, (loc_8440)
		add	a, 3
		sub	c
		and	7Fh ; ''
		cp	7
		ret	nc
		ld	a, (loc_8441)
		add	a, 3
		sub	b
		and	7Fh ; ''
		cp	7
		ret	nc
		ld	hl, loc_8457
		ld	d, 0

loc_ADE4:				
		ld	(iy+39h), 0
		ld	c, (ix+0)
		ld	b, (ix+1)
		res	3, (ix+3)
		ld	a, e
		and	0E0h ; 'à'
		jr	nz, loc_AE05
		call	sub_AE48 
		sub	a
		call	sub_8787
loc_ADFE:				
		call	sub_AD7D
		exx
		pop	af
		pop	af
		ret
loc_AE05:				
		res	5, (ix+3)
		cp	0A0h ; ' '
		jr	z, loc_AE25
		ld	a, (ix+3)
		and	3
		jr	nz, loc_AE23
		set	1, (ix+3)
		ld	a, 0Ah
		call	sub_8787
		inc	hl
		inc	hl
		inc	hl
		call	sub_AE48
loc_AE23:				
		scf
		ret
loc_AE25:				
		ld	a, ixl
		rra
		ld	hl, loc_5B60
		add	a, l
		ld	l, a
		bit	0, d
		jr	z, loc_AE32
		inc	l

loc_AE32:				
		ld	a, (hl)
		add	a, 4
		ld	(hl), a
		cp	0C8h ; 'È'
		jr	nc, loc_ADFE
		bit	0, d
		ld	d, 4
		call	sub_B871
		ld	a, 2
		call	sub_8787
		scf
		ret








sub_ACF7:				
		ld	a, e
		and	7
		add	a, 18h
		ld	l, a
		ld	h, 84h ; ''
		ld	a, (hl)
		rra
		jr	nc, loc_AD07
		dec	b
		dec	b
		res	7, b
loc_AD07:				
		rra
		jr	nc, loc_AD0E
		inc	b
		inc	b
		res	7, b
loc_AD0E:				
		rra
		jr	nc, loc_AD15
		dec	c
		dec	c
		res	7, c
loc_AD15:				
		rra
		jr	nc, loc_AD1C
		inc	c
		inc	c
		res	7, c
loc_AD1C:				
		ld	a, b
		and	7Ch ; '|'
		add	a, a
		ld	l, a
		ld	h, 0E0h	; 'à'
		add	hl, hl
		add	hl, hl
		ld	a, c
		and	7Ch ; '|'
		rra
		rra
		add	a, l
		ld	l, a
		ld	a, (hl)
		or	a
		ret	nz
		ld	a, c
		and	3
		jr	z, loc_AD42
		inc	l
		ld	a, l
		and	1Fh
		jp	nz, loc_AD3F
		ld	a, l
		sub	20h ; ' '
		ld	l, a
loc_AD3F:				
		ld	a, (hl)
		or	a
		ret	nz
loc_AD42:				
		ld	a, b
		and	3
		ret	z
		ld	a, l
		add	a, 20h ; ' '
		ld	l, a
		jp	nc, loc_AD56
		inc	h
		ld	a, h
		sub	4
		cp	80h ; ''
		jr	nz, loc_AD56
		ld	h, a
loc_AD56:				
		ld	a, (hl)
		or	a
		ret	nz
		ld	a, c
		and	3
		ret	z
		dec	l
		ld	a, l
		cpl
		and	1Fh
		jp	nz, loc_AD69
		ld	a, l
		add	a, 20h ; ' '
		ld	l, a
loc_AD69:				
		ld	a, (hl)
		or	a
		ret		
		
		
		
		
sub_AD7D:				
					
		ld	hl, (loc_8494)
		dec	hl
		ld	a, (hl)
		ld	(ix+3),	a
		dec	l
		ld	a, (hl)
		ld	(ix+2),	a
		dec	l
		ld	a, (hl)
		ld	(ix+1),	a
		dec	l
		ld	a, (hl)
		ld	(ix+0),	a
		ld	(loc_8494), hl
		dec	(iy+17h)
		set	7, (iy-1)
		ret		
		
		
sub_AE5C:				
		ld	a, e
		cp	0A0h ; ' '
		jr.	c, loc_AE71
		ld	a, (loc_84B2)
		add	a, 1
		daa
		ld	(loc_84B2), a

loc_AE6A:				
		call	sub_AD7D
		pop	af
		exx
		pop	af
		ret		
		
		
		
		
		
;called from #8739 due to self modifying stuff
loc_AAFE:                               
                exx                    
                ld      a, (ix+2)
loc_AB02:                             
                ld      e, a
                and     7
                ex      af, af'
                bit     3, (iy-1)
                call    nz, sub_AE5C
                ld      a, ixl
                rra
                rra
                xor     (iy+12h)
                rra
                jr      c, loc_AB24
                ld      a, e
                cp      0A0h ; 'á'
                jp      c, loc_ABC1
                bit     1, (iy+12h)
                jp      z, loc_ABC1

loc_AB24:                             
                ld      a, r
                rra
                jr      c, loc_AB62
                call    loc_AC50
                ld      a, e
                and     0E0h ; 'Ó'
                cp      60h ; '`'
                jp      nz, loc_AB3F
                ld      a, (loc_AC91+1)
                cp      0Ch
                jr      nc, loc_AB3F
                ld      a, d
                xor     4
                ld      d, a
loc_AB3F:                                                                       
                ld      a, e
                and     0F8h ; '°'
                ld      e, a
                ld      a, d
                ex      af, af'
                bit     5, (ix+3)
                jr      z, loc_AB5F
                ld      a, r
                and     3
                jr      z, loc_AB5F
                ld      a, d
                add     a, 60h ; '`'
                ld      l, a
                ld      h, 84h ; 'ä'
                bit     4, (ix+3)
                jr      z, loc_AB5E
                inc     l
loc_AB5E:                              
                ld      d, (hl)
loc_AB5F:                               
                ld      a, e
                or      d
                ld      e, a
loc_AB62:                               
                call    sub_ACF7
                jr.     nz, loc_AB8C
                call    sub_AD9F
                jr.      c, loc_ABC1
                ld      a, (ix+1)
                ld      (loc_AB88+3), a
                ld      (ix+1), 0
                call    loc_A87E
                jr.      c, loc_AB88
                ld      (ix+0), c
                ld      (ix+1), b
                res     5, (ix+3)
                jp      loc_ABA7

		
		
		
		
		


loc_ACC6:			
		ld	c, (iy-55h)
		ld	b, (iy-35h)
		bit	7, (iy-2Bh)
		jr.	z, loc_ACD9
		ld	a, c
		or	a
		ld	a, 24h ; '$'
		ret	z
		sub	a
		ret




sub_AA93:				
		ld	hl, loc_5B90
		ld	de, loc_5B91
		ld	bc, 3Fh	; '?'
		ld	(hl), 0FFh
		ldir
		call	loc_ACC6
		ld	(loc_AC50+1), a
		ld	a, (iy+17h)
		or	a
		ret	z
		ld	b, a
		ld	ix, loc_5C00
		ld	hl, loc_AAFE
		ld	(loc_873A), hl		;******************************** modifying code!!!!!
		ld	a, 0CDh	; 'Í'
		ld	(loc_8739), a		;******************************** modifying code!!!!!
		res	2, (iy-1)
		bit	1, (iy-1)
		jr	z, loc_AAD1
		res	1, (iy-1)
		set	2, (iy-1)
		ld	(iy+1Ah), 7
loc_AAD1:				
		res	7, (iy-1)
loc_AAD5:				
		push	bc
		ld	c, (ix+0)
		ld	b, (ix+1)
		push	bc
		exx
		pop	bc
		push	ix
		call	sub_8714		
		pop	ix
		pop	bc
		bit	7, (iy-1)
		jr	nz, loc_AAF2
		ld	de, 4
		add	ix, de
loc_AAF2:				
		djnz	loc_AAD1
		sub	a
		ld	(loc_8739), a
		ld	l, a
		ld	h, a
		ld	(loc_873A), hl
		ret





sub_B059:                              
                bit     1, (iy-51h)
                jr      nz, loc_B064
                bit     1, (iy-31h)
                ret     z

loc_B064:                               
                bit     3, (iy+2Dh)
                ret     nz
                ex      af, af'
                push    af
                push    bc
                push    de
                push    hl
                ld      d, h
                ld      e, l
                call    sub_9D90
                ex      de, hl
                push    bc
                call    sub_B1B6
                pop     bc
                ld      hl, (loc_84AD)


sub_B07C:                            
                ld      (hl), c
                inc     hl
                ld      (hl), b
                inc     hl
                ex      af, af'
                ld      (hl), a
                or      a
                jr      z, loc_B08D
                inc     hl
                inc     hl
                ld      (loc_84AD), hl
                inc     (iy+2Dh)

loc_B08D:                         
                pop     hl
                pop     de
                pop     bc
                pop     af
                ex      af, af'
                ld      a, 30h ; '0'
                ret






sub_99BB:			
		ld	a, (hl)
		sub	11h
		ret	z
		dec	a
		ret



sub_995D:			
		ld	(hl), 0
		and	3
		ld	c, a
		jr	nz, loc_9979
		push	hl
		ld	c, 3
		call	sub_9D7C
		call	sub_99BB
		jr	z, loc_99B8
		pop	hl
		ld	c, 0
		call	sub_9D43
		call	sub_99BB
		ret

loc_9979:				
		dec	a
		jr	nz, loc_998F
		push	hl
		dec	c
		call	sub_9D43
		call	sub_99BB
		jr	z, loc_99B8
		pop	hl
		inc	c
		call	sub_9D58
		call	sub_99BB
		ret

loc_998F:				
		dec	a
		jr	nz, loc_99A5
		push	hl
		dec	c
		call	sub_9D58
		call	sub_99BB
		jr	z, loc_99B8
		pop	hl
		inc	c
		call	sub_9D68
		call	sub_99BB
		ret

loc_99A5:				
		push	hl
		dec	c
		call	sub_9D68
		call	sub_99BB
		jr	z, loc_99B8
		pop	hl
		inc	c
		call	sub_9D7C
		call	sub_99BB
		ret
		
loc_99B8:				
		pop	af
		sub	a
		ret






sub_98E3:				
		call	loc_98E6

loc_98E6:
		bit	3, (iy+1Fh)
		jr	z, loc_991C
		res	3, (iy+1Fh)
		ld	a, (loc_849E)

loc_98F3:				
		ld	hl, (loc_849A)
		call	sub_995D   
		jr	z, loc_990C
		bit	2, (iy+1Fh)
		jr	z, loc_991C
		res	2, (iy+1Fh)
		ld	a, (loc_849E)
		xor	2
		jr	loc_98F3

loc_990C:				
		ld	(loc_849A), hl
		ld	(hl), 0
		ld	a, (loc_849E)
		and	0F0h ; 'ð'
		or	c
		or	8
		ld	(loc_849E), a

loc_991C:				
		bit	7, (iy+1Fh)
		ret	z
		res	7, (iy+1Fh)
		ld	a, (loc_849E)

loc_9928:			
		rrca
		rrca
		rrca
		rrca
		ld	hl, (loc_849C)
		call	sub_995D
		jr	z, loc_9944
		bit	6, (iy+1Fh)
		ret	z
		res	6, (iy+1Fh)
		ld	a, (loc_849E)
		xor	20h ; ' '
		jr	loc_9928

loc_9944:			
		ld	(loc_849C), hl
		ld	(hl), 0
		rrc	c
		rrc	c
		rrc	c
		rrc	c
		ld	a, (loc_849E)
		and	0Fh
		or	c
		or	80h 
		ld	(loc_849E), a
		ret







loc_A3D7:				
		inc	(ix+0Dh)
		jr	z, loc_A3EB
		ld	a, (ix+0Dh)
		cp	6
		ret	nz
		ld	(ix+0Dh), 4
		res	0, (ix+0Eh)
		ret

loc_A3EB:				
		ld	a, 3
		jp	sub_8787


loc_A3F0:				; CODE XREF: sub_A27D+25p sub_A27D+2Fp ...
		ld	a, (hl)
		or	a
		jr	z, loc_A407
		bit	2, (ix+0Bh)
		jr	nz, loc_A407
		dec	(hl)
		call	sub_A730
		jr	nc, loc_A407
		set	2, (ix+0Bh)
		inc	(ix+8)

loc_A407:				
		bit	6, (ix+0Bh)
		ret	nz
		bit	0, (ix+0Eh)
		jr	nz, loc_A3D7
		bit	1, (ix+0Eh)
		jp	nz, loc_B095
		bit	6, (ix+14h)
		jr	z, loc_A427
		dec	(ix+1Dh)
		ret	nz
		res	6, (ix+14h)

loc_A427:				; CODE XREF: RAM:A41Dj
		ld	(ix+1Dh), 0
		bit	5, (ix+7)
		jr.	z, loc_A491
		ld	a, (loc_84A0+1)
		or	a
		jr.	nz, loc_A491
		bit	3, (iy-1)
		jr.	nz, loc_A491
		ld	a, (ix+9)
		or	a
		jr	nz, loc_A44A
		ld	a, 0Dh
		call	sub_8787
		jr.	loc_A491
; ---------------------------------------------------------------------------

loc_A44A:				; CODE XREF: RAM:A441j
		bit	5, (ix+0Bh)
		jr.	nz, loc_A491








sub_A27D:				
		call	sub_979C	; save controllers status
		res	3, (iy-1)
		bit	0, (iy-1)
		jr	z, loc_A28E
		set	3, (iy-1)

loc_A28E:				
		bit	3, (iy-51h)
		jr	nz, loc_A2B1
		bit	3, (iy-31h)
		call	nz, sub_AA05                
		ld	ix, loc_8420
		ld	hl, loc_84C1
		call	loc_A3F0					 ;SOME WORK TO DO HERE!!!!
		ld	ix, loc_8440
		ld	hl, loc_84C2
		call	loc_A3F0					 ;SOME WORK TO DO HERE!!!!
		jr	loc_A2CF
; ---------------------------------------------------------------------------

loc_A2B1:				; CODE XREF: sub_A27D+15j
		call	sub_A9F4
		ld	ix, 8440h
		ld	hl, 84C2h
		call	loc_A3F0
		bit	3, (iy-31h)
		call	sub_AA05
		ld	ix, 8420h
		ld	hl, 84C1h
		call	loc_A3F0

loc_A2CF:				
		ld	hl, 5BD0h				 ; ?????? never read loc_#84ad !!!!!!!!!!!!!!!!!!  WARNING!!!!!!!! *************************************************************
		ld	(loc_84AD), hl
		ld	(iy+2Dh), 0

sub_A2D9:				
		ld	hl, (loc_8420)
		bit	7, (iy-54h)
		jr	z, loc_A2EA
		ld	hl, (loc_8440)
		bit	7, (iy-34h)
		ret	nz

loc_A2EA:				
		inc	h
		inc	h
		inc	l
		inc	l
		ld	c, h
		ld	a, l
		bit	7, (iy-34h)
		jr	nz, loc_A303
		ld	de, (loc_8440)
		inc	e
		inc	e
		inc	d
		inc	d
		add	hl, de
		srl	h
		srl	l

loc_A303:				
		res	0, l
		res	0, h
		sub	l
		jr	nc, loc_A30C 
		neg						;-----------------------skips this neg  ... .first tests

loc_A30C:				
		and	7Fh ; ''
		cp	21h ; '!'
		jr	c, loc_A316
		ld	a, l
		xor	40h ; '@'
		ld	l, a

loc_A316:				
		res	7, l
		ld	a, c
		sub	h
		jr	nc, loc_A31E
		neg

loc_A31E:				
		and	7Fh 
		cp	21h 
		jr	c, loc_A328
		ld	a, h
		xor	40h 
		ld	h, a

loc_A328:				
		res	7, h
		ld	(loc_848D), hl
		ret




;************** MAIN LOOP !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

sub_8504:				
		call	sub_98E3				;se mira las variables del juego y hace calculos que aun no se de que van
		call	sub_A27D				;mira controles y quizas algo mas
		call	loc_B4F8				;npi
		call	loc_8673
		call	sub_A2D9
		call	sub_AA93
		call	sub_9017
		bit	6, (iy-1)
		call	nz, sub_8F1E
		call	loc_B709			;video access
		call	sub_9A47			
		call	sub_9AB4
		call	sub_9825
		call	sub_AFFE
		call	loc_A8C1			
		call	sub_972C	
		call	sub_8DB8
		call	sub_A32E
		ld	a, (loc_84A0+1)
		or	a
		jr	z, loc_8545
		dec	a
		ld	(loc_84A0+1), a

loc_8545:				
		call	sub_8555		;VRAM access
		call	sub_A083		;VRAM access ... a lot!
		call	sub_864B		;@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
		bit	7, (iy-2)
		jr	z, sub_8504
		ret

;********************************************************






sub_B585:				
		ld	a, 8
sub_B587:				
		outi
		jp	nz, sub_B587
		dec	a
		jr	nz, sub_B587
		ret


sub_B546:				
					
		call	sub_B5E9				;disable screen
		ld	de, 0
		call	sub_B444				;set vdp pointer to #0000
		
		ld		a,4						;it was 3!
		out		[#ff],a					; #1000 - #4000 in ram page 4
		;ld	hl,  loc_2800				;orginal code
		ld		hl,#c000+#1800		
		ld	bc, 98h	; ''
		call	sub_B585

		;ld	hl,  loc_2800				;orginal code
		ld		hl,#c000+#1800				
		ld	bc, 98h	; ''
		call	sub_B585
		ld	de, 2000h
		call	sub_B444				;set vdp pointer
																	;***********************************************************************************************************
																	;***********************************************************************************************************
																	;***********************************************************************************************************
		;ld	hl, 2000h												;;;;;;;;;;;;;;; VOY POR AQUI!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
		;ld		hl,#c000+#1000										;;; No carga los atributos de color ... algo cambia!!!
		ld		hl,loc_2000
		ld	bc, 98h	; ''
		call	sub_B585
		
		;ld	hl, 2000h					;original code
		;ld		hl,#c000+#1000		
		ld		hl,loc_2000
		ld	bc, 98h	; ''
		call	sub_B585
		
		ld		a,3						;leave previous ram page
		out		[#ff],a
		;;;;;;;; I don't know what to do here!
		ld	hl, loc_2800
		ld	de, word_C000
		ld	bc, 800h
		ldir
		ret








sub_88FE:				
		ld	a, 8
		ld	(byte_8B41), a
		ld	(byte_8B42), a
		ld	a, 1
		ld	bc, pointer_05AAh					;beware!! these are pointers!!!!
		ld	de, pointer_05C8h
		ld	hl, pointer_05E4h
		jr	loc_891E


sub_8913:				
		ld	a, 2
		ld	bc, pointer_0436h					;beware!! these are pointers!!!!
		ld	de, pointer_0440h
		ld	hl, pointer_046Eh

loc_891E:				
		ld	(byte_8B40), a
		ld	(word_8B19), bc
		ld	(word_8B26), de
		ld	(word_8B33), hl
		ld	a, 1
		ld	(byte_8B22), a
		ld	(byte_8B2F), a
		ld	(byte_8B3C), a
		dec	a
		ld	(byte_8B43), a
		ld	(byte_8B1B), a
		ld	(byte_8B28), a
		ld	(byte_8B35), a
		ld	(byte_8B25), a
		ld	(byte_8B32), a
		ld	(byte_8B3F), a
		ld	a, 7
		ld	c, 38h ; '8'
		call	sub_88F2
		ld	c, 0
		inc	a
		call	sub_88F2
		inc	a
		call	sub_88F2
		inc	a
		call	sub_88F2
		ret






sub_8ECE:				
		ld	c, a
		cp	0Ah
		jr	c, loc_8EE1
		cp	64h ; 'd'
		jr	c, loc_8EDC
		ld	b, 64h ; 'd'
		call	sub_8EE3

loc_8EDC:				
		ld	b, 0Ah
		call	sub_8EE3

loc_8EE1:				
		ld	b, 1
sub_8EE3:				
		ld	l, 0
		ld	a, c

loc_8EE6:				
		sub	b
		jr	c, loc_8EED
		ld	c, a
		inc	l
		jr	loc_8EE6
		
loc_8EED:				
		ld	a, l

sub_8EEE:				
		and	0Fh
		push	de
		call	sub_8EFA
		pop	de

sub_8EF5:				
		ld	a, e
		add	a, 10h
		ld	e, a
		ret






sub_8F15:				
		inc	c
sub_8F16:				
		ld	a, c
		exx
		ld	bc, loc_800
		jp	loc_B6F1



sub_8EFA:				;Probably stage number with big digits or letters???????
		push	bc
		push	de
		exx
		pop	de
		exx
		add	a, a
		add	a, a
		ld	c, a
		call	sub_8F16
		call	sub_8F15
		inc	d
		push	de
		exx
		pop	de
		exx
		call	sub_8F15
		call	sub_8F15
		pop	bc
		ret







loc_8F81:                               
                bit     4, (iy-2)
                jr      z, loc_8F91
                ld      de, 200h        ; VRAM
                ld      ix, loc_450B
                call    sub_8EA0

loc_8F91:                             
                ld      a, (loc_847E)
                and     30h
                jr      z, loc_8FB6
                ld      ix, loc_451C
                ld      de, 1100h       ; VRAM
                call    sub_8EA0
                ld      de, 1000h       ; VRAM
                ld      ix,  loc_4529+2
                bit     4, (iy-1)
                jr      nz, loc_8FB3
                ld      ix, loc_453A

loc_8FB3:                               
                call    sub_8EA0

loc_8FB6:                               
                bit     6, (iy-1)
                jr.      nz, unk_9001	; TODO: 	LOADED ON MEM
                ld      de, 830h        ; probably VRAM
                ld      ix, unk_8FF9
                ld      c, 8

loc_8FC5:                               
                ld      a, (ix+0)
                or      a
                push    ix
                call    nz, sub_8EEE   
                call    z, sub_8EF5
                pop     ix
                inc     ix
                dec     c
                jr      nz, loc_8FC5
                ld      a, (byte_8403)
                call    sub_8ECE		
                set     5, (iy-2)
                call    sub_88FE
                set     2, (iy-2)
                call    sub_A257

loc_8FEC:                               ; CODE XREF: RAM:6884j
                res     5, (iy-2)
                ld      a, 0Ah
                ld      (byte_8B41), a
                ld      (byte_8B42), a
                ret











sub_B342:				
		ld	a, (byte_8403)

loc_B345:				
		sub	c
		ret	c
		inc	b
		jr	nz, loc_B345
		dec	b
		ret




loc_A87E:					
		ld	d, b
		push	de
		ld	de, 4
		ld	hl, loc_5C00
		dec	c
		dec	c
		dec	c
		res	7, c
		ld	a, b
		sub	3
		and	7Fh 
		ld	(loc_A8B7+1), a   ;SELF MODIFYING CODE !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
		ld	a, (loc_8496)
		or	a
		jr	z, loc_A8A4
		ld	b, a

loc_A89A:				
		ld	a, (hl)
		sub	c
		and	78h 
		jr.	z, loc_A8AC   

loc_A8A0:				
		add	hl, de
		djnz	loc_A89A
		and	a

loc_A8A4:				
		pop	de
		ld	b, d
		inc	c
		inc	c
		inc	c
		res	7, c
		ret











sub_9F09:				
		call	sub_B4E1

		ld	l, a
		call	sub_B4E1
		and	3
		or	80h 
		ld	h, a
		ld	a, (hl)
		or	a
		jr	nz, sub_9F09
		push	bc
		push	hl
		call	sub_9D90
		call	loc_A87E
		pop	hl
		pop	bc
		jr	c, sub_9F09
		ld	(hl), c
		ret







sub_9EFC:				
		call	sub_B4E1
		and	7
		cp	6
		jr	nc, sub_9EFC
		add	a, 19h
		ld	c, a
		ret





sub_9F27:				
		ld	a, (byte_8403)
		cp	8
		ret	c
		ld	a, (loc_84BD)

loc_9F30:				
		bit	6, (iy-1)
		jr	z, loc_9F38
		srl	a

loc_9F38:			
		ld	c, a
		call	sub_B4E1
		cp	c
		jr	c, loc_9F4C
		call	sub_9EFC  
		call	sub_9F09
		set	4, (iy-2)
		call	sub_9F79

loc_9F4C:				
		bit	6, (iy-1)
		ret	nz

loc_9F51:				; CODE XREF: RAM:9F56j	RAM:9F5Bj
		call	sub_B4E1
		and	0Fh
		jr	z, loc_9F51
		cp	(iy+3Fh)
		jr	nc, loc_9F51
		ld	b, a
		ld	c, 14h

loc_9F60:				; CODE XREF: RAM:9F76j
		push	bc
		call	sub_B4E1
		cp	(iy+40h)
		jr	nc, loc_9F6D
		ld	c, 31h ; '1'
		jr	loc_9F72
; ---------------------------------------------------------------------------

loc_9F6D:				; CODE XREF: RAM:9F67j
		and	3
		jr	nz, loc_9F72
		inc	c

loc_9F72:				; CODE XREF: RAM:9F6Bj	RAM:9F6Fj
		call	sub_9F09
		pop	bc
		djnz	loc_9F60
		ret








sub_9ECF:				
		ld	hl, sub_8000
		ld	b, 0

loc_9ED4:				
		ld	a, (hl)
		cp	36h 
		jr	nz, loc_9EDA
		inc	b

loc_9EDA:				
		inc	hl
		ld	a, h
		cp	84h 
		jr	nz, loc_9ED4

loc_9EE0:				
		call	sub_B4E1
		and	3Fh 
		cp	b
		jr	nc, loc_9EE0
		inc	a
		ld	c, a
		ld	hl, unk_7FFF

loc_9EED:				
		inc	hl
		ld	a, (hl)
		cp	36h 
		jr	nz, loc_9EED
		ld	a, b
		sub	c
		jr	z, loc_9EF9
		ld	(hl), 0

loc_9EF9:				
		djnz	loc_9EED
		ret










sub_9CDE:				
		ld	a, (hl)
		and	7Fh 
		ret	nz
		set	4, (hl)
		ret





sub_9DA5:		
		exx
		ld	a, c
		exx
		cp	3Fh 
		jr	nz, loc_9DB7
		call	sub_9D96
		ld	(loc_8493), a
		ld	a, b
		ld	(loc_8492), a
		ret

loc_9DB7:				
		cp	40h 
		ret	c
		call	sub_9D96
		ld	hl, (loc_8494)
		ld	(hl), b
		inc	hl
		ld	(hl), a
		inc	hl
		exx
		ld	a, c
		exx
		and	3
		ld	b, a
		exx
		ld	a, c
		exx
		rra
		and	1Ch
		or	b
		add	a, a
		add	a, a
		add	a, a
		ld	(hl), a
		inc	hl
		call	sub_B4E1
		and	0C0h 
		ld	(hl), a
		inc	hl
		ld	(loc_8494), hl
		inc	(iy+17h)
		ret








sub_9D2F:		
		ld	a, (hl)
		and	7Fh 
		ret	z
		cp	10h
		ret	c
		ret	nz
		ld	a, (hl)
		and	80h 
		ld	(hl), a
		scf
		ret








loc_9CE5:				
		ld	b, 0
		push	hl
		call	sub_9D43
		call	sub_9D2F
		jr	nc, loc_9CF4
		set	2, (hl)
		set	0, b

loc_9CF4:				
		pop	hl
		push	hl

loc_9CF6:				
		call	sub_9D58
		call	sub_9D2F
		jr	nc, loc_9D02
		set	3, (hl)
		set	1, b

loc_9D02:				
		pop	hl
		push	hl
		call	sub_9D68 
		call	sub_9D2F
		jr	nc, loc_9D10
		set	2, b
		set	0, (hl)

loc_9D10:				
		pop	hl
		push	hl
		call	sub_9D7C
		call	sub_9D2F
		jr	nc, loc_9D1E
		set	3, b
		set	1, (hl)

loc_9D1E:				
		pop	hl
		ld	a, b
		or	a
		jr	nz, loc_9D25
		ld	a, 10h

loc_9D25:				
		ld	(hl), a
		exx
		ld	a, b
		cp	0C0h 
		exx
		ret	nz
		set	7, (hl)
		ret








sub_9C70:				
		exx
		ld	a, b
		exx
		cp	0C0h 
		jp	nc, loc_9CE5
		exx
		ld	c, 11h
		exx
		cp	80h 
		jr	z, sub_9C8B
		exx
		inc	c
		exx
		cp	40h 
		jr	z, sub_9C8B
		exx
		ld	c, 36h 
		exx

sub_9C8B:									
		push	bc
		push	hl
		call	sub_9DA5  
		pop	hl
		pop	bc


sub_9C92:				
		call	sub_9BEA
		push	af
		exx
		ld	a, c
		exx
		cp	3Fh 
		jr	c, loc_9C9E
		sub	a

loc_9C9E:			
		ld	(hl), a
		pop	af
		ret	nc
		push	hl
		call	sub_9D43
		call	sub_9BEA
		jr	nc, loc_9CAF
		res	2, (hl)
		call	sub_9CDE 

loc_9CAF:				
		pop	hl
		push	hl
		call	sub_9D58
		call	sub_9BEA
		jr	nc, loc_9CBE
		res	3, (hl)
		call	sub_9CDE

loc_9CBE:				
		pop	hl
		push	hl
		call	sub_9D68
		call	sub_9BEA
		jr	nc, loc_9CCD
		res	0, (hl)
		call	sub_9CDE

loc_9CCD:				
		pop	hl
		push	hl
		call	sub_9D7C
		call	sub_9BEA
		jr	nc, loc_9CDC
		res	1, (hl)
		call	sub_9CDE

loc_9CDC:				
		pop	hl
		ret






sub_9D87:				
		ex	de, hl
		ld	a, (hl)
		inc	hl
		xor	(hl)
		dec	hl
		ex	de, hl
		and	0E0h 
		ret





sub_9BF1:				
		ld	a, c
		or	a
		ret	z

loc_9BF4:				
		ld	a, (de)
		ld	b, a
		ld	a, c
		dec	a
		jr	z, loc_9C39
		call	sub_9D87
		jr	nz, loc_9C39
		ld	a, 3
		cp	c
		jr	nz, loc_9C0B
		inc	de
		call	sub_9D87
		dec	de
		jr	z, loc_9C39

loc_9C0B:				
		inc	de
		call	sub_9D87
		jr	nz, loc_9C1A
		inc	de
		call	sub_9D87
		dec	de
		dec	de
		jr	nz, loc_9C39
		inc	de

loc_9C1A:				
		ld	a, (de)
		dec	c
		and	1Fh	
		;BEWARE OF THIS.... because sub_8000 is #1400 ... I have to change this:
		/*		
		ld	l, a
		ld	h, 4
		add	hl, hl
		add	hl, hl
		add	hl, hl
		add	hl, hl
		add	hl, hl
		*/
		;for this
		add	#a0
		ld	l, a
		ld	h, 0
		add	hl, hl
		add	hl, hl
		add	hl, hl
		add	hl, hl
		add	hl, hl
		;end 
		
		ld	a, b

loc_9C27:				
		and	1Fh
		add	a, l
		ld	l, a
		ld	a, b
		exx
		and	0E0h 
		ld	b, a
		exx
		call	sub_9C70  

loc_9C34:			
		inc	de
		dec	c
		jr	nz, loc_9BF4
		ret





loc_9C39:				
		push	de
		ld	a, b
		exx
		ld	hl, loc_43D2
		rra
		rra
		rra
		rra
		and	0Eh
		ld	e, a
		ld	d, 0
		add	hl, de
		ld	a, b
		cp	0C0h 
		jr	nc, loc_9C5A
		cp	20h 
		jr	z, loc_9C5A
		bit	2, e
		ld	b, 80h 
		jr	nz, loc_9C5A
		ld	b, 40h 

loc_9C5A:				
		ld	e, (hl)
		inc	hl
		ld	d, (hl)
		push	de
		exx
		pop	de
		ld	a, b
		and	1Fh
		inc	a

loc_9C64:			
		ex	af, af'
		add	hl, de
		call	sub_9C70
		ex	af, af'
		dec	a
		jr	nz, loc_9C64
		pop	de
		jr	loc_9C34






sub_9AF6:				
		bit	0, (ix+1)
		jr	z, loc_9B00
		set	5, (iy-1)

loc_9B00:				
		bit	1, (ix+1)
		jr	z, loc_9B0A
		set	4, (iy-1)

loc_9B0A:				
		call	sub_9DE4			;map decript? I don't really know! Self modifying code!!!!!!!!! WARNING!!! ...It's changing something previously loaded (color table)
		bit	7, (ix+1)
		jr	nz, loc_9B20
		ld	a, 97h 
		ld	(loc_B502), a
		ld	hl, #423E				;it's not an address , it's    ld a,#42
		ld	(word_B50D), hl
		jr	loc_9B29
; ---------------------------------------------------------------------------

loc_9B20:				
		sub	a
		ld	(loc_B502), a
		ld	l, a
		ld	h, a
		ld	(word_B50D), hl

loc_9B29:				
		bit	6, (ix+1)
		jr	nz, loc_9B3C
		ld	a, 97h 
		ld	(loc_B528), a
		ld	hl, loc_5C3E
		ld	(word_B533), hl
		jr	loc_9B45
; ---------------------------------------------------------------------------

loc_9B3C:				
		sub	a
		ld	(loc_B528), a
		ld	l, a
		ld	h, a
		ld	(word_B533), hl

loc_9B45:				
		ld	hl, sub_8000
		ld	de, loc_8001
		ld	bc, 3FFh
		ld	(hl), 0
		ldir
		ld	hl, loc_5C00
		ld	(loc_8494), hl
		ld	(iy+17h), 0
		ld	hl, loc_5B20
		ld	(loc_84A9), hl
		ld	(iy+29h), 0
		ld	c, (ix+3)
		push	ix
		pop	de
		inc	de
		inc	de
		inc	de
		inc	de
		call	sub_9BF1  
		push	de
		ld	a, (ix+1)
		ld	de, loc_43E2
		ld	c, 3
		rla
		jr	c, loc_9B80
		inc	c

loc_9B80:				
		call	sub_9BF1
		pop	de
		ld	a, (ix+2)
		push	af
		ld	hl, sub_8000
		ld	a, (ix+3)
		add	a, 4
		ld	c, a
		ld	a, (ix+0)
		sub	c
		ld	c, a
		jr	nc, loc_9B9C
		res	7, (ix+2)

loc_9B9C:		
		ld	a, (de)
		cp	80h ;
		jr	c, loc_9BD3
		and	7Fh 
		inc	a
		ld	b, a

loc_9BA5:				
		inc	hl
		djnz	loc_9BA5

loc_9BA8:				
		inc	de
		dec	c
		jr	nz, loc_9B9C 
		bit	7, (ix+2)
		res	7, (ix+2)
		jr	nz, loc_9B9C
		pop	af
		ld	(ix+2),	a
		bit	2, (ix+1)
		call	nz, sub_9ECF   
		call	sub_9F27 				
		call	sub_9E7E
		ld	a, (byte_8403)
		cp	8
		ret	c
		call	sub_9FB2
		jp	loc_A015


loc_9BD3:				
		cp	13h
		jr	c, loc_9BE0
		exx
		ld	c, a
		exx
		call	sub_9C8B
		inc	hl
		jr	loc_9BA8
; ---------------------------------------------------------------------------

loc_9BE0:				
		inc	a
		ld	b, a

loc_9BE2:				
		call	sub_9C8B
		inc	hl
		djnz	loc_9BE2
		jr	loc_9BA8
; End of function sub_9AF6



sub_9BEA:				
		ld	a, (hl)
		and	7Fh 
		ret	z
		cp	11h
		ret






	
	;TODO: load data block
	;a - block id
sub_95AF:
		push	hl
		push	de
		push	bc	;need it?
		
		
		ld		hl,data_block0 +3 ;hl set., skip 3 header bytes
		push	ix
		pop		de	;de set
		ld		ix,data_block0
		
		ld		c,[ix+1]
		ld		b,[ix+2]  ;bc set
		ldir
		
		;Don't copy two last bytes. ... checksum!!
		
		pop		bc
		pop		de
		pop		hl ;need it?

		ret
	
	
	
	
	
; Original 	tape loading routine
sub_956C:				
		;in	a, (0A8h)
		;and	0FCh 
		;out	(0A8h),	a

loc_9572:				
		ld	ix, loc_4800
		ld	a, (iy+4Eh)  ;loads block id????
		call	sub_95AF ;loads data block on loc_4800
		ld	iy, loc_847F 
		;jr	nz, loc_9572 ;not needed
		
		;ld	a, (byte_FFFC)
		;out	(0A8h),	a
		;sub	a
		;call	sub_B4A6 ;color stuff
		jp	loc_4800	
	
	
	
	
	
	
	
	
	
	
	
	
sub_958E:				
		ld	de, loc_28E8
		ld	bc, 18h
		call	sub_95AC
		ld	de, loc_2A88
		ld	c, 8
		call	sub_95AC
		ld	de, sub_20E8
		ld	c, 18h
		call	sub_95AC
		ld	de, loc_2288
		ld	c, 8
sub_95AC:
		ldir
		ret
	
	






sub_94E7:				
		res	6, (iy-1)
		res	3, (iy-2)
		ld	a, (byte_8403)
		cp	8
		jr	nc, loc_9514
		ld	hl, loc_600
		call	sub_958E
		bit	7, (iy+4Dh)
		jr	nz, loc_950B
		ld	(iy+4Eh), 80h 
		call	sub_956C			;original MSX load tape routine.... Loads data at ix=#4800
		ld	a, 1

loc_950B:				
		ld	e, 80h
		ld	b, a

loc_950E:				; CODE XREF: sub_94E7+29j
		rlc	e
		djnz	loc_950E
		jr	loc_9555
; ---------------------------------------------------------------------------

loc_9514:				
		ld	hl, loc_640
		call	sub_958E
		dec	(iy+3Bh)
		jr	nz, loc_9530
		call	sub_B4E1
		and	3
		add	a, 4
		ld	(loc_84BA), a
		set	6, (iy-1)
		call	sub_94D0

loc_9530:				
		call	sub_B4E1
		ld	(loc_84C7), a
		ld	a, (loc_84CC)
		and	7Fh ; ''
		jr.	z, sub_956C
		bit	6, (iy-1)
		jr	nz, loc_954F
		ld	e, 1
		bit	0, a
		jr	nz, loc_9551
		ld	e, 2
		bit	1, a
		jr	nz, loc_9551

loc_954F:				; CODE XREF: sub_94E7+5Aj
		ld	e, 4

loc_9551:				; CODE XREF: sub_94E7+60j sub_94E7+66j
		xor	e
		ld	(loc_84CC), a

loc_9555:				
		ld	ix, unk_C800		;Be careful!!! this address must be patched on data_block(0 at least ... look for 11 00 c8 ... must be 11 unk_C800 ) ******************************************

loc_9559:				
		rr	e
		ret	c
		ld	c, (ix+0)
		ld	b, 0
		bit	7, (ix+2)
		jr	z, loc_9568
		inc	b

loc_9568:				; CODE XREF: sub_94E7+7Ej
		add	ix, bc
		jr	loc_9559







sub_B2CA:
		sub	a
		ld	(loc_84B8), a
		ld	(loc_847E), a
		ld	(loc_847D), a
		ld	(loc_84C0), a
		call	sub_94E7			;tape load
		call	sub_9AF6
		ld	c, 2
		ld	b, 26h ; '&'
		call	sub_B342
		ld	(iy+21h), b
		ld	c, 0Ch
		ld	b, 5
		call	sub_B342
		ld	(iy+3Fh), b
		ld	c, 2
		ld	b, 19h
		call	sub_B342
		ld	(iy+40h), b
		ld	c, 1
		ld	b, 0B4h	; '´'
		call	sub_B342
		ld	(iy+3Eh), b
		ld	bc, (loc_8492)
		ld	ix, loc_8420
		call	sub_9A2D
		ld	ix, loc_8440
		call	sub_9A2D
		call	sub_A2D9    
		ld	hl, 0
		ld	(loc_8420), hl
		ld	(loc_8440), hl

loc_B323:				
		ld	hl, (loc_848B)
		push	hl
		call	loc_B4F8   
		pop	hl
		ld	de, (loc_848B)
		and	a
		sbc	hl, de
		jr	nz, loc_B323
		ld	ix, loc_8420
		call	sub_99C1
		ld	ix, loc_8440
		jp	sub_99C1









sub_9D96:				
		ld	a, l
		and	1Fh
		add	a, a
		add	a, a
		ld	b, a
		add	hl, hl
		add	hl, hl
		add	hl, hl
		ld	a, h
		and	1Fh
		add	a, a
		add	a, a
		ret



sub_9D90:				
		call	sub_9D96
		ld	c, b
		ld	b, a
		ret




sub_8787:
		push	bc
		push	de
		push	hl
		push	ix
		push	af
		ld	hl, byte_8B40
		bit	1, (hl)
		jr	z, loc_8799
		ld	(byte_8B0D), a
		jr	loc_87A1

loc_8799:				
		bit	0, (hl)
		jr	z, loc_87A1
		pop	af
		jp	loc_8831

loc_87A1:	
		ld	d, a
		ld	ix, unk_8B0A
		ld	b, 3
		ld	l, 9
		ld	h, l

loc_87AB:	
		ld	a, (ix+3)
		cp	d
		jr	z, loc_87FD
		inc	ix
		inc	ix
		inc	ix
		inc	ix
		sla	l
		djnz	loc_87AB
		ld	l, h
		ld	a, (byte_8B17)
		ld	ix, unk_8B0A
		ld	b, 3

loc_87C7:		
		rrca
		jr	nc, loc_87FD
		inc	ix
		inc	ix
loc_87CE:
		inc	ix
		inc	ix
		sla	l
		djnz	loc_87C7
		ld	l, h
		ld	e, l
		ld	ix, unk_8B0A
		ld	b, 3
		ld	d, 0

loc_87E0:				
		ld	a, (ix+2)
		cp	d
		jr	c, loc_87EC
		ld	d, a
		ld	e, l
		ld	(word_8B08), ix

loc_87EC:				
		sla	l
		inc	ix
		inc	ix
		inc	ix
		inc	ix
		djnz	loc_87E0
		ld	ix, (word_8B08)
		ld	l, e

loc_87FD:		
		ld	a, l
		cpl
		ld	e, a
		ld	a, (byte_8B17)
		and	e
		ld	(byte_8B17), a
		or	l
		ld	e, a
		pop	af
		and	a
		jr	nz, loc_8813
		ld	d, a
		ld	a, r
		and	1
		add	a, d

loc_8813:				
		ld	(ix+3),	a
		add	a, a
		ld	l, a
		ld	h, 0

loc_881A:				
		ld	bc, loc_73DA				;pointers table quite likely

		add	hl, bc
		ld	a, (hl)
		inc	hl
		ld	h, (hl)
		ld	l, a
		add	hl, bc
		ld	(ix+0),	l
		ld	(ix+1),	h
		ld	(ix+2),	0
		ld	a, e
		ld	(byte_8B17), a

loc_8831:				;
		pop	ix
		pop	hl
		pop	de
		pop	bc
		ret










sub_8C98:			
		push	af
		rrca
		rrca
		rrca
		rrca
		call	sub_8CA1
		pop	af




sub_8CA1:				
					
		and	0Fh
		jr	nz, loc_8CAD
		bit	0, e
		jr	nz, loc_8CAF
		ld	a, 10h
		jr	loc_8CAF

loc_8CAD:				
		ld	e, 1

loc_8CAF:				
		add	a, 30h
		jp	sub_B6EB

sub_8CB4:				
		ld	ix,  score_table-#3c
		ld	de, 3Ch

loc_8CBB:				
		add	ix, de
		add	a, 8
		djnz	loc_8CBB
		ret






sub_8C4F:				
		push	de
		exx
		add	a, 1
		daa
		ld	e, 0
		call	sub_8C98
		ld	a, 80h		; graphic offset
		call	sub_B6EB
		ld	a, 40h		; graphic offset
		call	sub_B6EB
		ld	bc, 300h	; djnz counter

loc_8C66:				
		ld	a, (ix+0)
		rla
		rl	c
		rla
		rl	c
		ld	a, (ix+0)
		inc	ix
		and	3Fh
		add	a, 40h
		call	sub_B6EB
		djnz	loc_8C66
		ld	a, 40h
		call	sub_B6EB
		ld	e, 0
		ld	a, c

loc_8C85:				
		call	sub_8CA1
		ld	b, 3

loc_8C8A:				
		ld	a, (ix+0)
		call	sub_8C98
		inc	ix
		djnz	loc_8C8A
		exx
		pop	de
		inc	d
		ret








loc_8B44:				
		ld	a, (loc_84C6)
		or	a
		jp	z, loc_8C0C
		ld	ix, aRoazpo	
		ld	b, a

loc_8B50:				
		push	bc
		push	ix
		ld	c, (ix+7)
		sla	c
		sla	c
		ld	hl, unk_8DB2
		ld	a, (ix+3)
		call	sub_8BFC
		ld	a, (ix+4)
		call	sub_8BFC
		ld	a, (ix+5)
		call	sub_8BFC
		ld	a, (ix+0)
		call	sub_8C09 
		ld	a, (ix+1)
		call	sub_8C09
		ld	a, (ix+2)
		call	sub_8C09
		ld	a, (ix+6)
		rrca
		rrca
		rrca
		inc	a
		ld	b, a
		call	sub_8CB4
		ld	(loc_8BDA+1), ix
		ld	e, 38h ; '8'

loc_8B92:				
		push	ix
		ld	hl, unk_8DB2
		ld	b, 3

loc_8B99:				
		ld	a, (hl)
		and	0C0h ; 'À'
		ld	c, a
		ld	a, (ix+0)
		and	0C0h ; 'À'
		cp	c
		jr.	c, loc_8BDA
		jr	nz, loc_8BBB
		inc	ix
		inc	hl
		djnz	loc_8B99
		ld	b, 3

loc_8BAE:				
		ld	a, (ix+0)
		cp	(hl)
		jr.	c, loc_8BDA					
		jr	nz, loc_8BBB
		inc	ix
		inc	hl
		djnz	loc_8BAE

loc_8BBB:				
		pop	ix
		ld	bc, 6
		add	ix, bc
		ld	a, e
		sub	6
		ld	e, a
		jr	nc, loc_8B92
		pop	ix
		ld	bc, 8
		add	ix, bc
		pop	bc
		dec	b
		jp	nz, loc_8B50
		ld	(iy+47h), 0
		jr.	loc_8C0C
;????????more!



sub_AD6C:				
		ld	a, b
		and	7Ch 
		add	a, a
		ld	l, a
		ld	h, 0E0h	; 'à'  ;pointer????
		add	hl, hl
		add	hl, hl
		ld	a, c
		and	7Ch 
		rra
		rra
		add	a, l
		ld	l, a
		ret




sub_B3F9:	
		out	(0A0h),	a
		in	a, (0A2h)
		ret



sub_B3FE:						;check control
		ld	c, a
		di
		in	a, (0AAh)
		and	0F0h ; 'ð'
		add	a, c
		out	(0AAh),	a
		ei
		in	a, (0A9h)
		ret





sub_B40B:				
		ld	de, loc_847F
		ld	b, 9

loc_B410:				
		ld	a, 9		; check control ... all rows
		sub	b
		call	sub_B3FE	;check row number X
		ld	(de), a
		inc	e
		djnz	loc_B410	; 
		ld	a, 0Fh
		ld	e, 0AFh
		call	sub_B3EF	; set up what control to check
		ld	a, 0Eh
		call	sub_B3F9	; check	control
		cpl
		and	1Fh
		ld	(loc_8427), a
		ld	a, 0Fh
		ld	e, 0DFh
		call	sub_B3EF	; setup	what control to	check
		ld	a, 0Eh
		call	sub_B3F9	; check	on control
		cpl
		and	1Fh
		ld	(loc_8447), a
		ret











; save controllers status

sub_979C:				
		call	sub_B40B			;check control
		bit	0, (iy+8)
		jr	nz, loc_97A9
		set	5, (iy-58h)

loc_97A9:				
		ld	a, (iy+8)
		cpl
		and	0F0h
		jr	z, loc_97B5
		set	5, (iy-38h)

loc_97B5:				
		ld	ix, loc_8420
		call	sub_97C0
		ld	ix, loc_8440

sub_97C0:				

		bit	7, (ix+14h)
		ret	z
		ld	a, (ix+0Eh)
		or	a
		jp	nz, loc_9606
		bit	4, (ix+7)
		ret	z
		res	7, (ix+14h)
		call	sub_99C1
		jr.	nc, loc_97EE
		ld	a, (byte_8403)
		dec	a
		jr.	z, loc_97EE
		set	7, (ix+14h)
		ld	(ix+0Eh), 0
		ld	a, 0Dh
		call	sub_8787					
		ret








sub_AA6E:				
		exx
		ld	bc, 6
		push	ix
		pop	hl
		ld	de, 17h
		add	hl, de
		ex	de, hl
		ld	a, (ix+15h)
		rrca
		rrca
		rrca
		and	18h
		bit	0, (ix+14h)
		jr	z, loc_AA8A
		add	a, 10h

loc_AA8A:				
		ld	hl, loc_4372
		add	a, l
		ld	l, a					;Be careful!!!!!
		ldir
		exx
		ret





sub_B8C1:		
		ld	a, (ix+13h)

sub_B8C4:				
		ld	hl, loc_444F
		ld	c, 80h
		or	a
		ret	z
		ld	hl,  loc_4456+1
		ld	c, 40h
		sub	8
		ret	z
		ld	hl, loc_4461
		ld	c, 0A0h
		sub	8
		ret	z
		ld	hl, loc_4469
		ld	c, 20h
		ret






sub_B6C1:	
		ld	b, 0Fh

loc_B6C3:				
		push	bc
		ld	a, 20h ; ' '
		call	sub_B6EB
		pop	bc
		djnz	loc_B6C3


sub_B6CC:				
		exx
		inc	d
		dec	e
		bit	7, e
		ld	e, 0
		jr	z, loc_B6D7
		ld	e, 88h

loc_B6D7:			
		exx
		ret









sub_B8AB:				
		ld	hl, loc_4422
		ld	bc, 0F03h

loc_B8B1:				
		push	bc

loc_B8B2:				
		ld	a, (hl)
		inc	hl
		call	sub_B6EB
		djnz	loc_B8B2
		pop	bc
		call	sub_B6CC
		dec	c
		jr	nz, loc_B8B1
		ret






loc_B618:				
		call	sub_B8AB
		call	sub_B6C1
		exx
		pop	de
		exx
		call	sub_B8C1
		ld	a, (hl)
		xor	0Fh
		inc	a
		srl	a
		exx
		add	a, a
		add	a, a
		add	a, a
		add	a, e
		ld	e, a
		exx
		ld	b, (hl)

loc_B632:				
		inc	hl
		ld	a, (hl)
		call	sub_B6EB
		djnz	loc_B632
		call	sub_B69B  	

sub_B63C:				
		bit	0, e
		call	nz, sub_AA6E    
		ld	a, ixl
		and	20h ; ' '
		ld	de, 3400h
		jr	nz, loc_B64D
		ld	de, 3488h

loc_B64D:				
		call	sub_B43F
		ld	c, (ix+14h)
		sub	a
		rr	c
		jr	nc, loc_B65A
		ld	a, 0A0h	; ' '

loc_B65A:				
		call	sub_B693
		sub	a
		rr	c
		jr	nc, loc_B664
		ld	a, 0D0h	; 'Ð'

loc_B664:				
		call	sub_B693
		sub	a
		rr	c
		jr	nc, loc_B66E
		ld	a, 20h ; ' '

loc_B66E:				
		call	sub_B693
		ld	a, e
		add	a, 48h ; 'H'
		ld	e, a
		call	sub_B43F
		sub	a
		rr	c
		jr	nc, loc_B67F
		ld	a, 80h ; '€'

loc_B67F:				
		call	sub_B693
		sub	a
		rr	c
		jr	nc, loc_B689
		ld	a, 0E0h	; 'à'

loc_B689:				
		call	sub_B693
		sub	a
		rr	c
		jr	nc, sub_B693
		ld	a, 70h ; 'p'

sub_B693:				
		ld	b, 8

loc_B695:				
		out	(98h), a
		inc	e
		djnz	loc_B695
		ret









sub_B69B:				
		call	sub_B8C1
sub_B69E:				
		ld	a, ixl
		and	20h
		ld	de, 3400h	; VRAM address
		jr	nz, loc_B6AA
		ld	de, 3488h	; VRAM address

loc_B6AA:				
		call	sub_B6B0
		call	sub_B6B0

sub_B6B0:									
		call	sub_B43F	; Set up VRAM pointer
		ld	a, c
		ld	b, 78h		; counter

loc_B6B6:				
		out	(98h), a
		inc	e		; base on VRAM address , so this address is gonna be ok	just increasing	E
		djnz	loc_B6B6
		exx
		call	sub_B6CC
		exx
		ret







sub_B895:				
		ld	hl, loc_43E6
		ld	bc, 0F04h	; NOT SURE!!!! I think it's a counter

loc_B89B:				
		push	bc

loc_B89C:				
		ld	a, (hl)
		inc	hl
		call	sub_B6EB
		djnz	loc_B89C
		pop	bc
		call	sub_B6CC
		dec	c
		jr	nz, loc_B89B
		ret




sub_B5F4:				
		ld	ix, loc_8420
		call	sub_980C
		ld	ix, loc_8440
		jp	sub_980C	
	
	
	
	
	
	
loc_97EE:	
		sub	a
		ld	(ix+3),	a
		ld	(ix+4),	a
		ld	(ix+5),	a
		ld	(ix+6),	a
		ld	(ix+8),	a
		ld	(ix+9),	a
		ld	(ix+0Ah), a
		ld	(ix+10h), 0FFh
		ld	(ix+2),	20h ; ' '

sub_980C:			
		ld	a, (ix+14h)
		and	80h
		ld	(ix+14h), a
		ld	a, ixl						;MMMMMM ... beware of this!!!!
		and	20h

sub_9818:				
		exx
		ld	de, 1400h	; VRAM address
		jp	nz, loc_B602
		ld	de, 1488h	; VRAM address
		jp	loc_B602

	
	
	
	
loc_B602:				
		push	de
		exx
		bit	7, (ix+14h)
		jr.	z, loc_B618			
		pop	af
		call	sub_B895 
		ld	c, 20h
		call	sub_B69E
		ld	c, 0A0h
		jp	sub_B6B0	; Fill Vram with C value	
	
	
	

	
	
	
	
	
	
sub_B5D9:				
		ld	hl, 1300h	; counter

sub_B5DC:				
		call	sub_B43F
		ld	c, 98h

loc_B5E1:	
		out	(c), b
		dec	hl
		ld	a, h
		or	l
		jr	nz, loc_B5E1
		ret
	
	
	
	

sub_B43F:		
		call	sub_B444
		ei
		ret



sub_B5E9:				
		ld	a, (byte_F3E0)
		res	6, a
		ld	b, a
		ld	a, 1
		jp	sub_B4A9




sub_B590:				
					
		call	sub_B5E9	; ;color set again
		ld	de, 1800h
		call	sub_B43F	; set VRAM pointer
		sub	a

loc_B59A:				
		out	(98h), a	; clean	pattern	names first to thirds and a little bit of the last one
		inc	a
		jr	nz, loc_B59A

loc_B59F:				
		out	(98h), a
		inc	a
		jr	nz, loc_B59F

loc_B5A4:				
		out	(98h), a
		inc	a
		cp	60h
		jr	nz, loc_B5A4
		ld	de, 0		; fill VRAM at de with b #1300 times
		ld	b, 0
		call	sub_B5D9
		ld	de, 2000h
		ld	b, 0F0h
		call	sub_B5D9	; similar to previous
		ld	b, 50h		; b here is counter
		call	sub_94C4	; set RAM from #d330 to	#f0   b	times ...BE CAREFULL WITH THIS ADDRESS..the call just incs lower byte
		ld	de, 1B00h	; VRAM pointer
		call	sub_B43F	; sends	to VRAM	#51 bytes from RAM address #d330 (next instructions)
		ld	hl, loc_D330	; BE CAREFUL WITH THIS ADDRESS ... see previous	comments
		ld	b, 51h

loc_B5CB:				
		outi
		jp	nz, loc_B5CB
		ld	a, (byte_F3E0)
		ld	b, a
		ld	a, 1
		jp	sub_B4A9	

	
	
	
	
	
	
	
sub_B483:				
		ld	(loc_8489), sp
		ld	b, 18h
		ld	sp, loc_D323	
		ld	de, 0

loc_B48F:				
		push	de
		push	de
		push	de
		push	de
		push	de
		push	de
		push	de
		push	de
		push	de
		push	de
		push	de
		push	de
		push	de
		push	de
		push	de
		push	de
		djnz	loc_B48F
		ld	sp, (loc_8489)
		sub	a

sub_B4A6:			
					
		ld	b, a
		ld	a, 7

sub_B4A9:		
		ld	c, 99h
		or	80h
		di
		out	(c), b		; color	adjust ????
		out	(c), a
		ei
		ret	
	
	
	
	








sub_BA26:				;modified!!*****************************************************
		ld		de, loc_600
		ld		hl, loc_600_67f
		ld		bc,#80
		ldir
		ret



	
	
	
sub_94C2:
		ld	b, 48h

sub_94C4:				
		ld	hl, loc_D330

loc_94C7:				
		ld	(hl), 0F0h	
		inc	hl					;modified!!*****************************************************
		djnz	loc_94C7	
		ld	(loc_84DB), hl
		ret	
	
	
	
	
	
loc_8AA6:				
		call	sub_8A9F
		add	a, a
		ld	hl, loc_376 ; ????????????????? OFFSET!  Table base
		call	sub_8AC1
		ld	a, (hl)
		ld	(ix+0Ah), a
		inc	hl
		ld	a, (hl)
		ld	(ix+0Bh), a
		ld	(ix+2),	1
		ld	(ix+9),	c
		ret	
	
	
	
	
	
	
sub_8A9F:
		ld	(ix+0),	l
		ld	(ix+1),	h
		ret	
	
	
	

loc_89E2:				
		dec	(ix+9)
		ret	nz
		ld	a, (ix+3)
		and	a
		jr	z, loc_89F4
		dec	(ix+3)
		ld	(ix+9),	0FFh
		ret

loc_89F4:				
		ld	l, (ix+0)
		ld	h, (ix+1)

loc_89FA:				
		ld	a, (hl)
		inc	hl
		ld	c, (hl)
		inc	hl
		and	a
		jp	m, loc_8AA6
		jr	nz, loc_8A12
		ld	(ix+9),	c
		ld	(ix+0Ch), 0
		ld	(ix+2),	0
		jp	sub_8A9F

loc_8A12:				
		cp	19h
		jr	nz, loc_8A2D
		ld	(ix+9),	0
		dec	c
		ld	(ix+3),	c
		ld	(ix+0Ch), 0
		ld	(ix+9),	0FFh
		ld	(ix+2),	0
		jp	sub_8A9F

loc_8A2D:				
		cp	1Eh
		jr	nz, loc_8A3F
		sub	a
		ld	(byte_8B40), a
		ld	(byte_8B25), a
		ld	(byte_8B32), a
		ld	(byte_8B3F), a
		ret

loc_8A3F:				
		cp	11h
		jr	nz, loc_8A4F
		ld	(ix+4),	l
		ld	(ix+5),	h
		set	7, (ix+8)
		jr	loc_89FA

loc_8A4F:				
		cp	10h
		jr	nz, loc_8A6D
		bit	7, (ix+8)
		jr	z, loc_8A60
		res	7, (ix+8)
		ld	(ix+6),	c

loc_8A60:				
		dec	(ix+6)
		jr	z, loc_89FA
		ld	l, (ix+4)
		ld	h, (ix+5)
		jr	loc_89FA	
	
	
	
	
	
	
	
	
loc_8A6D:				
		cp	2
		jr	nz, loc_8A7F
		ld	a, c
		rrca
		rrca
		rrca
		rrca
		and	0Fh
		ld	(ix+7),	a
		ld	(ix+2),	1

loc_8A7F:				
		cp	1Dh
		jr	nz, loc_8A91
		ld	a, (byte_8B42)

loc_8A86:                              ;is it really used?
		cp      5
		jr      z, loc_8A8B
		dec     a

loc_8A8B:                               
		ld      (byte_8B41), a
		ld      (byte_8B42), a

loc_8A91:				
		cp	1Bh
		jr	nz, loc_8A9C
		ld	a, (byte_8B43)
		add	a, c
		ld	(byte_8B43), a

loc_8A9C:				
		jp	loc_89FA	
	
	
	
	
	
	


	
	
loc_88AA:				
		inc	hl
		ld	e, a
		and	0F0h ; 'ð'
		rrca
		rrca
		rrca
		rrca
		ld	c, a
		ld	a, 3
		sub	b
		add	a, 8
		call	sub_88F2
		ld	a, e
		and	0Fh
		add	a, a
		ld	c, a
		jr	z, loc_88C6
		res	2, (iy+2)

loc_88C6:				
		ld	a, 6
		call	sub_88F2
		ld	a, (hl)
		push	hl
		inc	a
		ld	h, 0
		ld	l, a
		jr	z, loc_88D7
		res	7, (iy+2)

loc_88D7:				
		add	hl, hl
		add	hl, hl
		ld	c, l
		ld	a, 3
		sub	b
		add	a, a
		call	sub_88F2
		ld	c, h
		inc	a
		call	sub_88F2
		pop	hl
		inc	hl
		ld	(ix+0),	l
		ld	(ix+1),	h
		inc	(ix+2)
		ret	
	
	
	
	
	
sub_8891:				
		ld	l, (ix+0)
		ld	h, (ix+1)
		ld	a, (hl)
		and	a
		jr	nz, loc_88AA
		res	7, (iy+1)
		ld	a, 3
		sub	b
		add	a, 8
		ld	c, 0
		call	sub_88F2
		ret	
	
	
	
	
	
	
	
sub_B3EF:				
		di
		out	(0A0h),	a
		push	af
		ld	a, e
		ei
		out	(0A1h),	a
		pop	af
		ret	
	
	
	
sub_88F2:				
		push	hl
		push	de
		ld	e, c
		ld	hl, sub_B3EF
		call	sub_B3EF
		pop	de
		pop	hl
		ret	
	
	
	
	
sub_8AC1:	
		add	a, l
		ld	l, a
		ret	nc
		inc	h
		ret	
	
	
	
	;called ingame!
sub_8AC6:				
		ld	d, 0
		ld	ix, word_8B19
		call	sub_8ADA
		ld	ix, word_8B26
		call	sub_8ADA
		ld	ix, word_8B33

sub_8ADA:				
		ld	a, (ix+2)
		and	a
		ret	z
		ld	e, a
		ld	a, (ix+7)
		add	a, a
		ld	hl, loc_328	; guarrada here!!!!!
		call	sub_8AC1
		ld	a, (hl)
		inc	hl
		ld	h, (hl)
		ld	l, a
		add	hl, de
		ld	c, (hl)
		ld	a, (byte_8B43)
		add	a, c
		ld	c, a
		and	0Fh
		ld	(ix+0Ch), a
		inc	(ix+2)
		bit	4, c
		ret	z
		sub	a
		ld	(ix+2),	a
		ld	(ix+0Ch), a
		ret	
	
	
	
	
	
	
	
	
	
sub_8963:				
		ld	a, (byte_8B40)
		and	a
		ret	z
		ld	ix, byte_8B40
		dec	(ix+1)
		jr	z, loc_8976
		call	sub_8AC6
		jr	loc_8991


loc_8976:				
		ld	a, (ix+2)
		ld	(ix+1),	a
		ld	ix, word_8B19				;Warning here!!!!!!!!!!!!!!!!!!!!!
		call	loc_89E2
		ld	ix, word_8B26
		call	loc_89E2
		ld	ix, word_8B33
		call	loc_89E2

loc_8991:				
		ld	ix,unk_8B23
		sub	a
		ld	c, (ix+0)
		call	sub_88F2
		inc	a
		ld	c, (ix+1)
		call	sub_88F2
		ld	a, 8
		ld	c, (ix+2)
		call	sub_88F2
		ld	ix, 8B30h
		ld	a, 2
		ld	c, (ix+0)
		call	sub_88F2
		inc	a
		ld	c, (ix+1)
		call	sub_88F2
		ld	a, 9
		ld	c, (ix+2)
		call	sub_88F2
		ld	ix, 8B3Dh
		ld	a, 4
		ld	c, (ix+0)
		call	sub_88F2
		inc	a
		ld	c, (ix+1)
		call	sub_88F2
		ld	a, 0Ah
		ld	c, (ix+2)
		call	sub_88F2
		ret	
	
	

	
	
sub_8837:				
		push	de
		push	ix
		push	iy
		call	sub_8963 
		ld	iy, unk_8B16
		ld	a, (iy+1)
		and	7
		ld	a, 0B8h
		ld	(iy+2),	a
		jr	z, loc_8883
		ld	ix, unk_8B0A
		ld	b, 3

loc_8855:				
		rrc	(iy+2)
		rrc	(iy+1)
		jr	nc, loc_886A
		bit	2, (iy+1)
		push	bc
		jr	z, loc_8869
		call	sub_8891		;----------------------

loc_8869:				
		pop	bc

loc_886A:				
		inc	ix
		inc	ix
		inc	ix
		inc	ix
		djnz	loc_8855
		ld	a, (iy+1)
		rlca
		rlca
		rlca
		ld	(iy+1),	a
		ld	a, (iy+2)
		rlca
		rlca
		rlca

loc_8883:				
		and	0B8h
		ld	c, a
		ld	a, 7
		call	sub_88F2
		pop	iy
		pop	ix
		pop	de
		ret	
	
	
	
	
	
sub_B468:				
		push	bc
		push	hl
		inc	(iy+18h)
		call	sub_8837 
		ld	a, (loc_8499)
		or	a
		jr	z, loc_B47C
		dec	a
		ld	(loc_8499), a
		jr	nz, loc_B480

loc_B47C:				
		set	1, (iy-1)

loc_B480:				
		pop	hl
		pop	bc
		ret	
	
	
;ISR
loc_B45B:				
		push	af
		in	a, (99h)
		ld	a, (loc_84D5)
		or	a
		call	nz, sub_B468
		pop	af
		ei
		ret	
	
	
	
sub_B9E6:
		add	a, a
		ld	e, a
		ld	d, 0
		ld	hl, unk_B9F4
		add	hl, de
		ld	b, (hl)
		inc	hl
		ld	c, (hl)
		add	a, a
		add	a, a
		ret	
	
	
	
sub_BA6F:				
		call	sub_BA84	; port and counter
		ld	a, l
		add	a, 8
		ld	l, a
		call	sub_BA84	; port and counter
		ld	a, l
		sub	10h
		ld	l, a
		call	sub_BA84	; port and counter
		ld	a, l
		add	a, 8
		ld	l, a

sub_BA84:				
		ld	bc, 898h

loc_BA87:				
		outi
		jp	nz, loc_BA87
		ret	
	
	

	
	
	
sub_BA55:				
		ld	de, 3D80h
		call	sub_B444	; set VRAM pointer
		ld	hl, loc_800
		ld	b, 0Ah

loc_BA60:				
		push	bc
		call	sub_BA6F
		pop	bc
		djnz	loc_BA60
		ld	hl, unk_BC00
		ld	a, 4
		jp	sub_B587	
	



sub_B444:				
		di
		ld	a, e
		out	(99h), a
		ld	a, d
		or	40h
		out	(99h), a
		ret
	
	
	
	






;ROM/RAM routines //////////////////////////////////////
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
	
	
	
	ds	#C000 - $
	
	
	
	
	
	
	
	
/*
*********************************** MEGAROM PAGE 2 ********************
*/		

	
	org	#C000


begin_for_msx_page_3:

loc_328:
		incbin "block_0328_05ff.bin" ;

loc_376		equ 	(#376 - #328) + loc_328


loc_600_67f:
		incbin "block_0600_067f.bin" 
		
loc_680:
		incbin "block_0680_07ff.bin"
		
loc_800:
		incbin "block_0800_09ff.bin";incbin "block_0800_093f.bin"
loc_A00:
		incbin "block_0a00_0e7f.bin"
/*
sub_2200:
		incbin "block_2200_2257.bin"
*/
loc_73DA:
		incbin "block_73da_7bb0.bin"

loc_77B0 	equ		loc_73DA + (#77B0 - #73DA)


unk_B9F4:
		db	#09,#8E,#05,#D8,#0B,#32,#03,#64				;related with sprites displayed ..shooting or hand fight
unk_BC00:
		incbin "block_bc00_bfff.bin"
unk_C300:
		incbin "block_c300_c8ff.bin"
default_score_table:
		incbin "block_8cc2_8db2_default_score_table.bin"
data_block0:
		incbin "data_block0.bin"
	
loc_EE0:
		incbin	"block_0ee0_0fff.bin";... table base? Deberia ser sprites desde ee0 hasta fff (o F40 (#60 bytes)	)
original_ram_8420_8480_init:		
		incbin	"block_original_ram_8420_8480.bin"
		
/*
loc_2008:
		incbin	"block_2008_2067.bin"
	*/

end_for_msx_page_3:
	ds	#10000 - $



					;be careful with last byte on MSX2!!!





	
/*
*********************************** MEGAROM PAGE 3 ********************
*/		
		org	#C000
		
begin_megarom_page_3:	

mem_chunck_1000_3fff:
		incbin "block_1000_3fff.bin"
	
	
	
	
end_megarom_page_3:
	ds	#10000 - $
	
	
	
	
	
	
		
