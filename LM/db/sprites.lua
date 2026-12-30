table.insert(Sprites, 
{ 
	Name = "heal", 
	States =
	{
		Normal =
		{
			-- RandomStartFrame = true,
			Frames =
			{
				{ texture = path .. "/effects/media/heal1" },
				{ texture = path .. "/effects/media/heal2" },
				{ texture = path .. "/effects/media/heal3" },
				{ texture = path .. "/effects/media/heal4" },
				{ texture = path .. "/effects/media/heal5" },
				{ texture = path .. "/effects/media/heal6" },
				{ texture = path .. "/effects/media/heal6", colour = { 1, 1, 1, 0},duration = 2 },
				duration = 0.08,
				blendColour = false,
				blendCoordinates = false,
				--mipmap = true,
			},
			--RandomPlayLength = 2,
			NextState = "Normal",
		},
	},
})
table.insert(Sprites, 
{ 
	Name = "balonwindow_fire", 
	States =
	{
		Normal =
		{
			-- RandomStartFrame = true,
			Frames =
			{
				{ texture = path .. "/ui/textures/contextHUD/balonwindow_fire4" },
				{ texture = path .. "/ui/textures/contextHUD/balonwindow_fire1" },
				{ texture = path .. "/ui/textures/contextHUD/balonwindow_fire2" },
				{ texture = path .. "/ui/textures/contextHUD/balonwindow_fire3" },
				{ texture = path .. "/ui/textures/contextHUD/balonwindow_fire1" },
				{ texture = path .. "/ui/textures/contextHUD/balonwindow_fire5" },
				{ texture = path .. "/ui/textures/contextHUD/balonwindow_fire2" },
				{ texture = path .. "/ui/textures/contextHUD/balonwindow_fire1" },
				{ texture = path .. "/ui/textures/contextHUD/balonwindow_fire2" },
				{ texture = path .. "/ui/textures/contextHUD/balonwindow_fire5" },
				{ texture = path .. "/ui/textures/contextHUD/balonwindow_fire3" },
				duration = 0.1,
				blendColour = false,
				blendCoordinates = false,
				mipmap = true,
			},
			-- RandomPlayLength = 0.1,
			NextState = "Normal",
			-- LoopLength = 2,
			-- LoopExitState = "Normal23",
		},
	},
})
table.insert(Sprites, 
{ 
	Name = "PressG", 
	States =
	{
		Normal =
		{
			-- RandomStartFrame = true,
			Frames =
			{
				{ texture = path .. "/ui/textures/contextHUD/key1" },
				{ texture = path .. "/ui/textures/contextHUD/key2" },
				duration = 0.5,
				blendColour = false,
				blendCoordinates = false,
				mipmap = true,
			},
			--RandomPlayLength = 2,
			NextState = "Normal",
		},
	},
})
--					  ButtonSprite(name, filename, right, bottom, noDisable, noRollover, path, left, top)
table.insert(Sprites, ButtonSprite("Menu-switch", "Menu/Menu-switch", nil, ButtonSpriteBottom, true, nil, path))
table.insert(Sprites, ButtonSprite("TT-buttom", "Menu/TTB", nil, ButtonSpriteBottom, true, nil, path))
table.insert(Sprites, ButtonSprite("balonbuttom", "contextHUD/balonbutton", nil, ButtonSpriteBottom, true, nil, path))
--table.insert(Sprites, ButtonSprite("adsb", "HUD/ads", nil, ButtonSpriteBottom, nil, nil, path))