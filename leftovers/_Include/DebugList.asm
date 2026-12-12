DebugList_PB:	dc.w Debug_GHZ_PB-DebugList_PB
		dc.w Debug_CPZ_PB-DebugList_PB
		dc.w Debug_CPZ_PB-DebugList_PB
		dc.w Debug_EHZ_PB-DebugList_PB
		dc.w Debug_HPZ_PB-DebugList_PB
		dc.w Debug_HPZ_PB-DebugList_PB
		dc.w Debug_HPZ_PB-DebugList_PB

Debug_GHZ_PB:	dc.w (Debug_GHZ_PB_End-Debug_GHZ_PB-2)/8
;		mappings	object		subtype	frame	VRAM setting
	dbug 	Map_Ring_PB,	id_Obj25,	0,	0,	ArtTile_Ring|palette_line_1
	dbug 	Map_Obj26_PB,	id_Obj26,	0,	0,	ArtTile_Monitor
	dbug 	Map_obj1F_PB,	id_Obj1F,	0,	0,	ArtTile_Crabmeat
	dbug 	Map_obj22_PB,	id_Obj22,	0,	0,	ArtTile_Buzz_Bomber
	dbug 	Map_Obj2B_PB,	id_Obj2B,	0,	0,	ArtTile_Chopper
	dbug 	Map_Obj36_PB,	id_Obj36,	0,	0,	ArtTile_S1_Spikes
	dbug 	Map_Obj18_GHZ_PB,	id_Obj18,	0,	0,	ArtTile_Level|palette_line_2
	dbug 	Map_Obj3B_PB,	id_Obj3B,	0,	0,	ArtTile_GHZ_Purple_Rock|palette_line_3
	dbug 	Map_obj40_PB,	id_Obj40,	0,	0,	ArtTile_Moto_Bug
	dbug 	Map_obj41_GHZ_PB,	id_Obj41,	0,	0,	ArtTile_S1_Spring_Horizontal
	dbug 	Map_obj42_PB,	id_Obj42,	0,	0,	ArtTile_Newtron|palette_line_1
	dbug 	Map_obj44_PB,	id_Obj44,	0,	0,	ArtTile_GHZ_Edge_Wall|palette_line_2
	dbug 	Map_Obj79_PB,	id_Obj79,	1,	0,	ArtTile_Ring|palette_line_1
	dbug 	Map_Obj03_PB,	id_Obj03,	0,	0,	ArtTile_Ring|palette_line_1
Debug_GHZ_PB_End:

Debug_CPZ_PB:	dc.w (Debug_CPZ_PB_End-Debug_CPZ_PB-2)/8
;		mappings	object		subtype	frame	VRAM setting
	dbug 	Map_Ring_PB,	id_Obj25,	0,	0,	ArtTile_Ring|palette_line_1
	dbug 	Map_Obj26_PB,	id_Obj26,	0,	0,	ArtTile_Monitor
	dbug 	Map_obj41_GHZ_PB,	id_Obj41,	0,	0,	ArtTile_S1_Spring_Horizontal
	dbug 	Map_Obj03_PB,	id_Obj03,	0,	0,	ArtTile_Ring+$100
	dbug 	Map_Obj0B_PB,	id_Obj0B,	0,	0,	ArtTile_Level|palette_line_3|high_priority
	dbug 	Map_Obj0C_PB,	id_Obj0C,	0,	0,	ArtTile_CPZ_Float_Platform|palette_line_3|high_priority
	dbug 	Map_Obj15_CPZ_PB,	id_Obj15,	8,	0,	ArtTile_CPZ_Float_Platform|palette_line_1
Debug_CPZ_PB_End:

