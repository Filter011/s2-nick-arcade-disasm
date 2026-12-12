DebugList:	dc.w Debug_GHZ-DebugList
		dc.w Debug_CPZ-DebugList
		dc.w Debug_CPZ-DebugList
		dc.w Debug_EHZ-DebugList
		dc.w Debug_HPZ-DebugList
		dc.w Debug_HTZ-DebugList
		dc.w Debug_HPZ-DebugList

dbug:	macro map,object,subtype,frame,vram
	dc.l map+(object<<24)
	dc.b subtype,frame
	dc.w vram
	endm

Debug_GHZ:	dc.w (Debug_GHZ_End-Debug_GHZ-2)/8
;		mappings	object		subtype	frame	VRAM setting
	dbug 	Map_Ring,	id_Obj25,	0,	0,	ArtTile_Ring|palette_line_1
	dbug 	Map_Obj26,	id_Obj26,	0,	0,	ArtTile_Monitor
	dbug 	Map_obj1F,	id_Obj1F,	0,	0,	ArtTile_Crabmeat
	dbug 	Map_obj22,	id_Obj22,	0,	0,	ArtTile_Buzz_Bomber
	dbug 	Map_Obj2B,	id_Obj2B,	0,	0,	ArtTile_Chopper
	dbug 	Map_Obj36,	id_Obj36,	0,	0,	ArtTile_S1_Spikes
	dbug 	Map_Obj18_GHZ,	id_Obj18,	0,	0,	ArtTile_Level|palette_line_2
	dbug 	Map_Obj3B,	id_Obj3B,	0,	0,	ArtTile_GHZ_Purple_Rock|palette_line_3
	dbug 	Map_obj40,	id_Obj40,	0,	0,	ArtTile_Moto_Bug
	dbug 	Map_obj41_GHZ,	id_Obj41,	0,	0,	ArtTile_S1_Spring_Horizontal
	dbug 	Map_obj42,	id_Obj42,	0,	0,	ArtTile_Newtron|palette_line_1
	dbug 	Map_obj44,	id_Obj44,	0,	0,	ArtTile_GHZ_Edge_Wall|palette_line_2
	if FixBugs
	dbug 	Map_Obj79,	id_Obj79,	1,	0,	ArtTile_Lamppost|palette_line_1
	else
	; Bug: The VRAM should point to ArtTile_Lamppost.
	dbug 	Map_Obj79,	id_Obj79,	1,	0,	ArtTile_Ring|palette_line_1
	endif
	dbug 	Map_Obj03,	id_Obj03,	0,	0,	ArtTile_Ring|palette_line_1
Debug_GHZ_End:

Debug_CPZ:	dc.w (Debug_CPZ_End-Debug_CPZ-2)/8
;		mappings	object		subtype	frame	VRAM setting
	dbug 	Map_Ring,	id_Obj25,	0,	0,	ArtTile_Ring|palette_line_1
	dbug 	Map_Obj26,	id_Obj26,	0,	0,	ArtTile_Monitor
	dbug 	Map_obj41_GHZ,	id_Obj41,	0,	0,	ArtTile_S1_Spring_Horizontal
	if FixBugs
	dbug 	Map_Obj03,	id_Obj03,	0,	0,	ArtTile_Ring|palette_line_1
	else
	; Bug: The VRAM is $100 bytes off from ArtTile_Ring, and isn't using the correct palette line.
	dbug 	Map_Obj03,	id_Obj03,	0,	0,	ArtTile_Ring+$100
	endif
	dbug 	Map_Obj0B,	id_Obj0B,	0,	0,	ArtTile_Level|palette_line_3|high_priority
	dbug 	Map_Obj0C,	id_Obj0C,	0,	0,	ArtTile_CPZ_Float_Platform|palette_line_3|high_priority
	dbug 	Map_Obj15_CPZ,	id_Obj15,	8,	0,	ArtTile_CPZ_Float_Platform|palette_line_1
	dbug 	Map_Obj03,	id_Obj03,	9,	1,	ArtTile_Ring|palette_line_1
	dbug 	Map_Obj03,	id_Obj03,	$D,	5,	ArtTile_Ring|palette_line_1
	dbug 	Map_Obj19,	id_Obj19,	1,	0,	ArtTile_CPZ_Platform|palette_line_3
	dbug 	Map_Obj36,	id_Obj36,	0,	0,	ArtTile_Spikes|palette_line_1
	dbug 	Map_obj41,	id_Obj41,	$81,	0,	ArtTile_Spring_Vertical
	dbug 	Map_obj41,	id_Obj41,	$90,	3,	ArtTile_Spring_Horizontal
	dbug 	Map_obj41,	id_Obj41,	$A0,	6,	ArtTile_Spring_Vertical
	dbug 	Map_obj41,	id_Obj41,	$30,	7,	ArtTile_Spring_Diagonal
	dbug 	Map_obj41,	id_Obj41,	$40,	$A,	ArtTile_Spring_Diagonal
