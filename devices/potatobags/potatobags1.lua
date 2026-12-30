ConstructEffect = nil
CompleteEffect = nil
HurtEffect = "effects/sandbags_hurt.lua"
HurtMinDelay = 1.5
Scale = 1
SelectionWidth = 40.0
SelectionHeight = 32.0
SelectionOffset = { 0.0, -35.0 }
Mass = 45.0
HitPoints = 100.0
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
BlockPenetration = false
DestroyEffect = "effects/sandbags_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_small.lua"
EMPVulnerability = 0

Sprites =
{
	{
		Name = "Bad_potatobags-base",
		States = {Normal = { Frames = { { texture = path .. "/devices/potatobags/base1" }, mipmap = true, }, },},
	},
}

Root =
{
	Name = "Bad_potatobags",
	Angle = 0,
	Pivot = { 0, -0.635 },
	PivotOffset = { 0, 0 },
	Sprite = "Bad_potatobags-base",
}
