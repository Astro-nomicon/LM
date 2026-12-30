ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
HurtEffect = "effects/sandbags_hurt.lua"
HurtMinDelay = 1.5
Scale = 1
SelectionWidth = 40.0
SelectionHeight = 32.0
SelectionOffset = { 0.0, -35.0 }
Mass = 45.0
HitPoints = 450.0
EnergyProductionRate = 0.0
MetalProductionRate = 0.0
EnergyStorageCapacity = 0.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0
DrawBracket = false
DrawBehindTerrain = true
NoReclaim = false
TeamOwned = true
BlockPenetration = true
DestroyEffect = "effects/sandbags_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_small.lua"
EMPVulnerability = 0

Sprites =
{
	{
		Name = "potatobags-base",
		States = {Normal = { Frames = { { texture = path .. "/devices/potatobags/base" }, mipmap = true, }, },},
	},
}

Root =
{
	Name = "potatobags",
	Angle = 0,
	Pivot = { 0, -0.635 },
	PivotOffset = { 0, 0 },
	Sprite = "potatobags-base",
}