Debug_CPZ_End:

Debug_EHZ:	dc.w (Debug_EHZ_End-Debug_EHZ-2)/8
;		mappings	object		subtype	frame	VRAM setting
	dbug 	Map_Ring,	id_Obj25,	0,	0,	ArtTile_Ring|palette_line_1
	dbug 	Map_Obj26,	id_Obj26,	0,	0,	ArtTile_Monitor
	dbug 	Map_Obj79,	id_Obj79,	1,	0,	ArtTile_Lamppost
	dbug 	Map_Obj03,	id_Obj03,	0,	0,	ArtTile_Ring|palette_line_1
	dbug 	Map_Obj49,	id_Obj49,	0,	0,	ArtTile_Waterfall|palette_line_1
	dbug 	Map_Obj49,	id_Obj49,	2,	3,	ArtTile_Waterfall|palette_line_1
	dbug 	Map_Obj49,	id_Obj49,	4,	5,	ArtTile_Waterfall|palette_line_1
	dbug 	Map_Obj18_EHZ,	id_Obj18,	1,	0,	ArtTile_Level|palette_line_2
	dbug 	Map_Obj18_EHZ,	id_Obj18,	$A,	1,	ArtTile_Level|palette_line_2
	dbug 	Map_Obj36,	id_Obj36,	0,	0,	ArtTile_Spikes|palette_line_1
	dbug 	Map_obj14,	id_Obj14,	0,	0,	ArtTile_HTZ_Seesaw
	dbug 	Map_obj41,	id_Obj41,	$81,	0,	ArtTile_Spring_Vertical
	dbug 	Map_obj41,	id_Obj41,	$90,	3,	ArtTile_Spring_Horizontal
	dbug 	Map_obj41,	id_Obj41,	$A0,	6,	ArtTile_Spring_Vertical
	dbug 	Map_obj41,	id_Obj41,	$30,	7,	ArtTile_Spring_Diagonal
	dbug 	Map_obj41,	id_Obj41,	$40,	$A,	ArtTile_Spring_Diagonal
	dbug 	Map_obj4B,	id_Obj4B,	0,	0,	ArtTile_Buzzer
	dbug 	Map_obj54,	id_Obj54,	0,	0,	ArtTile_Snail
	dbug 	Map_obj53,	id_Obj53,	0,	0,	ArtTile_Masher
Debug_EHZ_End:

; unreferenced definitions
	dbug 	Map_obj4F,	id_Obj4F,	0,	0,	ArtTile_Redz
	dbug 	Map_Obj52,	id_Obj52,	0,	0,	ArtTile_BFish|palette_line_1
	dbug 	Map_Obj50,	id_Obj50,	0,	0,	ArtTile_Aquis|palette_line_1
	dbug 	Map_Obj50,	id_Obj51,	0,	0,	ArtTile_Aquis|palette_line_1
	dbug 	Map_Obj4D,	id_Obj4D,	0,	0,	ArtTile_Stegway|palette_line_1
	dbug 	Map_obj4B,	id_Obj4B,	0,	0,	ArtTile_Early_Buzzer
	dbug 	Map_Obj4E,	id_Obj4E,	0,	0,	ArtTile_Gator|palette_line_1
	dbug 	Map_Obj4C,	id_Obj4C,	0,	0,	ArtTile_Early_BBat|palette_line_1
	dbug 	Map_Obj4A,	id_Obj4A,	0,	0,	ArtTile_Octus|palette_line_1

