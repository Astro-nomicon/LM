ConstructEffect = path .. "/effects/maxwell.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged.lua"
Scale = 1
SelectionWidth = 90.0
SelectionHeight = 45.0
SelectionOffset = { 0.0, -46.0 }
Mass = 420.0
HitPoints = 300.0
EnergyProductionRate = 0.0
MetalProductionRate = 0.0
EnergyStorageCapacity = 0.0
MetalStorageCapacity = 500.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0
DrawBracket = false
DrawBehindTerrain = true
NoReclaim = false
TeamOwned = true
IgnitePlatformOnDestruct = true

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "tusa",

		States =
		{
			Normal =
			{
				Frames =
				{
					{ texture = path.. "/devices/maxwell/tusa1" },
					{ texture = path.. "/devices/maxwell/tusa2" },
					{ texture = path.. "/devices/maxwell/tusa3" },
					{ texture = path.. "/devices/maxwell/tusa4" },
					{ texture = path.. "/devices/maxwell/tusa5" },
					{ texture = path.. "/devices/maxwell/tusa6" },
					{ texture = path.. "/devices/maxwell/tusa7" },
					{ texture = path.. "/devices/maxwell/tusa8" },
					{ texture = path.. "/devices/maxwell/tusa9" },
					{ texture = path.. "/devices/maxwell/tusa10" },

					duration = 0.05,
					blendColour = false,
					blendCoordinates = false,
					mipmap = true,
				},
				NextState = "Normal",
			},
		},
	},
	{
		Name = "maxwspin",

		States =
		{
			Normal =
			{
				Frames =
				{
					{ texture = path.. "/devices/maxwell/maxwspin1" },
					{ texture = path.. "/devices/maxwell/maxwspin2" },
					{ texture = path.. "/devices/maxwell/maxwspin3" },
					{ texture = path.. "/devices/maxwell/maxwspin4" },
					{ texture = path.. "/devices/maxwell/maxwspin5" },
					{ texture = path.. "/devices/maxwell/maxwspin6" },
					{ texture = path.. "/devices/maxwell/maxwspin7" },
					{ texture = path.. "/devices/maxwell/maxwspin8" },
					{ texture = path.. "/devices/maxwell/maxwspin9" },
					{ texture = path.. "/devices/maxwell/maxwspin10" },
					{ texture = path.. "/devices/maxwell/maxwspin11" },
					{ texture = path.. "/devices/maxwell/maxwspin12" },
					{ texture = path.. "/devices/maxwell/maxwspin13" },
					{ texture = path.. "/devices/maxwell/maxwspin14" },
					{ texture = path.. "/devices/maxwell/maxwspin15" },
					duration = 0.1,
					blendColour = false,
					blendCoordinates = false,
					mipmap = true,
				},
				NextState = "Normal",
			},
		},
	},
	{
		Name = "maxwell-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/devices/maxwell/base" }, mipmap = true, }, },
		},
	},
	{
		Name = "maxwell-luchi1",
		States = 
		{
			Normal = { Frames = { { texture = path .. "/devices/maxwell/luch1" }, mipmap = true, }, },
		}
	},
	{
		Name = "maxwell-luchi2",
		States = 
		{
			Normal = { Frames = { { texture = path .. "/devices/maxwell/luch2" }, mipmap = true, }, },
		}
	}
}

NodeEffects =
{
	{
		NodeName = "SteamMunitions0",
		EffectPath = path .. "/effects/maxwell_kumar.lua",
		Automatic = true,
	},
	{
		NodeName = "SteamMunitions1",
		EffectPath = path .. "/effects/maxwell_kumar.lua",
		Automatic = true,
	},
}

Root =
{
	Name = "Factory",
	Angle = 0,
	Pivot = { 0, -0.58 },
	PivotOffset = { 0, 0 },
	Sprite = "maxwell-base",

	ChildrenBehind =
	{
		{
			Name = "Worker",
			Angle = 0,
			Pivot = { 0, 0 },
			PivotOffset = { 0, 0 },
			Sprite = "tusa",
		},
		{
			Name = "Head2",
			Angle = 0,
			Pivot = { -0.5, -0.3 },
			PivotOffset = { 0.5, 0.3 },
			Sprite = "maxwell-luchi1",
		},
		{
			Name = "Head3",
			Angle = 0,
			Pivot = { 0.7, -0.3 },
			PivotOffset = { -0.95, 0.4 },
			Sprite = "maxwell-luchi2",
		},
		{
			Name = "Head",
			Angle = 0,
			Pivot = { 0, 0 },
			PivotOffset = { 0, 0 },
			Sprite = "maxwspin",
		},
		{
			Name = "SteamMunitions0",
			Angle = 0,
			Pivot = { 0.425, 0.1 },
			PivotOffset = { 0, 0 },
		},
		{
			Name = "SteamMunitions1",
			Angle = 0,
			Pivot = { 0.5, 0.1 },
			PivotOffset = { 0, 0 },
		},
	},
}
