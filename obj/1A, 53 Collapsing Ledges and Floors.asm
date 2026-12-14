; ---------------------------------------------------------------------------
; NOTE: Object 1A and 53 were merged into the same text file because their
; fragmentation logic is shared and very tightly coupled together, despite
; the two objects being located in entirely different zones. They are more
; or less direct copies of each other, only with slight format adjustments.
; ---------------------------------------------------------------------------

; ===========================================================================
; ---------------------------------------------------------------------------
; Object 1A - collapsing ledge (GHZ, HPZ)
; ---------------------------------------------------------------------------

Obj1A:
		moveq	#0,d0
		move.b	obRoutine(a0),d0
		move.w	Obj1A_Index(pc,d0.w),d1
		jmp	Obj1A_Index(pc,d1.w)
; ---------------------------------------------------------------------------
Obj1A_Index:	dc.w	loc_8C58-Obj1A_Index
		dc.w	loc_8CCA-Obj1A_Index
		dc.w	loc_8D02-Obj1A_Index
; ---------------------------------------------------------------------------

loc_8C58:
		addq.b	#2,obRoutine(a0)
		move.l	#Map_Obj1A,obMap(a0)
		move.w	#ArtTile_Level|palette_line_2,obGfx(a0)
		bsr.w	Adjust2PArtPointer
		ori.b	#4,obRender(a0)
		move.b	#4,obPriority(a0)
		move.b	#7,objoff_38(a0)
		move.b	obSubtype(a0),obFrame(a0)
		cmpi.b	#id_HPZ,(Current_Zone).w
		bne.s	loc_8CB0
		move.l	#Map_Obj1A_HPZ,obMap(a0)
		move.w	#ArtTile_HPZ_Platform|palette_line_2,obGfx(a0)
		bsr.w	Adjust2PArtPointer
		move.b	#96/2,obActWid(a0)
		move.l	#Obj1A_Conf_HPZ,objoff_3C(a0)
		bra.s	loc_8CCA
; ---------------------------------------------------------------------------

loc_8CB0:
		move.l	#Obj1A_Conf,objoff_3C(a0)
	if FixBugs
		move.b	#96/2,obActWid(a0)
	else
		; This is too wide, causing the player to teleport downwards when
		; running off the platform. Sonic 1 used a width of 96/2 for the
		; collision and 100 for obActWid, but in Sonic 2 they must be
		; the same. 100 seems to be overkill, as 96/2 still results in good
		; sprite culling.
		move.b	#104/2,obActWid(a0)
	endif
		move.b	#112/2,obHeight(a0)
		bset	#4,obRender(a0)

loc_8CCA:
		tst.b	objoff_3A(a0)
		beq.s	loc_8CDC
		tst.b	objoff_38(a0)
		beq.w	loc_8E58
		subq.b	#1,objoff_38(a0)

loc_8CDC:
		move.b	obStatus(a0),d0
		andi.b	#$18,d0
		beq.s	sub_8CEC
		move.b	#1,objoff_3A(a0)

; =============== S U B	R O U T	I N E =======================================


sub_8CEC:
		moveq	#0,d1
		move.b	obActWid(a0),d1
		movea.l	objoff_3C(a0),a2
		move.w	obX(a0),d4
		bsr.w	sub_F7DC
		bra.w	MarkObjGone
; End of function sub_8CEC

; ---------------------------------------------------------------------------

loc_8D02:
		tst.b	objoff_38(a0)
		beq.s	loc_8D46
		tst.b	objoff_3A(a0)
		bne.s	loc_8D16
		subq.b	#1,objoff_38(a0)
		bra.w	DisplaySprite
; ---------------------------------------------------------------------------

loc_8D16:
		bsr.w	sub_8CEC
		subq.b	#1,objoff_38(a0)
		bne.s	locret_8D44
		lea	(v_player).w,a1
		bsr.s	sub_8D2A
		lea	(v_player2).w,a1

; =============== S U B	R O U T	I N E =======================================