Debug_EHZ_PB:	dc.w (Debug_EHZ_PB_End-Debug_EHZ_PB-2)/8
;		mappings	object		subtype	frame	VRAM setting
	dbug 	Map_Ring_PB,	id_Obj25,	0,	0,	ArtTile_Ring|palette_line_1
	dbug 	Map_Obj26_PB,	id_Obj26,	0,	0,	ArtTile_Monitor
	dbug 	Map_Obj79_PB,	id_Obj79,	1,	0,	ArtTile_Lamppost
	dbug 	Map_Obj03_PB,	id_Obj03,	0,	0,	ArtTile_Ring|palette_line_1
	dbug 	Map_Obj49_PB,	id_Obj49,	0,	0,	ArtTile_Waterfall|palette_line_1
	dbug 	Map_Obj49_PB,	id_Obj49,	2,	3,	ArtTile_Waterfall|palette_line_1
	dbug 	Map_Obj18_EHZ_PB,	id_Obj18,	1,	0,	ArtTile_Level|palette_line_2
	dbug 	Map_Obj18_EHZ_PB,	id_Obj18,	$A,	1,	ArtTile_Level|palette_line_2
	dbug 	Map_Obj36_PB,	id_Obj36,	0,	0,	ArtTile_Spikes|palette_line_1
	dbug 	Map_Obj14_PB,	id_Obj14,	0,	0,	ArtTile_HTZ_Seesaw
	dbug 	Map_obj41_PB,	id_Obj41,	$80,	0,	ArtTile_Spring_Vertical
	dbug 	Map_obj41_PB,	id_Obj41,	$90,	3,	ArtTile_Spring_Horizontal
	dbug 	Map_obj41_PB,	id_Obj41,	$A0,	6,	ArtTile_Spring_Vertical
	dbug 	Map_obj41_PB,	id_Obj41,	$30,	7,	ArtTile_Spring_Diagonal
	dbug 	Map_obj41_PB,	id_Obj41,	$40,	$A,	ArtTile_Spring_Diagonal
	dbug 	Map_Obj4B_PB,	id_Obj4B,	0,	0,	ArtTile_Buzzer
	dbug 	Map_Obj54_PB,	id_Obj54,	0,	0,	ArtTile_Snail
	dbug 	Map_Obj53_PB,	id_Obj53,	0,	0,	ArtTile_Masher
Debug_EHZ_PB_End:

; unreferenced definitions
	dbug 	Map_Obj4F_PB,	id_Obj4F,	0,	0,	ArtTile_Redz
	dbug 	Map_Obj52_PB,	id_Obj52,	0,	0,	ArtTile_BFish|palette_line_1
	dbug 	Map_Obj50_PB,	id_Obj50,	0,	0,	ArtTile_Aquis|palette_line_1
	dbug 	Map_Obj50_PB,	id_Obj51,	0,	0,	ArtTile_Aquis|palette_line_1
	dbug 	Map_Obj4D_PB,	id_Obj4D,	0,	0,	ArtTile_Stegway|palette_line_1
	dbug 	Map_Obj4B_PB,	id_Obj4B,	0,	0,	ArtTile_Early_Buzzer
	dbug 	Map_Obj4E_PB,	id_Obj4E,	0,	0,	ArtTile_Gator|palette_line_1
	dbug 	Map_Obj4C_PB,	id_Obj4C,	0,	0,	ArtTile_Early_BBat|palette_line_1
	dbug 	Map_Obj4A_PB,	id_Obj4A,	0,	0,	ArtTile_Octus|palette_line_1

Debug_HPZ_PB:	dc.w (Debug_HPZ_PB_End-Debug_HPZ_PB-2)/8
;		mappings	object		subtype	frame	VRAM setting
	dbug 	Map_Ring_PB,	id_Obj25,	0,	0,	ArtTile_Ring|palette_line_1
	dbug 	Map_Obj26_PB,	id_Obj26,	0,	0,	ArtTile_Monitor
	dbug 	Map_Obj1C_01_PB,	id_Obj1C,	$21,	3,	ArtTile_HPZ_Orb+$12B|palette_line_3|high_priority
	dbug 	Map_Obj13_PB,	id_Obj13,	4,	4,	ArtTile_HPZ_Waterfall+$100|palette_line_3|high_priority
	dbug 	Map_Obj1A_HPZ_PB,	id_Obj1A,	0,	0,	ArtTile_HPZ_Platform+$12B|palette_line_2
	dbug 	Map_Obj03_PB,	id_Obj03,	0,	0,	ArtTile_Ring|palette_line_1
	dbug 	Map_Obj4F_PB,	id_Obj4F,	0,	0,	ArtTile_Redz
	dbug 	Map_Obj52_PB,	id_Obj52,	0,	0,	ArtTile_BFish|palette_line_1
	dbug 	Map_Obj50_PB,	id_Obj50,	0,	0,	ArtTile_Aquis|palette_line_1
	dbug 	Map_Obj50_PB,	id_Obj51,	0,	0,	ArtTile_Aquis|palette_line_1
	dbug 	Map_Obj4D_PB,	id_Obj4D,	0,	0,	ArtTile_Stegway|palette_line_1
	dbug 	Map_Obj4B_PB,	id_Obj4B,	0,	0,	ArtTile_Early_Buzzer
	dbug 	Map_Obj4E_PB,	id_Obj4E,	0,	0,	ArtTile_Gator|palette_line_1
	dbug 	Map_Obj4C_PB,	id_Obj4C,	0,	0,	ArtTile_Early_BBat|palette_line_1
	dbug 	Map_Obj4A_PB,	id_Obj4A,	0,	0,	ArtTile_Octus|palette_line_1
Debug_HPZ_PB_End:
