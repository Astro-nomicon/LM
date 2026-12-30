ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
Scale = 1.0
SelectionWidth = 87.0
SelectionHeight = 45.0
SelectionOffset = { 8.5, -47.5 }
Mass = 120.0
HitPoints = 350.0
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
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_small.lua"

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "bobertek-base",
		States =
		{
			Normal = 
			{ 
				Frames = { { texture = path .. "/devices/bobertek/base" }, mipmap = true,},
			}, 
		},
	},
}
Root =
{
	Name = "bobertek-base",
	Scale = 0.9,
	Angle = 0,
	Pivot = { -0.045, -0.54 },
	PivotOffset = { 0, 0 },
	Sprite = "bobertek-base",
}