Debug_HTZ:	dc.w (Debug_HTZ_End-Debug_HTZ-2)/8
;		mappings	object		subtype	frame	VRAM setting
	dbug 	Map_Ring,	id_Obj25,	0,	0,	ArtTile_Ring|palette_line_1
	dbug 	Map_Obj26,	id_Obj26,	0,	0,	ArtTile_Monitor
	dbug 	Map_Obj79,	id_Obj79,	1,	0,	ArtTile_Lamppost
	dbug 	Map_Obj03,	id_Obj03,	0,	0,	ArtTile_Ring|palette_line_1
	dbug 	Map_Obj18_EHZ,	id_Obj18,	1,	0,	ArtTile_Level|palette_line_2
	dbug 	Map_Obj18_EHZ,	id_Obj18,	$A,	1,	ArtTile_Level|palette_line_2
	dbug 	Map_Obj36,	id_Obj36,	0,	0,	ArtTile_Spikes|palette_line_1
	dbug 	Map_obj14,	id_Obj14,	0,	0,	ArtTile_HTZ_Seesaw
	dbug 	Map_obj41,	id_Obj41,	$81,	0,	ArtTile_Spring_Vertical
	dbug 	Map_obj41,	id_Obj41,	$90,	3,	ArtTile_Spring_Horizontal
	dbug 	Map_obj41,	id_Obj41,	$A0,	6,	ArtTile_Spring_Vertical
	dbug 	Map_obj41,	id_Obj41,	$30,	7,	ArtTile_Spring_Diagonal
	dbug 	Map_obj41,	id_Obj41,	$40,	$A,	ArtTile_Spring_Diagonal
	dbug 	Map_Obj16,	id_Obj16,	0,	0,	ArtTile_HtzZipline|palette_line_2
	dbug 	Map_Obj16,	id_Obj1C,	4,	1,	ArtTile_HtzZipline|palette_line_2
	dbug 	Map_Obj16,	id_Obj1C,	5,	2,	ArtTile_HtzZipline|palette_line_2
	dbug 	Map_obj4B,	id_Obj4B,	0,	0,	ArtTile_Buzzer
	dbug 	Map_obj54,	id_Obj54,	0,	0,	ArtTile_Snail
	dbug 	Map_obj53,	id_Obj53,	0,	0,	ArtTile_Masher
Debug_HTZ_End:

Debug_HPZ:	dc.w (Debug_HPZ_End-Debug_HPZ-2)/8
;		mappings	object		subtype	frame	VRAM setting
	dbug 	Map_Ring,	id_Obj25,	0,	0,	ArtTile_Ring|palette_line_1
	dbug 	Map_Obj26,	id_Obj26,	0,	0,	ArtTile_Monitor
	if FixBugs
	dbug 	Map_Obj1C_01,	id_Obj1C,	$21,	3,	ArtTile_HPZ_Orb|palette_line_3|high_priority
	dbug 	Map_Obj13,	id_Obj13,	4,	4,	ArtTile_HPZ_Waterfall|palette_line_3|high_priority
	dbug 	Map_Obj1A_HPZ,	id_Obj1A,	0,	0,	ArtTile_HPZ_Platform|palette_line_2
	else
	; Bug: The following definitions all point past their original VRAM locations.
	dbug 	Map_Obj1C_01,	id_Obj1C,	$21,	3,	ArtTile_HPZ_Orb+$12B|palette_line_3|high_priority
	dbug 	Map_Obj13,	id_Obj13,	4,	4,	ArtTile_HPZ_Waterfall+$100|palette_line_3|high_priority
	dbug 	Map_Obj1A_HPZ,	id_Obj1A,	0,	0,	ArtTile_HPZ_Platform+$12B|palette_line_2
	endif
	dbug 	Map_Obj03,	id_Obj03,	0,	0,	ArtTile_Ring|palette_line_1
	dbug 	Map_obj4F,	id_Obj4F,	0,	0,	ArtTile_Redz
	dbug 	Map_Obj52,	id_Obj52,	0,	0,	ArtTile_BFish|palette_line_1
	dbug 	Map_Obj50,	id_Obj50,	0,	0,	ArtTile_Aquis|palette_line_1
	dbug 	Map_Obj50,	id_Obj51,	0,	0,	ArtTile_Aquis|palette_line_1
	dbug 	Map_Obj4D,	id_Obj4D,	0,	0,	ArtTile_Stegway|palette_line_1
	dbug 	Map_obj4B,	id_Obj4B,	0,	0,	ArtTile_Early_Buzzer
	dbug 	Map_Obj4E,	id_Obj4E,	0,	0,	ArtTile_Gator|palette_line_1
	dbug 	Map_Obj4C,	id_Obj4C,	0,	0,	ArtTile_Early_BBat|palette_line_1
	dbug 	Map_Obj4A,	id_Obj4A,	0,	0,	ArtTile_Octus|palette_line_1
Debug_HPZ_End:
