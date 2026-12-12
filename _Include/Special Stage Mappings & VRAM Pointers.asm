; ---------------------------------------------------------------------------
; Special stage	mappings and VRAM pointers
; ---------------------------------------------------------------------------
specialStageData: macro frame,mappings,palette,vram
		dc.l	mappings|(frame<<24)
		dc.w	vram|palette
		endm

		specialStageData	0, Map_SS_R,   palette_line_0, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_0, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_0, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_0, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_0, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_0, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_0, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_0, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_0, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_1, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_1, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_1, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_1, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_1, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_1, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_1, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_1, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_1, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_2, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_2, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_2, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_2, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_2, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_2, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_2, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_2, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_2, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_3, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_3, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_3, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_3, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_3, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_3, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_3, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_3, ArtTile_SS_Wall
		specialStageData	0, Map_SS_R,   palette_line_3, ArtTile_SS_Wall
		specialStageData	0, Map_Bump,      palette_line_0, ArtTile_SS_Bumper
		specialStageData	0, Map_SS_R,      palette_line_0, ArtTile_SS_W_Block
		specialStageData	0, Map_SS_R,      palette_line_0, ArtTile_SS_Goal
		specialStageData	0, Map_SS_R,      palette_line_0, ArtTile_SS_Extra_Life
		specialStageData	0, Map_SS_Up,     palette_line_0, ArtTile_SS_Up_Down
		specialStageData	0, Map_SS_Down,   palette_line_0, ArtTile_SS_Up_Down
		specialStageData	0, Map_SS_R,      palette_line_1, ArtTile_SS_R_Block
		specialStageData	0, Map_SS_Glass,  palette_line_0, ArtTile_SS_Red_White_Block
		specialStageData	0, Map_SS_Glass,  palette_line_0, ArtTile_SS_Glass
		specialStageData	0, Map_SS_Glass,  palette_line_3, ArtTile_SS_Glass
		specialStageData	0, Map_SS_Glass,  palette_line_1, ArtTile_SS_Glass
		specialStageData	0, Map_SS_Glass,  palette_line_2, ArtTile_SS_Glass
		specialStageData	0, Map_SS_R,      palette_line_0, ArtTile_SS_R_Block
		specialStageData	1, Map_Bump,      palette_line_0, ArtTile_SS_Bumper
		specialStageData	2, Map_Bump,      palette_line_0, ArtTile_SS_Bumper
		specialStageData	0, Map_SS_R,      palette_line_0, ArtTile_SS_Zone_1
		specialStageData	0, Map_SS_R,      palette_line_0, ArtTile_SS_Zone_2
		specialStageData	0, Map_SS_R,      palette_line_0, ArtTile_SS_Zone_3
		specialStageData	0, Map_SS_R,      palette_line_0, ArtTile_SS_Zone_4
		specialStageData	0, Map_SS_R,      palette_line_0, ArtTile_SS_Zone_5
		specialStageData	0, Map_SS_R,      palette_line_0, ArtTile_SS_Zone_6
		specialStageData	0, Map_Ring,      palette_line_1, ArtTile_S1_Ring
		specialStageData	0, Map_SS_Chaos3, palette_line_0, ArtTile_SS_Emerald
		specialStageData	0, Map_SS_Chaos3, palette_line_1, ArtTile_SS_Emerald
		specialStageData	0, Map_SS_Chaos3, palette_line_2, ArtTile_SS_Emerald
		specialStageData	0, Map_SS_Chaos3, palette_line_3, ArtTile_SS_Emerald
		specialStageData	0, Map_SS_Chaos1, palette_line_0, ArtTile_SS_Emerald
		specialStageData	0, Map_SS_Chaos2, palette_line_0, ArtTile_SS_Emerald
		specialStageData	0, Map_SS_R,      palette_line_0, ArtTile_SS_Ghost_Block
		specialStageData	4, Map_Ring,      palette_line_1, ArtTile_S1_Ring
		specialStageData	5, Map_Ring,      palette_line_1, ArtTile_S1_Ring
		specialStageData	6, Map_Ring,      palette_line_1, ArtTile_S1_Ring
		specialStageData	7, Map_Ring,      palette_line_1, ArtTile_S1_Ring
		specialStageData	0, Map_SS_Glass,  palette_line_1, ArtTile_SS_Emerald_Sparkle
		specialStageData	1, Map_SS_Glass,  palette_line_1, ArtTile_SS_Emerald_Sparkle
		specialStageData	2, Map_SS_Glass,  palette_line_1, ArtTile_SS_Emerald_Sparkle
		specialStageData	3, Map_SS_Glass,  palette_line_1, ArtTile_SS_Emerald_Sparkle
		specialStageData	2, Map_SS_R,      palette_line_0, ArtTile_SS_Ghost_Block
		specialStageData	0, Map_SS_Glass,  palette_line_0, ArtTile_SS_Glass
		specialStageData	0, Map_SS_Glass,  palette_line_3, ArtTile_SS_Glass
		specialStageData	0, Map_SS_Glass,  palette_line_1, ArtTile_SS_Glass
		specialStageData	0, Map_SS_Glass,  palette_line_2, ArtTile_SS_Glass