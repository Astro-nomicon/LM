ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
Scale = 1.0
SelectionWidth = 40.0
SelectionHeight = 12.5
SelectionOffset = { 0.0, -13.7 }
Mass = 10.0
HitPoints = 10.0
EnergyProductionRate = 0
MetalProductionRate = 0
EnergyStorageCapacity = 0
MetalStorageCapacity = 0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0
DrawBracket = false
DrawBehindTerrain = true
NoReclaim = false
TeamOwned = true
IgnitePlatformOnDestruct = false
--DestroyEffect = 
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_small.lua"

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "guide-base",

		States =
		{
			BaseLoop =
			{
				RandomStartFrame = true,
				Frames =
				{
					{ texture = path .. "/devices/guide/base1" },
					{ texture = path .. "/devices/guide/base2" },
					{ texture = path .. "/devices/guide/base3" },
					{ texture = path .. "/devices/guide/base4" },
					{ texture = path .. "/devices/guide/base5" },
					{ texture = path .. "/devices/guide/base6" },
					{ texture = path .. "/devices/guide/base7" },
					{ texture = path .. "/devices/guide/base8" },
					--{ texture = path .. "/devices/guide/base1", duration = 0.7 },

					duration = 0.1,
					blendColour = false,
					blendCoordinates = false,
					mipmap = true,
				},
				NextState = "BaseLoop",
			},
		},
	},
	{
		Name = "guide-head",
		States =
		{
			Normal = 
			{ 
				Frames = 
				{ 
					{ texture = path .. "/devices/guide/head" },
					
					mipmap = true,
				},
			}, 
		},
	},
}
Root =
{
	Name = "guide-base",
	Angle = 0,
	Pivot = { 0, -0.67 },
	PivotOffset = { 0, 0 },
	Sprite = "guide-base",
	
	ChildrenBehind =
	{
		{
			Name = "guide-head",
			Angle = 0,
			Scale = 4,
			Pivot = { 0, -5.685 },
			PivotOffset = { 0, 0 },
			Sprite = "guide-head",
		},
	},
}