sub_8D2A:
		btst	#3,obStatus(a1)
		beq.s	locret_8D44
		bclr	#3,obStatus(a1)
		bclr	#5,obStatus(a1)
		move.b	#1,obPrevAni(a1)

locret_8D44:
		rts
; End of function sub_8D2A

; ---------------------------------------------------------------------------

loc_8D46:
		bsr.w	ObjectMoveAndFall
		tst.b	obRender(a0)
		bpl.w	DeleteObject
		bra.w	DisplaySprite
; ---------------------------------------------------------------------------

S1Obj_53:						; leftover object from Sonic 1
		moveq	#0,d0
		move.b	obRoutine(a0),d0
		move.w	S1Obj_53_Index(pc,d0.w),d1
		jmp	S1Obj_53_Index(pc,d1.w)
; ---------------------------------------------------------------------------
S1Obj_53_Index:	dc.w loc_8D6A-S1Obj_53_Index
		dc.w loc_8DB4-S1Obj_53_Index
		dc.w loc_8DEA-S1Obj_53_Index
; ---------------------------------------------------------------------------

loc_8D6A:
		addq.b	#2,obRoutine(a0)
		move.l	#Map_S1Obj53,obMap(a0)
		move.w	#ArtTile_MZ_Block|palette_line_2,obGfx(a0)
		cmpi.b	#id_SLZ,(Current_Zone).w
		bne.s	loc_8D8E
		move.w	#ArtTile_SLZ_Collapsing_Floor|palette_line_2,obGfx(a0)
		addq.b	#2,obFrame(a0)

loc_8D8E:
		cmpi.b	#id_SBZ,(Current_Zone).w
		bne.s	loc_8D9C
		move.w	#ArtTile_SBZ_Collapsing_Floor|palette_line_2,obGfx(a0)

loc_8D9C:
		ori.b	#4,obRender(a0)
		move.b	#4,obPriority(a0)
		move.b	#7,objoff_38(a0)
		move.b	#68,obActWid(a0)

loc_8DB4:
		tst.b	objoff_3A(a0)
		beq.s	loc_8DC6
		tst.b	objoff_38(a0)
		beq.w	loc_8E3E
		subq.b	#1,objoff_38(a0)

loc_8DC6:
		move.b	obStatus(a0),d0
		andi.b	#$18,d0
		beq.s	sub_8DD6
		move.b	#1,objoff_3A(a0)

; =============== S U B	R O U T	I N E =======================================


sub_8DD6:
		move.w	#32,d1
		move.w	#8,d3
		move.w	obX(a0),d4
		bsr.w	sub_F78A
		bra.w	MarkObjGone
; End of function sub_8DD6

; ---------------------------------------------------------------------------

loc_8DEA:
		tst.b	objoff_38(a0)
		beq.s	loc_8E2E
		tst.b	objoff_3A(a0)
		bne.s	loc_8DFE
		subq.b	#1,objoff_38(a0)
		bra.w	DisplaySprite
; ---------------------------------------------------------------------------

loc_8DFE:
		bsr.w	sub_8DD6
		subq.b	#1,objoff_38(a0)
		bne.s	locret_8E2C
		lea	(v_player).w,a1
		bsr.s	sub_8E12
		lea	(v_player2).w,a1

; =============== S U B	R O U T	I N E =======================================


sub_8E12:
		btst	#3,obStatus(a1)
		beq.s	locret_8E2C
		bclr	#3,obStatus(a1)
		bclr	#5,obStatus(a1)
		move.b	#1,obPrevAni(a1)

locret_8E2C:
		rts
; End of function sub_8E12

; ---------------------------------------------------------------------------

loc_8E2E:
		bsr.w	ObjectMoveAndFall
		tst.b	obRender(a0)
		bpl.w	DeleteObject
		bra.w	DisplaySprite
; ---------------------------------------------------------------------------

loc_8E3E:
		lea	(byte_8F17).l,a4
		btst	#0,obSubtype(a0)
		beq.s	loc_8E52
		lea	(byte_8F1F).l,a4

loc_8E52:
		addq.b	#1,obFrame(a0)
		bra.s	loc_8E70
