dofile(path .. "/devices/core/core.lua")

Mass = 500.0
HitPoints = 250.0
EnergyProductionRate = 90
MetalProductionRate = 8.0
EnergyStorageCapacity = 6000.0
MetalStorageCapacity = 400.0

Sprites =
{
	{
		Name = "core-head3",
		States =
		{
			Normal = { Frames = { { texture = path .. "/devices/core/head3" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
}
Root =
{
	Name = "Base",
	Angle = 0,
	Pivot = { 0, -0.775 },
	PivotOffset = { 0, 0 },
	Sprite = "core-base",

	ChildrenBehind =
	{
		{
			Name = "Head",
			Angle = 0,
			Pivot = { 0, -1.25 },
			PivotOffset = {0, 0 },
			Sprite = "core-head3",
			UserData = 99,
		},
	},
}