; ---------------------------------------------------------------------------

loc_8E58:
		lea	(byte_8EF2).l,a4
		cmpi.b	#id_HPZ,(Current_Zone).w
		bne.s	loc_8E6C
		lea	(byte_8F0B).l,a4

loc_8E6C:
		addq.b	#2,obFrame(a0)

loc_8E70:
		moveq	#0,d0
		move.b	obFrame(a0),d0
		add.w	d0,d0
		movea.l	obMap(a0),a3
		adda.w	(a3,d0.w),a3
		move.w	(a3)+,d1
		subq.w	#1,d1
		bset	#5,obRender(a0)
		_move.b	obID(a0),d4
		move.b	obRender(a0),d5
		movea.l	a0,a1
		bra.s	loc_8E9E
; ---------------------------------------------------------------------------

loc_8E96:
		bsr.w	FindFreeObj
		bne.s	loc_8EE4
		addq.w	#8,a3

loc_8E9E:
		move.b	#4,obRoutine(a1)
		_move.b	d4,obID(a1)
		move.l	a3,obMap(a1)
		move.b	d5,obRender(a1)
		move.w	obX(a0),obX(a1)
		move.w	obY(a0),obY(a1)
		move.w	obGfx(a0),obGfx(a1)
		move.b	obPriority(a0),obPriority(a1)
		move.b	obActWid(a0),obActWid(a1)
		move.b	obHeight(a0),obHeight(a1)
		move.b	(a4)+,objoff_38(a1)
		cmpa.l	a0,a1
		bhs.s	loc_8EE0
		bsr.w	DisplaySprite2

loc_8EE0:
		dbf	d1,loc_8E96

loc_8EE4:
		bsr.w	DisplaySprite
		move.w	#sfx_Collapse,d0
		jmp	(QueueSound2).l
; ---------------------------------------------------------------------------
byte_8EF2:	dc.b $1C,$18,$14,$10
		dc.b $1A,$16,$12, $E
		dc.b  $A,  6,$18,$14
		dc.b $10, $C,  8,  4
		dc.b $16,$12, $E, $A
		dc.b   6,  2,$14,$10
		dc.b  $C
byte_8F0B:	dc.b $18,$1C,$20,$1E
		dc.b $1A,$16,  6, $E
		dc.b $14,$12, $A,  2
byte_8F17:	dc.b $1E,$16, $E,  6
		dc.b $1A,$12, $A,  2
byte_8F1F:	dc.b $16,$1E,$1A,$12
		dc.b   6, $E, $A,  2
		even

Obj1A_Conf:	dc.b $20,$20,$20,$20
		dc.b $20,$20,$20,$20
		dc.b $21,$21,$22,$22
		dc.b $23,$23,$24,$24
		dc.b $25,$25,$26,$26
		dc.b $27,$27,$28,$28
		dc.b $29,$29,$2A,$2A
		dc.b $2B,$2B,$2C,$2C
		dc.b $2D,$2D,$2E,$2E
		dc.b $2F,$2F,$30,$30
		dc.b $30,$30,$30,$30
		dc.b $30,$30,$30,$30
		even

Map_Obj1A:	include	"mappings/sprite/S1/Collapsing Ledge.asm"

Map_S1Obj53:	include	"mappings/sprite/S1/Collapsing Floors.asm"

Obj1A_Conf_HPZ:	dc.b $10,$10,$10,$10
		dc.b $10,$10,$10,$10
		dc.b $10,$10,$10,$10
		dc.b $10,$10,$10,$10
		dc.b $10,$10,$10,$10
		dc.b $10,$10,$10,$10
		dc.b $10,$10,$10,$10
		dc.b $10,$10,$10,$10
		dc.b $10,$10,$10,$10
		dc.b $10,$10,$10,$10
		dc.b $10,$10,$10,$10
		dc.b $10,$10,$10,$10
		even

Map_Obj1A_HPZ:	include	"mappings/sprite/Collapsing Ledge (HPZ).asm"

		jmpTos	; Empty